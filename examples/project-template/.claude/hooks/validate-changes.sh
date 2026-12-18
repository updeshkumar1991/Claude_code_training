#!/usr/bin/env bash
# validate-changes.sh - Pre-tool hook to validate file changes
# Receives JSON on stdin, outputs JSON to stdout

set -euo pipefail

input=$(cat)
tool=$(echo "$input" | jq -r '.tool')
file_path=$(echo "$input" | jq -r '.params.file_path // .params.path // ""')
content=$(echo "$input" | jq -r '.params.content // ""')

# Allow by default
allow=true
error=""
modified_params="{}"
message=""

case "$tool" in
    Write|Edit|MultiEdit)
        # Check file size
        if [[ ${#content} -gt 500000 ]]; then
            allow=false
            error="File exceeds 500KB limit. Consider splitting."
        fi

        # Check for secrets patterns
        secret_patterns=(
            "password\s*="
            "api_key\s*="
            "secret\s*="
            "token\s*="
            "private_key"
            "BEGIN.*PRIVATE KEY"
        )

        for pattern in "${secret_patterns[@]}"; do
            if echo "$content" | grep -qiE "$pattern"; then
                allow=false
                error="Potential secret detected: $pattern. Use environment variables instead."
                break
            fi
        done

        # Language-specific checks
        case "$file_path" in
            *.rs)
                # Check for unwrap/expect in production code
                if echo "$content" | grep -qE '\.unwrap\(\)|\.expect\(' && ! echo "$file_path" | grep -qE '(test|example)'; then
                    message="Warning: Consider using proper error handling instead of unwrap/expect"
                fi
                ;;
            *.py)
                # Check for bare except
                if echo "$content" | grep -qE 'except:'; then
                    message="Warning: Bare 'except:' catches everything. Use specific exceptions."
                fi
                ;;
            *.js|*.ts)
                # Check for console.log in non-dev files
                if echo "$content" | grep -q 'console\.log' && ! echo "$file_path" | grep -qE '(test|spec|dev)'; then
                    message="Warning: console.log found in production code"
                fi
                ;;
        esac
        ;;
esac

# Output result
if [[ "$allow" == true ]]; then
    if [[ -n "$message" ]]; then
        jq -n --arg msg "$message" '{allow: true, message: $msg}'
    else
        echo '{"allow": true}'
    fi
else
    jq -n --arg err "$error" '{allow: false, error: $err}'
fi