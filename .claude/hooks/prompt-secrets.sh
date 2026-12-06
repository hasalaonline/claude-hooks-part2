#!/usr/bin/env bash
# UserPromptSubmit: stop a prompt with a pasted secret before it reaches the model.
prompt=$(jq -r '.prompt // ""')

patterns=(
  'AKIA[0-9A-Z]{16}'                      # AWS access key ID
  'sk-ant-[A-Za-z0-9_-]{20,}'             # Anthropic API key
  'sk-[A-Za-z0-9]{32,}'                   # OpenAI-style key
  'gh[pousr]_[A-Za-z0-9]{36,}'            # GitHub token
  'xox[baprs]-[A-Za-z0-9-]{10,}'          # Slack token
  '-----BEGIN [A-Z ]*PRIVATE KEY-----'    # private key block
)

for p in "${patterns[@]}"; do
  if grep -qE -- "$p" <<<"$prompt"; then
    jq -n '{decision: "block",
      reason: "Your prompt looks like it contains a secret (API key, token or private key). It was NOT sent. Remove it, or reference the env var name instead."}'
    exit 0
  fi
done
exit 0
