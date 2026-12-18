#!/usr/bin/env bash
# format-and-lint.sh - Post-tool hook to auto-format and lint
# Receives JSON on stdin, outputs JSON to stdout (for preToolUse) or logs (for postToolUse)

set -euo pipefail

input=$(cat)
tool=$(echo "$input" | jq -r '.tool')
file_path=$(echo "$input" | jq -r '.params.file_path // .params.path // ""')
content=$(echo "$input" | jq -r '.params.content // ""')

# Only process Write tool for postToolUse
if [[ "$tool" != "Write" ]]; then
    exit 0
fi

# Skip if no content
if [[ -z "$content" ]]; then
    exit 0
fi

formatted="$content"
changed=false

# Format based on file extension
case "$file_path" in
    *.rs)
        if command -v rustfmt &> /dev/null; then
            formatted=$(echo "$content" | rustfmt --edition 2021 2>/dev/null || echo "$content")
            [[ "$formatted" != "$content" ]] && changed=true
        fi
        ;;
    *.py)
        if command -v black &> /dev/null; then
            formatted=$(echo "$content" | black --quiet - 2>/dev/null || echo "$content")
            [[ "$formatted" != "$content" ]] && changed=true
        fi
        ;;
    *.js|*.ts|*.jsx|*.tsx)
        if command -v prettier &> /dev/null; then
            formatted=$(echo "$content" | prettier --stdin-filepath "$file_path" 2>/dev/null || echo "$content")
            [[ "$formatted" != "$content" ]] && changed=true
        fi
        ;;
    *.go)
        if command -v gofmt &> /dev/null; then
            formatted=$(echo "$content" | gofmt 2>/dev/null || echo "$content")
            [[ "$formatted" != "$content" ]] && changed=true
        fi
        ;;
    *.sh)
        if command -v shfmt &> /dev/null; then
            formatted=$(echo "$content" | shfmt -i 4 2>/dev/null || echo "$content")
            [[ "$formatted" != "$content" ]] && changed=true
        fi
        ;;
esac

# Log formatting action
if [[ "$changed" == true ]]; then
    echo "[$(date -Iseconds)] Auto-formatted: $file_path" >> .claude/logs/hooks.log
fi

# Run linters (non-blocking)
case "$file_path" in
    *.rs)
        if command -v cargo &> /dev/null && [[ -f Cargo.toml ]]; then
            cargo clippy -- -D warnings 2>&1 | head -20 >> .claude/logs/hooks.log || true
        fi
        ;;
    *.py)
        if command -v ruff &> /dev/null; then
            echo "$content" | ruff check --stdin-filename "$file_path" - 2>&1 >> .claude/logs/hooks.log || true
        fi
        ;;
    *.js|*.ts)
        if command -v eslint &> /dev/null; then
            echo "$content" | eslint --stdin --stdin-filename "$file_path" 2>&1 >> .claude/logs/hooks.log || true
        fi
        ;;
esac

exit 0