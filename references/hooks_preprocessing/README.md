# Reference: Hooks & Preprocessing

**File:** `Reference_Hooks_Preprocessing.pdf`  
**Format:** PDF (16 pages)  
**Prerequisites:** Module 3 (Skills), basic shell scripting  
**Use When:** Automating workflows, enforcing standards, integrating tools

---

## Overview

Complete guide to **Claude Code hooks** — automate actions before/after tool calls, enforce policies, and integrate with external systems.

---

## Hook Types

| Hook | Trigger | Use Cases |
|------|---------|-----------|
| `preToolUse` | Before any tool executes | Validation, logging, policy enforcement |
| `postToolUse` | After tool completes | Auditing, notifications, cleanup |
| `prePrompt` | Before prompt sent to model | Context injection, prompt rewriting |
| `postPrompt` | After model responds | Response filtering, metrics |
| `sessionStart` | New session begins | Environment setup, auth refresh |
| `sessionEnd` | Session ends | Cleanup, analytics |

---

## Configuration

```json
// .claude/settings.json
{
  "hooks": {
    "preToolUse": [
      {
        "matcher": "Write|Edit|MultiEdit",
        "command": ".claude/hooks/validate-changes.sh"
      },
      {
        "matcher": "Bash",
        "command": ".claude/hooks/audit-command.sh"
      }
    ],
    "postToolUse": [
      {
        "matcher": "Write",
        "command": ".claude/hooks/format-and-lint.sh"
      }
    ],
    "sessionStart": [
      {
        "command": ".claude/hooks/setup-env.sh"
      }
    ]
  }
}
```

---

## Hook Script Interface

### Input (stdin)
```json
{
  "hook": "preToolUse",
  "tool": "Write",
  "params": {
    "file_path": "/project/src/main.rs",
    "content": "fn main() { println!(\"hi\"); }"
  },
  "session_id": "abc-123",
  "timestamp": "2026-01-15T10:30:00Z"
}
```

### Output (stdout) — For `preToolUse`
```json
{
  "allow": true,
  "modified_params": { "content": "formatted content" },
  "message": "Auto-formatted Rust code"
}
```

### Blocking a Tool
```json
{
  "allow": false,
  "error": "File exceeds 500 lines. Split into modules."
}
```

---

## Common Hook Examples

### 1. Auto-format on Write
```bash
#!/bin/bash
# .claude/hooks/format-and-lint.sh
set -e

input=$(cat)
file=$(echo "$input" | jq -r '.params.file_path')
content=$(echo "$input" | jq -r '.params.content')

case "$file" in
  *.rs) formatted=$(echo "$content" | rustfmt) ;;
  *.py) formatted=$(echo "$content" | black -q -) ;;
  *.js|*.ts) formatted=$(echo "$content" | prettier --stdin-filepath "$file") ;;
  *) formatted="$content" ;;
esac

if [ "$formatted" != "$content" ]; then
  jq -n --arg content "$formatted" '{allow: true, modified_params: {content: $content}, message: "Auto-formatted"}'
else
  echo '{"allow": true}'
fi
```

### 2. Block Dangerous Commands
```bash
#!/bin/bash
# .claude/hooks/audit-command.sh

input=$(cat)
cmd=$(echo "$input" | jq -r '.params.command')

dangerous=(
  "rm -rf"
  "sudo"
  "chmod 777"
  "> /dev/sd"
  "dd if="
  "mkfs"
)

for pattern in "${dangerous[@]}"; do
  if [[ "$cmd" == *"$pattern"* ]]; then
    jq -n --arg msg "Blocked dangerous command: $pattern" '{allow: false, error: $msg}'
    exit 0
  fi
done

echo '{"allow": true}'
```

### 3. Inject Context Pre-Prompt
```bash
#!/bin/bash
# .claude/hooks/inject-context.sh

input=$(cat)
prompt=$(echo "$input" | jq -r '.prompt')

# Add project context
context=$(cat <<'EOF'
## Project Context
- Language: Rust 2021
- Framework: Axum
- Testing: cargo test
- Lint: cargo clippy -- -D warnings
EOF
)

new_prompt="${context}\n\n${prompt}"
jq -n --arg prompt "$new_prompt" '{modified_prompt: $prompt}'
```

### 4. Audit Log
```bash
#!/bin/bash
# .claude/hooks/audit-log.sh

input=$(cat)
echo "$input" | jq -c '{timestamp, hook, tool, session_id, params}' >> .claude/logs/audit.log
echo '{"allow": true}'
```

---

## Environment Variables

| Variable | Description |
|----------|-------------|
| `CLAUDE_HOOK` | Hook type (preToolUse, postToolUse, etc.) |
| `CLAUDE_TOOL` | Tool name (Read, Write, Bash, etc.) |
| `CLAUDE_SESSION_ID` | Current session ID |
| `CLAUDE_PROJECT_DIR` | Project root directory |

---

## Debugging Hooks

```bash
# Test hook manually
echo '{"tool":"Write","params":{"file_path":"test.rs","content":"fn main(){}}"}' | .claude/hooks/format-and-lint.sh

# View hook logs
tail -f .claude/logs/hooks.log

# Disable hook temporarily
# In settings.json: "enabled": false
```

---

## Best Practices

1. **Fast execution** — Hooks block; keep under 100ms
2. **Fail open** — Default to `allow: true` on errors
3. **Idempotent** — Safe to run multiple times
4. **No secrets** — Never log sensitive data
5. **Test thoroughly** — Test with various tool params
6. **Version control** — Commit hooks with project

---

## Related

- [Module 3: Project & User Skills](../modules/03_project_user_skills/README.md)
- [Plugins Development](../plugins_development/README.md)
- [Official Hooks Docs](https://docs.anthropic.com/claude-code/hooks)