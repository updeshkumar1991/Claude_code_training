# Claude Code Training Curriculum

A comprehensive, hands-on training program for mastering **Claude Code** — Anthropic's official CLI for AI-assisted development.

---

## 📚 Curriculum Overview

This repository contains a structured learning path from fundamentals to advanced multi-agent orchestration:

| Module | Title | Format | Focus |
|--------|-------|--------|-------|
| 1 | **Module_one_setup** | PDF (8 pp) | Environment setup & Claude Code installation |
| 2 | **Module_Two_Project-Setup** | PDF (Lab Guide) | **Prompt Engineering for Developers** — 5 labs + Git workflow |
| 3 | **Module_three_Skill1** | PDF (12 pp) | **Project & User Scoped Skills** — Configuration, rules, auto-memory |
| 4 | **MCP_1** | PDF (27 pp) | **Model Context Protocol** fundamentals |
| 5 | **Advance_MCP** | PDF (27 pp) | Advanced MCP patterns & integrations |
| 6 | **Subagents_1** | PDF | Subagent creation & orchestration basics |
| 7 | **AgentTeams** | PDF | Multi-agent team architectures |
| 8 | **FCC_NVIDIA_Setup** | PDF (13 sections) | Free Claude Code + NVIDIA NIM on Ubuntu |
| — | **CustomSubAgent.pdf** | PDF (15 pp) | Building custom subagents |
| — | **HooksAndPre.pdf** | PDF (16 pp) | Hooks & pre-processing patterns |
| — | **plugins.pdf** | PDF (12 pp) | Plugin development for Claude Code |
| — | **fullPPT** | PDF (2.7 MB) | Presentation slides for workshops |

---

## 🚀 Getting Started

### Prerequisites
- **Claude Code** installed (`npm install -g @anthropic-ai/claude-code` or via installer)
- **Git** for version control
- **Node.js 18+** (for MCP servers, plugins)
- **Ubuntu/Linux** recommended (FCC_NVIDIA_Setup targets Ubuntu)

### Recommended Learning Path

```mermaid
graph TD
    A[Module 1: Setup] --> B[Module 2: Prompt Engineering Labs]
    B --> C[Module 3: Skills Configuration]
    C --> D[MCP_1: MCP Fundamentals]
    D --> E[Advance_MCP: Advanced Patterns]
    E --> F[Subagents_1: Subagent Basics]
    F --> G[AgentTeams: Multi-Agent Teams]
    G --> H[FCC_NVIDIA_Setup: Local LLM Hosting]
    H --> I[CustomSubAgent / HooksAndPre / plugins: Extensibility]
```

---

## 📖 Module Details

### Module 1: Setup (`Module_one_setup`)
- Install Claude Code CLI
- Configure authentication
- Verify installation with `claude --version`

### Module 2: Prompt Engineering for Developers (`Module_Two_Project-Setup`)
**5 Hands-on Labs:**
1. **Prompt Engineering** — Core techniques, few-shot, chain-of-thought
2. **Code Generation & Modification** — Scaffolding, refactoring, migration
3. **Debugging with Claude Code** — Log analysis, breakpoint strategies
4. **Writing & Improving Tests** — Unit, integration, property-based testing
5. **Documentation Generation** — API docs, README, architecture diagrams
- **Appendix:** Git Branching Workflow Quick Reference

### Module 3: Project & User Scoped Skills (`Module_three_Skill1`)
**11-Step Configuration Guide:**
1. Create feature branch for skills
2. Add `PROJECT.CLAUDE.md` (project-scoped instructions)
3. Configure path-scoped rules in `.claude/rules/`
4. Create project-scoped skills in `.claude/skills/`
5. Create user-scoped skills in `~/.claude/skills/`
6. Add `PERSONAL.CLAUDE.local.md` for local overrides
7. Verify setup in Claude Code
8. Invoke skills on a sample Product API
9. Observe auto-memory behavior
10. Commit project files & merge to main
11. Quick reference: all configuration files

