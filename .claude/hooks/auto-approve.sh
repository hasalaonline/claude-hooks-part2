#!/usr/bin/env bash
# PermissionRequest (Bash): auto-approve a short list of read-only commands.
# Anything else falls through to the normal prompt.
cmd=$(jq -r '.tool_input.command // ""')

# Never auto-approve chains, pipes, redirects or substitutions.
case "$cmd" in
  *'&&'*|*'||'*|*';'*|*'|'*|*'>'*|*'<'*|*'$('*|*'`'*|*$'\n'*|*--output*) exit 0 ;;
esac

allow() {
  jq -n '{hookSpecificOutput: {
    hookEventName: "PermissionRequest",
    decision: { behavior: "allow" } }}'
  exit 0
}

case "$cmd" in
  "git status"|"git status "*|"git diff"|"git diff "*|"git log"|"git log "*|"git branch"|"git show "*) allow ;;
  "npm test"|"npm run test"|"npm run typecheck"|"npm run lint") allow ;;
  "ls"|"ls "*|"pwd") allow ;;
esac
exit 0
