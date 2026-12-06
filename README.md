# claude-hooks-part2

Five more practical [Claude Code hooks](https://code.claude.com/docs/en/hooks), the sequel to
[claude-hooks-starter](https://github.com/hasalaonline/claude-hooks-starter).

| Hook | Event | What it does |
| --- | --- | --- |
| `session-brief.sh` | `SessionStart` | Gives Claude the branch, uncommitted files, last commits and open TODOs at startup, resume and after compaction |
| `prompt-secrets.sh` | `UserPromptSubmit` | Blocks a prompt that contains a pasted API key, token or private key before it reaches the model |
| `auto-approve.sh` | `PermissionRequest` | Auto-approves a short list of read-only commands (`git status`, `npm test`...). Never chains or pipes |
| `typecheck.sh` | `PostToolUse` | Runs `tsc --noEmit` after every `.ts` edit and hands errors straight back to Claude |
| `compact-guard.sh` | `PreCompact` | Backs up the transcript and tells the summarizer what must survive compaction |

## Try it

```bash
git clone https://github.com/hasalaonline/claude-hooks-part2
cd claude-hooks-part2
npm install
chmod +x .claude/hooks/*.sh
claude
```

Run `/hooks` inside Claude Code to see them. Requires `jq`.

## Test a hook without Claude

```bash
export CLAUDE_PROJECT_DIR=$PWD
echo '{"prompt":"use key AKIAIOSFODNN7EXAMPLE"}' | .claude/hooks/prompt-secrets.sh
```

Hooks run with your full user permissions. Read them before you install them.

MIT licensed.
