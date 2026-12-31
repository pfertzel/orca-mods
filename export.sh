#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ORCA_DIR="${1:-/home/ferdinand/Projekte/orca}"
PATCH_FILE="$SCRIPT_DIR/patches/composer-status-bar.patch"
BASE_FILE="$SCRIPT_DIR/patches/composer-status-bar.base-commit"

if [[ ! -d "$ORCA_DIR/.git" ]]; then
  echo "Error: '$ORCA_DIR' is not a git repository." >&2
  exit 1
fi

MOD_FILES=(
  src/renderer/src/components/native-chat/composer/editor/NativeChatComposerField.tsx
  src/shared/agent-session/conversation-context/structured-agent-session-context-usage.ts
  src/shared/native-chat/native-chat-context-usage-summary.ts
  src/renderer/src/components/native-chat/composer/controls/NativeChatComposerModelStatusPill.tsx
  src/renderer/src/components/native-chat/composer/controls/NativeChatComposerStatusBar.tsx
  src/renderer/src/components/native-chat/composer/controls/NativeChatComposerStatusBarPills.tsx
  src/renderer/src/components/native-chat/composer/controls/native-chat-composer-effort-bars.ts
  src/renderer/src/components/native-chat/composer/controls/native-chat-composer-status-bar-model.test.ts
  src/renderer/src/components/native-chat/composer/controls/native-chat-composer-status-bar-model.ts
  src/renderer/src/components/native-chat/composer/controls/native-chat-composer-status-bar.css
)

TMP_INDEX="$(mktemp /tmp/orca-mod-index.XXXXXX)"
trap 'rm -f "$TMP_INDEX"' EXIT

cp "$ORCA_DIR/.git/index" "$TMP_INDEX"
GIT_INDEX_FILE="$TMP_INDEX" git -C "$ORCA_DIR" add "${MOD_FILES[@]}"
GIT_INDEX_FILE="$TMP_INDEX" git -C "$ORCA_DIR" diff --cached > "$PATCH_FILE"
git -C "$ORCA_DIR" rev-parse HEAD > "$BASE_FILE"

echo "Exported patch to $PATCH_FILE (base: $(cat "$BASE_FILE"))"
