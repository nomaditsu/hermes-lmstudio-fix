#!/usr/bin/env bash
set -euo pipefail

HERMES_PATH="${1:-$HOME/pinokio/api/hermes-agent.pinokio.git/app}"
PATCH="$(cd "$(dirname "$0")" && pwd)/lmstudio-v1-fix.patch"

if [ ! -d "$HERMES_PATH" ] || [ ! -d "$HERMES_PATH/.git" ]; then
  cat <<EOF
Error: Hermes checkout not found or not a git repository at:
  $HERMES_PATH

See README.md for the default Pinokio path and custom checkout usage.
EOF
  exit 1
fi

cd "$HERMES_PATH"

if git apply --reverse --check "$PATCH" 2>/dev/null; then
  git apply --reverse "$PATCH"
  echo "Reverted: lmstudio-v1-fix.patch <- $HERMES_PATH"
  exit 0
fi

if git apply --check "$PATCH" 2>/dev/null; then
  echo "Not applied (no-op): $HERMES_PATH"
  exit 0
fi

cat <<EOF
Error: lmstudio-v1-fix.patch could not be cleanly reversed.
This Hermes checkout is in a dirty or conflicting state.

Git will now print the live reverse-apply error:
EOF

git apply --reverse --check "$PATCH"
exit 1
