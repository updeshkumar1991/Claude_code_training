# Reference: Custom SubAgents

**File:** `Reference_Custom_SubAgents.pdf`  
**Format:** PDF (15 pages)  
**Prerequisites:** Module 6 (Subagents Basics)  
**Use When:** Building domain-specific subagents for your team

---

## Overview

Deep-dive guide for designing, implementing, and deploying **custom subagents** tailored to your specific workflows.

---

## Contents

| Section | Description |
|---------|-------------|
| 1 | Subagent Design Principles |
| 2 | Prompt Engineering for Subagents |
| 3 | Tool Selection & Isolation Levels |
| 4 | Output Schemas & Structured Results |
| 5 | Testing & Validation |
| 6 | Distribution & Versioning |
| 7 | Case Studies |

---

## Quick Reference

### Subagent Template

```yaml
# .claude/subagents/<name>.yaml
name: <kebab-case-name>
version: "1.0.0"
description: One-line description for `claude subagent list`
prompt: |
  System prompt defining role, expertise, and behavior.
  
  Include:
  - Persona/role
  - Specific instructions
  - Output format requirements
  - Constraints & guardrails
tools:
  - read
  - write
  - grep
  # Only grant necessary tools
isolation: workspace  # workspace | process | none
timeout: 120000       # ms, max execution time
output_schema:        # Optional: structured output
  type: object
  properties:
    result:
      type: string
    metadata:
      type: object
```

### Prompt Engineering Tips

| Principle | Example |
|-----------|---------|
| **Explicit role** | "You are a senior Rust developer specializing in async systems" |
| **Constrained output** | "Return ONLY valid JSON matching the schema below" |
| **Step-by-step** | "First analyze, then plan, then implement, then verify" |
| **Negative constraints** | "Do NOT modify files outside the target directory" |
| **Examples** | "Good output: {...} Bad output: {...}" |

### Isolation Levels

| Level | Use Case | Trade-off |
|-------|----------|-----------|
| `workspace` | Most tasks | Shares filesystem, isolated context |
| `process` | Security-sensitive | Full process isolation, slower |
| `none` | Trusted, simple tasks | Fastest, shares everything |

---

## Distribution

### Project-Scoped (Team Shared)
```
.claude/subagents/
├── code-reviewer.yaml
├── test-generator.yaml
└── doc-writer.yaml
```
Commit to repo → Available to all team members

### User-Scoped (Personal)
```
~/.claude/subagents/
├── my-debugger.yaml
└── my-refactorer.yaml
```
Personal only, not shared

### Package Distribution (Advanced)
```bash
# Publish as npm package
npm publish @myorg/claude-subagents

# Install in project
npm install @myorg/claude-subagents
# Auto-discovers subagents in package
```

---

## Testing Checklist

- [ ] Unit test: subagent produces expected output for known input
- [ ] Integration test: subagent works in team workflow
- [ ] Edge cases: empty input, malformed input, large input
- [ ] Tool failures: handle missing files, permission errors
- [ ] Timeout: verify respects timeout, cleans up
- [ ] Output schema: validate against JSON schema

---

## Versioning

```yaml
version: "1.2.0"  # SemVer
changelog:
  - "1.2.0: Added support for TypeScript 5.0"
  - "1.1.0: Improved error handling"
  - "1.0.0: Initial release"
```

---

## Related

- [Module 6: Subagents Basics](../modules/06_subagents_basics/README.md)
- [Module 7: Agent Teams](../modules/07_agent_teams/README.md)
- [Hooks & Preprocessing](../hooks_preprocessing/README.md)