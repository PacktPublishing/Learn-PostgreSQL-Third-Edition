#!/bin/bash
set -euo pipefail

# Regenerates the per-folder `motd` files from the shared banner + tagline map.
#
# Usage: gen-motd.sh [folder ...]
#   With no arguments every folder in motd-taglines.conf is (re)generated.
#   With one or more folder arguments, only those folders are regenerated,
#   e.g. ./gen-motd.sh chapter_09
#
# The source of truth lives here:
#   motd.banner         - the ASCII-art logo (one copy, shared by all chapters)
#   motd-taglines.conf  - "<folder>=<tagline>" mapping

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
BANNER="$BASE_DIR/motd.banner"
CONF="$BASE_DIR/motd-taglines.conf"

if [ "$#" -eq 0 ]; then
    FILTER=""
else
    FILTER=" $* "
fi

[ -f "$BANNER" ] || { echo "missing $BANNER" >&2; exit 1; }

gen=0
while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in ''|'#'*) continue ;; esac

    folder="${line%%=*}"
    tagline="${line#*=}"

    if [ -n "$FILTER" ]; then
        case "$FILTER" in *" $folder "*) ;; *) continue ;; esac
    fi

    target="$BASE_DIR/$folder/motd"
    if [ ! -d "$BASE_DIR/$folder" ]; then
        echo "WARNING: folder <$folder> does not exist, skipping" >&2
        continue
    fi

    { cat "$BANNER"; printf '%b\n' "$tagline"; } > "$target"
    gen=$((gen + 1))
done < "$CONF"

if [ "$gen" -eq 0 ]; then
    # With an explicit filter (e.g. run-pg-docker.sh passing one folder) a
    # missing match simply means "nothing to regenerate".
    if [ -n "$FILTER" ]; then
        echo "No motd regeneration for the given folder(s): $*" >&2
        exit 0
    fi
    echo "No motd files regenerated" >&2
    exit 1
fi

echo "Regenerated $gen motd file(s) from $BASE_DIR/motd.banner"