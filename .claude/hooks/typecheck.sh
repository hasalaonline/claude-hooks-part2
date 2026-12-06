#!/usr/bin/env bash
# PostToolUse (Edit|Write): typecheck after every TS edit and hand errors straight back to Claude.
file=$(jq -r '.tool_input.file_path // ""')
case "$file" in
  *.ts|*.tsx) ;;
  *) exit 0 ;;
esac

cd "$CLAUDE_PROJECT_DIR" || exit 0
tsc="$CLAUDE_PROJECT_DIR/node_modules/.bin/tsc"
[ -x "$tsc" ] || exit 0

if ! out=$("$tsc" --noEmit --pretty false 2>&1); then
  jq -n --arg r "TypeScript errors after editing $(basename "$file"). Fix them now:
$(head -n 20 <<<"$out")" '{decision: "block", reason: $r}'
fi
exit 0
