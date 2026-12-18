# Module 3: Project & User Scoped Skills

**File:** `03_Module_Project_User_Skills.pdf`  
**Format:** PDF (12 pages, 11 steps)  
**Prerequisites:** Modules 0-2 complete  
**Estimated Time:** 45-60 minutes

---

## Overview

Configure **persistent, reusable skills** at project and user level — the foundation for team-shared workflows.

---

## Learning Objectives

- [ ] Create project-scoped skills (`.claude/skills/`)
- [ ] Create user-scoped skills (`~/.claude/skills/`)
- [ ] Configure path-scoped rules (`.claude/rules/`)
- [ ] Set up `PROJECT.CLAUDE.md` and `PERSONAL.CLAUDE.local.md`
- [ ] Understand auto-memory behavior
- [ ] Commit project config, keep local overrides private

---

## 11-Step Configuration

| Step | Action | Location |
|------|--------|----------|
| 1 | Create feature branch | `git checkout -b feat/skills-setup` |
| 2 | Add `PROJECT.CLAUDE.md` | Project root |
| 3 | Add path-scoped rules | `.claude/rules/` |
| 4 | Create project skills | `.claude/skills/` |
| 5 | Create user skills | `~/.claude/skills/` |
| 6 | Add `PERSONAL.CLAUDE.local.md` | Project root (gitignored) |
| 7 | Verify in Claude Code | `claude skills list` |
| 8 | Invoke skills on Product API | Test each skill |
| 9 | Observe auto-memory | Check `.claude/memory/` |
| 10 | Commit & merge | Project config only |
| 11 | Quick reference | All config file locations |

---

## File Structure After Setup

```
your-project/
├── .claude/
│   ├── rules/           # Path-scoped rules (committed)
│   ├── skills/          # Project skills (committed)
│   ├── settings.json    # Project settings (committed)
│   ├── CLAUDE.md        # From PROJECT.CLAUDE.md (committed)
│   └── memory/          # Auto-memory (gitignored)
├── PERSONAL.CLAUDE.local.md  # Local overrides (gitignored)
└── .gitignore           # Ignore local files
```

---

## Skill Types

| Scope | Location | Use Case | Shared |
|-------|----------|----------|--------|
| **Project** | `.claude/skills/` | Team workflows, repo-specific | ✅ Yes (via Git) |
| **User** | `~/.claude/skills/` | Personal preferences, global tools | ❌ No (local only) |
| **Path Rules** | `.claude/rules/` | Per-directory behavior | ✅ Yes |

---

## Auto-Memory

- **Location:** `.claude/memory/`
- **Behavior:** Learns from your interactions
- **Privacy:** Never committed (add to `.gitignore`)
- **Control:** Disable with `memory: false` in settings

---

## Verification Commands

```bash
# List all available skills
claude skills list

# Run a specific skill
claude skill <skill-name>

# Check project config
cat .claude/CLAUDE.md

# Verify gitignored files
cat .gitignore | grep -E "PERSONAL|memory"
```

---

## Next Steps

→ **Module 4:** [MCP Fundamentals](../04_mcp_fundamentals/README.md) — Model Context Protocol basics

---

## Resources

- [Skills Documentation](https://docs.anthropic.com/claude-code/skills)
- [Configuration Files](https://docs.anthropic.com/claude-code/configuration)
- [Auto-Memory Guide](https://docs.anthropic.com/claude-code/memory)