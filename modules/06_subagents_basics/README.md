# Module 6: Subagents Basics

**File:** `06_Module_Subagents_Basics.pdf`  
**Format:** PDF  
**Prerequisites:** Modules 0-5 complete  
**Estimated Time:** 45-60 minutes

---

## Overview

Learn to create and orchestrate **subagents** — specialized, isolated Claude instances for focused tasks.

---

## Learning Objectives

- [ ] Understand subagent anatomy (prompt, tools, isolation)
- [ ] Know when to use subagents vs. main agent
- [ ] Spawn and manage subagents programmatically
- [ ] Implement inter-subagent communication

---

## Subagent Anatomy

```yaml
# .claude/subagents/code-reviewer.yaml
name: code-reviewer
description: Reviews code for bugs, style, and security
prompt: |
  You are a senior code reviewer. Analyze the provided code for:
  1. Correctness bugs
  2. Security vulnerabilities
  3. Performance issues
  4. Style violations
  5. Missing tests
  
  Output findings in structured format.
tools:
  - read
  - grep
  - glob
  - bash
isolation: workspace  # or "process" for full isolation
```

---

## When to Use Subagents

| Scenario | Use Subagent? | Reason |
|----------|---------------|--------|
| Code review | ✅ Yes | Isolated, focused, repeatable |
| File search | ❌ No | Main agent has tools |
| Complex refactoring | ✅ Yes | Separate context, parallelizable |
| Simple Q&A | ❌ No | Overhead not worth it |
| Parallel tasks | ✅ Yes | True parallelism |
| Security audit | ✅ Yes | Isolation, no main context pollution |

---

## Spawning Subagents

### Via Skill (Recommended)
```bash
# Define in .claude/skills/code-review.yaml
name: code-review
prompt: "Spawn code-reviewer subagent on current changes"
subagent: code-reviewer
```

### Via API (Advanced)
```python
from claude_code import Subagent

reviewer = Subagent(
    name="code-reviewer",
    prompt="Review the diff for security issues",
    tools=["read", "grep"],
    isolation="workspace"
)
result = reviewer.run()
```

---

## Inter-Subagent Communication

**Pattern 1: File-based (Recommended)**
```
Subagent A → writes to .claude/tmp/findings.json
Subagent B → reads .claude/tmp/findings.json
```

**Pattern 2: Structured Output**
```yaml
# Subagent returns structured data
output_schema:
  type: object
  properties:
    findings:
      type: array
      items:
        type: object
        properties:
          file: {type: string}
          line: {type: integer}
          severity: {type: string, enum: [low, medium, high]}
          message: {type: string}
```

**Pattern 3: Main Agent Orchestration**
```python
# Main agent coordinates
results = parallel(
    subagent("code-reviewer", diff),
    subagent("test-generator", diff),
    subagent("doc-updater", diff)
)
# Aggregate results
final_report = aggregate(results)
```

---

## Subagent Configuration

```json
// .claude/settings.json
{
  "subagents": {
    "code-reviewer": {
      "prompt": ".claude/subagents/code-reviewer.md",
      "tools": ["read", "grep", "glob"],
      "isolation": "workspace",
      "timeout": 120000
    },
    "test-generator": {
      "prompt": ".claude/subagents/test-generator.md",
      "tools": ["read", "write", "bash"],
      "isolation": "process",
      "timeout": 180000
    }
  }
}
```

---

## Verification

```bash
# List available subagents
claude subagent list

# Test a subagent
claude subagent run code-reviewer --input "Review PR #42"

# Check subagent logs
cat .claude/logs/subagent-code-reviewer.log
```

---

## Best Practices

1. **Single responsibility** — One task per subagent
2. **Explicit prompts** — Clear instructions, expected output format
3. **Minimal tools** — Only grant necessary tools
4. **Timeout always** — Prevent runaway subagents
5. **Structured output** — Parseable results for orchestration
6. **Test in isolation** — Verify subagent works alone first

---

## Next Steps

→ **Module 7:** [Agent Teams](../07_agent_teams/README.md) — Multi-agent orchestration patterns

---

## Resources

- [Subagents Guide](https://docs.anthropic.com/claude-code/subagents)
- [Custom SubAgents Reference](../references/custom_subagents/README.md)
- [Agent Teams Patterns](../modules/07_agent_teams/README.md)