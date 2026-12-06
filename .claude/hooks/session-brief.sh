#!/usr/bin/env bash
# SessionStart (startup|resume|compact): hand Claude a short brief of where the repo stands.
input=$(cat)
source=$(jq -r '.source // "startup"' <<<"$input")
cd "$CLAUDE_PROJECT_DIR" || exit 0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0

branch=$(git branch --show-current)
changed=$(git status --porcelain | head -n 15)
commits=$(git log --oneline -n 5 2>/dev/null)
todos=$(git grep -n -E 'TODO|FIXME' -- ':!*.md' ':!.claude/*' 2>/dev/null | head -n 10)

brief="Session brief ($source)
Branch: ${branch:-detached}
Uncommitted changes:
${changed:-  none}
Last 5 commits:
${commits:-  none}
Open TODO/FIXME:
${todos:-  none}"

jq -n --arg ctx "$brief" '{hookSpecificOutput: {
  hookEventName: "SessionStart",
  additionalContext: $ctx }}'
exit 0
