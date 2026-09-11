#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# ── Detect container runtime (podman or docker) ──────────────────────────────

if command -v podman &>/dev/null; then
    RUNTIME="podman"
elif command -v docker &>/dev/null; then
    RUNTIME="docker"
else
    echo "Neither \`podman\` nor \`docker\` found in PATH"
    exit 1
fi
echo "Using runtime: $RUNTIME"

# ── Detect compose tool ──────────────────────────────────────────────────────

# For podman, prefer podman-compose or docker-compose (podman compose is a
# thin wrapper that delegates to one of these).
# For docker, prefer docker-compose (v1) then docker compose (v2 plugin).

detect_compose() {
    # 1. standalone docker-compose / podman-compose
    if command -v docker-compose &>/dev/null; then
        COMPOSE="docker-compose"
        return
    fi
    if command -v podman-compose &>/dev/null; then
        COMPOSE="podman-compose"
        return
    fi
    # 2. docker compose / podman compose (v2 plugin style)
    if $RUNTIME compose version &>/dev/null 2>&1; then
        COMPOSE="$RUNTIME compose"
        return
    fi
    echo "No compose tool found (\`docker-compose\`, \`podman-compose\`, or \`$RUNTIME compose\` plugin)"
    exit 2
}
detect_compose
echo "Using compose: $COMPOSE"

# ── Determine whether sudo is needed ─────────────────────────────────────────
#
# podman runs rootless – sudo is never required.
# docker: try without sudo first; only fall back if the daemon is unreachable.

SUDO=""
if [ "$RUNTIME" = "docker" ] && [ "$UID" != "0" ]; then
    if ! docker info &>/dev/null 2>&1; then
        SUDO=$(command -v sudo 2>/dev/null)
        if [ -z "$SUDO" ] || ! $SUDO -n true 2>/dev/null; then
            echo "Docker daemon is not accessible without sudo and \`sudo\` is unavailable or requires a password"
            exit 1
        fi
        echo "Using sudo for docker commands"
    fi
fi

# ── Parse arguments ──────────────────────────────────────────────────────────

DOCKER_IMAGE_TO_RUN="${1:-standalone}"

if [ "$DOCKER_IMAGE_TO_RUN" = "standalone" ]; then
    echo "Using default image <$DOCKER_IMAGE_TO_RUN>"
fi

if [ ! -d "$DOCKER_IMAGE_TO_RUN" ]; then
    echo "Cannot find docker image directory <$DOCKER_IMAGE_TO_RUN>"
    exit 3
fi

cd "$DOCKER_IMAGE_TO_RUN"

if [ ! -f "docker-compose.yml" ]; then
    echo "Cannot find file 'docker-compose.yml'"
    exit 4
fi

if [ ! -f "Dockerfile" ]; then
    echo "Dockerfile is missing"
    exit 5
fi

# Regenerate this folder's motd from the shared banner + tagline mapping
if [ -x "$SCRIPT_DIR/gen-motd.sh" ]; then
    "$SCRIPT_DIR/gen-motd.sh" "$DOCKER_IMAGE_TO_RUN" >/dev/null
fi

# ── Build ────────────────────────────────────────────────────────────────────

# Use the layer cache for normal (re)builds; --no-cache only for a forced rebuild
BUILD_FLAGS=""
if [ -n "$FORCE_REBUILD" ]; then
    # podman-compose does not support --force-rm, so only use it for docker/docker-compose
    case "$COMPOSE" in
        docker-compose|"docker compose") BUILD_FLAGS="--force-rm --no-cache" ;;
        *)                               BUILD_FLAGS="--no-cache" ;;
    esac
fi

# Determine the image name. compose files may only specify `build:` without an
# explicit `image:`, in which case the image is named <project>_<service>.
# podman-compose's `config` emits no image: key, so fall back to deriving it.
DOCKER_IMAGE_NAME=$($COMPOSE config 2>/dev/null | grep 'image:' | awk '{print $2}' | head -n 1)
if [ -z "$DOCKER_IMAGE_NAME" ]; then
    PROJECT=$(basename "$PWD")
    SERVICE=$(awk '/^services:/{f=1} f && /^  [a-zA-Z0-9_-]+:/{print $1; exit}' docker-compose.yml | sed 's/:$//')
    DOCKER_IMAGE_NAME="${PROJECT}_${SERVICE}"
fi

# podman tags local build images as localhost/<name>:latest
IMAGE_EXISTS=$($RUNTIME images -q "$DOCKER_IMAGE_NAME" 2>/dev/null)
[ -z "$IMAGE_EXISTS" ] && IMAGE_EXISTS=$($RUNTIME images -q "localhost/$DOCKER_IMAGE_NAME" 2>/dev/null)

if [ -n "$FORCE_REBUILD" ]; then
    echo "FORCE_REBUILD is set. Rebuilding image $DOCKER_IMAGE_NAME..."
    $SUDO $COMPOSE build $BUILD_FLAGS
elif [ -z "$IMAGE_EXISTS" ]; then
    echo "Building the Docker image $DOCKER_IMAGE_NAME..."
    $SUDO $COMPOSE build $BUILD_FLAGS
else
    echo "Docker image $DOCKER_IMAGE_NAME already exists. Skipping build."
fi

# ── Start container ──────────────────────────────────────────────────────────

if ! $SUDO $COMPOSE up -d --remove-orphans; then
    echo "Cannot start the container"
    exit 10
fi

# Discover the actual container name. podman-compose may ignore the compose
# file's `container_name` and generate <project>_<service>_1 instead, so don't
# assume it. Prefer a compose-aware lookup, then fall back to the runtime.
find_container_id() {
    # docker-compose v2 / docker compose
    local id
    id=$($SUDO $COMPOSE ps -q 2>/dev/null | head -n 1)
    [ -n "$id" ] && { echo "$id"; return 0; }
    # podman-compose prints "container_name ..." on `podman-compose ps`
    id=$($SUDO $COMPOSE ps 2>/dev/null | grep -oE '^[0-9a-f]{12}' | head -n 1)
    [ -n "$id" ] && { echo "$id"; return 0; }
    # fallback: match the running container whose name includes the project dir
    $SUDO $RUNTIME ps -q --filter "label=io.podman.compose.project=$(basename "$PWD")" 2>/dev/null | head -n 1
}

DOCKER_ID=$(find_container_id)
if [ -z "$DOCKER_ID" ]; then
    echo "Cannot determine the container ID for this stack"
    exit 11
fi
DOCKER_CONTAINER_NAME=$($SUDO $RUNTIME inspect --format '{{.Name}}' "$DOCKER_ID" | tr -d '/')

SECS=5
echo "Waiting $SECS secs for the container <$DOCKER_CONTAINER_NAME> -> <$DOCKER_ID> to complete starting up..."
sleep $SECS

# ── Interactive shell ────────────────────────────────────────────────────────

DOCKER_ID=$(find_container_id)
if ! $SUDO $RUNTIME exec --user postgres --workdir /var/lib/postgresql -it "$DOCKER_ID" /bin/bash; then
    echo "Getting the logs to understand what went wrong"
    $SUDO $RUNTIME logs "$DOCKER_CONTAINER_NAME" || true
fi

# ── Cleanup ──────────────────────────────────────────────────────────────────

echo "Stopping the container $DOCKER_CONTAINER_NAME"
$SUDO $RUNTIME stop "$DOCKER_CONTAINER_NAME" || true