### Module 4: MCP Fundamentals (`MCP_1`)
- What is Model Context Protocol
- MCP server/client architecture
- Built-in MCP servers (filesystem, git, etc.)
- Building custom MCP servers

### Module 5: Advanced MCP (`Advance_MCP`)
- Composing multiple MCP servers
- Authentication & authorization patterns
- Performance optimization
- Production deployment considerations

### Module 6: Subagents (`Subagents_1`)
- Subagent anatomy (prompt, tools, isolation)
- When to use subagents vs. main agent
- Spawning & managing subagents
- Inter-subagent communication

### Module 7: Agent Teams (`AgentTeams`)
- Multi-agent orchestration patterns
- Pipeline, parallel, and hierarchical workflows
- State sharing & coordination
- Verification & review loops

### Module 8: FCC + NVIDIA NIM (`FCC_NVIDIA_Setup`)
**13 Sections:**
1. Update Ubuntu & install curl
2. Install Claude Code
3. Install FCC 6.19.33
4. Generate NVIDIA NIM API key
5. Start FCC server
6. Configure NVIDIA NIM in FCC Admin UI
7. Launch Claude Code through FCC
8. Daily startup routine
9. Useful commands reference
10. **Troubleshooting (6 common issues)**
11. Verification checklist
12. Official resources

---

## 🛠️ Reference Guides

| Guide | Purpose |
|-------|---------|
| **CustomSubAgent.pdf** | Design & deploy domain-specific subagents |
| **HooksAndPre.pdf** | Automate workflows with pre/post-tool hooks |
| **plugins.pdf** | Extend Claude Code UI & behavior with plugins |

---

## 💡 How to Use This Training

### For Self-Paced Learning
1. **Start with Module 1** — Ensure your environment works
2. **Complete each lab in Module 2** — Type every command, experiment with variations
3. **Configure skills in Module 3** — Apply to your own project
4. **Progress sequentially** — Each module builds on the previous

### For Team Workshops
- Use `fullPPT` for instructor-led sessions
- Assign Modules 2–3 as pre-work
- Run Modules 4–7 as hands-on lab days
- Module 8 for advanced/infrastructure track

### For Reference
- Keep `CustomSubAgent.pdf`, `HooksAndPre.pdf`, `plugins.pdf` bookmarked
- Use Module 3's "Quick Reference" for configuration file locations
- FCC troubleshooting guide for local LLM issues

---

## 📁 Applying to Your Project

After completing Module 3, your project should have:

```
your-project/
├── .claude/
│   ├── rules/           # Path-scoped rules
│   ├── skills/          # Project-scoped skills
│   ├── settings.json    # Project settings
│   └── CLAUDE.md        # Project instructions (from PROJECT.CLAUDE.md)
├── PERSONAL.CLAUDE.local.md  # Your local overrides (gitignored)
└── .gitignore           # Ensure PERSONAL.CLAUDE.local.md is ignored
```

---

## 🔗 Helpful Commands

```bash
# Verify Claude Code installation
claude --version

# List available skills
claude skills list

# Run a specific skill
claude skill <skill-name>

# Start FCC server (Module 8)
fcc start

# Check FCC status
fcc status
```

---

## 📚 Additional Resources

- [Claude Code Documentation](https://docs.anthropic.com/claude-code)
- [Model Context Protocol Spec](https://modelcontextprotocol.io)
- [Anthropic API Reference](https://docs.anthropic.com/api)

---

## 🤝 Contributing

This is a training curriculum — contributions welcome for:
- Typos/clarifications in lab instructions
- Additional troubleshooting cases
- New skill examples
- Updated version compatibility notes

---

## 📄 License

Internal training materials. Check with your organization for distribution permissions.

---

> **Tip:** Open PDFs side-by-side with your terminal. Complete each lab step before advancing — the muscle memory matters more than reading alone.