#!/bin/bash
set -euo pipefail

# Get the absolute path of the directory where this script is located
BASE_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "🔧 Fixing executable permissions for init scripts in $BASE_DIR"
echo

# Iterate over all chapter_* directories
for chapter in "$BASE_DIR"/chapter_*; do
  [ -d "$chapter" ] || continue

  INIT_DIR="$chapter/init"

  # Check if the init directory exists
  if [ -d "$INIT_DIR" ]; then
    echo "📁 Found init directory in: $(basename "$chapter")"

    # Enable nullglob to avoid literal *.sh when no files are present
    shopt -s nullglob
    SCRIPTS=("$INIT_DIR"/*.sh)
    shopt -u nullglob

    if [ ${#SCRIPTS[@]} -gt 0 ]; then
      echo "  ➜ Making ${#SCRIPTS[@]} script(s) executable"
      chmod +x "${SCRIPTS[@]}"

      # macOS only: remove extended attributes (@) that may cause Docker issues
      if [[ "$(uname -s)" == "Darwin" ]]; then
        xattr -c "${SCRIPTS[@]}" 2>/dev/null || true
      fi
    else
      echo "  ⚠️  No .sh files found"
    fi
  fi
done

echo
echo "✅ Permission fix completed"

