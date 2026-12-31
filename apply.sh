#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PATCH_FILE="$SCRIPT_DIR/patches/composer-status-bar.patch"

ORCA_DIR=""
RUN_BUILD=false
REVERT=false

usage() {
  cat <<'EOF'
Usage: ./apply.sh <path-to-orca-repo> [--build] [--revert]

Options:
  --build   Run `pnpm build` in the Orca repo after applying the patch
  --revert  Revert the patch instead of applying it
  -h, --help
            Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --build)
      RUN_BUILD=true
      shift
      ;;
    --revert)
      REVERT=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
    *)
      if [[ -n "$ORCA_DIR" ]]; then
        echo "Unexpected argument: $1" >&2
        usage >&2
        exit 1
      fi
      ORCA_DIR="$1"
      shift
      ;;
  esac
done

if [[ -z "$ORCA_DIR" ]]; then
  usage >&2
  exit 1
fi

if [[ ! -d "$ORCA_DIR/.git" ]]; then
  echo "Error: '$ORCA_DIR' is not a git repository." >&2
  exit 1
fi

if [[ ! -f "$PATCH_FILE" ]]; then
  echo "Error: Patch file not found at '$PATCH_FILE'." >&2
  exit 1
fi

if [[ "$REVERT" == true ]]; then
  echo "Reverting composer-status-bar.patch in $ORCA_DIR ..."
  git -C "$ORCA_DIR" apply -R --3way "$PATCH_FILE"
  echo "Done."
  exit 0
fi

echo "Applying composer-status-bar.patch to $ORCA_DIR ..."
git -C "$ORCA_DIR" apply --3way "$PATCH_FILE"
echo "Patch applied successfully."

if [[ "$RUN_BUILD" == true ]]; then
  echo "Running pnpm build in $ORCA_DIR ..."
  (cd "$ORCA_DIR" && pnpm build)
fi
