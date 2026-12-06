#!/usr/bin/env bash
# PreCompact: back up the transcript, then tell the summarizer what must survive.
input=$(cat)
transcript=$(jq -r '.transcript_path // ""' <<<"$input")
trigger=$(jq -r '.trigger // "auto"' <<<"$input")

backup_dir="$CLAUDE_PROJECT_DIR/.claude/transcripts"
mkdir -p "$backup_dir"
if [ -f "$transcript" ]; then
  cp "$transcript" "$backup_dir/$(date +%Y%m%d-%H%M%S)-$trigger.jsonl"
fi

# Plain stdout from a PreCompact hook becomes instructions for the summary.
cat <<'TXT'
When summarizing, always keep:
- every file path that was created or changed, with one line on why
- the exact names of any failing tests and the last error message
- decisions the user made, and anything the user said NOT to do
- the next step that was in progress
TXT
exit 0
