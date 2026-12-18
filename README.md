# Claude Code Training Curriculum

A comprehensive, hands-on training program for mastering **Claude Code** — Anthropic's official CLI for AI-assisted development.

---

## 📚 Curriculum Overview

This repository contains a structured learning path from **environment setup** to advanced multi-agent orchestration:

| # | File | Title | Format | Focus |
|---|------|-------|--------|-------|
| 0 | `00_Setup_FCC_NVIDIA_NIM_Ubuntu.pdf` | **FCC + NVIDIA NIM Setup (Ubuntu)** | PDF (13 sections) | **Start here** — Free Claude Code + NVIDIA NIM local hosting |
| 1 | `01_Module_Setup_Environment.pdf` | **Module 1: Environment Setup** | PDF (8 pp) | Claude Code installation & authentication |
| 2 | `02_Module_Prompt_Engineering_Labs.pdf` | **Module 2: Prompt Engineering Labs** | PDF (Lab Guide) | **Prompt Engineering for Developers** — 5 labs + Git workflow |
| 3 | `03_Module_Project_User_Skills.pdf` | **Module 3: Project & User Skills** | PDF (12 pp) | Project/user-scoped skills, rules, auto-memory |
| 4 | `04_Module_MCP_Fundamentals.pdf` | **Module 4: MCP Fundamentals** | PDF (27 pp) | Model Context Protocol basics |
| 5 | `05_Module_MCP_Advanced.pdf` | **Module 5: Advanced MCP** | PDF (27 pp) | Advanced MCP patterns & integrations |
| 6 | `06_Module_Subagents_Basics.pdf` | **Module 6: Subagents Basics** | PDF | Subagent creation & orchestration |
| 7 | `07_Module_Agent_Teams.pdf` | **Module 7: Agent Teams** | PDF | Multi-agent team architectures |
| — | `Reference_Custom_SubAgents.pdf` | **Reference: Custom SubAgents** | PDF (15 pp) | Building domain-specific subagents |
| — | `Reference_Hooks_Preprocessing.pdf` | **Reference: Hooks & Preprocessing** | PDF (16 pp) | Hooks & pre-processing patterns |
| — | `Reference_Plugins_Development.pdf` | **Reference: Plugins Development** | PDF (12 pp) | Plugin development for Claude Code |
| — | `Reference_Workshop_Presentation.pdf` | **Reference: Workshop Presentation** | PDF (2.7 MB) | Slides for instructor-led training |

---

## 🚀 Getting Started

### Prerequisites
- **Ubuntu/Linux** recommended (Module 0 targets Ubuntu)
- **Git** for version control
- **Node.js 18+** (for MCP servers, plugins)

### Recommended Learning Path

```mermaid
graph TD
    A[Module 0: FCC + NVIDIA NIM Setup] --> B[Module 1: Environment Setup]
    B --> C[Module 2: Prompt Engineering Labs]
    C --> D[Module 3: Skills Configuration]
    D --> E[Module 4: MCP Fundamentals]
    E --> F[Module 5: Advanced MCP]
    F --> G[Module 6: Subagents Basics]
    G --> H[Module 7: Agent Teams]
    H --> I[Reference Guides: Custom SubAgents / Hooks / Plugins]
```

**Start with Module 0** to get Free Claude Code running locally with NVIDIA NIM, then progress sequentially.

---

## 📖 Module Details

### Module 0: FCC + NVIDIA NIM Setup (`00_Setup_FCC_NVIDIA_NIM_Ubuntu.pdf`)
**13 Sections — Complete this FIRST:**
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

### Module 1: Environment Setup (`01_Module_Setup_Environment.pdf`)
- Install Claude Code CLI
- Configure authentication
- Verify installation with `claude --version`

### Module 2: Prompt Engineering for Developers (`02_Module_Prompt_Engineering_Labs.pdf`)
**5 Hands-on Labs:**
1. **Prompt Engineering** — Core techniques, few-shot, chain-of-thought
2. **Code Generation & Modification** — Scaffolding, refactoring, migration
3. **Debugging with Claude Code** — Log analysis, breakpoint strategies
4. **Writing & Improving Tests** — Unit, integration, property-based testing
5. **Documentation Generation** — API docs, README, architecture diagrams
- **Appendix:** Git Branching Workflow Quick Reference

### Module 3: Project & User Scoped Skills (`03_Module_Project_User_Skills.pdf`)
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

### Module 4: MCP Fundamentals (`04_Module_MCP_Fundamentals.pdf`)
- What is Model Context Protocol
- MCP server/client architecture
- Built-in MCP servers (filesystem, git, etc.)
- Building custom MCP servers

### Module 5: Advanced MCP (`05_Module_MCP_Advanced.pdf`)
- Composing multiple MCP servers
- Authentication & authorization patterns
- Performance optimization
- Production deployment considerations

### Module 6: Subagents Basics (`06_Module_Subagents_Basics.pdf`)
- Subagent anatomy (prompt, tools, isolation)
- When to use subagents vs. main agent
- Spawning & managing subagents
- Inter-subagent communication

### Module 7: Agent Teams (`07_Module_Agent_Teams.pdf`)
- Multi-agent orchestration patterns
- Pipeline, parallel, and hierarchical workflows
- State sharing & coordination
- Verification & review loops

---

## 🛠️ Reference Guides

| Guide | Purpose |
|-------|---------|
| `Reference_Custom_SubAgents.pdf` | Design & deploy domain-specific subagents |
| `Reference_Hooks_Preprocessing.pdf` | Automate workflows with pre/post-tool hooks |
| `Reference_Plugins_Development.pdf` | Extend Claude Code UI & behavior with plugins |
| `Reference_Workshop_Presentation.pdf` | Instructor slides for workshop delivery |

---

## 💡 How to Use This Training

### For Self-Paced Learning
1. **Start with Module 0** — Get FCC + NVIDIA NIM running locally
2. **Complete Module 1** — Verify Claude Code works
3. **Complete each lab in Module 2** — Type every command, experiment with variations
4. **Configure skills in Module 3** — Apply to your own project
5. **Progress sequentially** — Each module builds on the previous

### For Team Workshops
- Use `Reference_Workshop_Presentation.pdf` for instructor-led sessions
- Assign Modules 0–1 as pre-work (environment setup)
- Run Modules 2–3 as Day 1 hands-on labs
- Run Modules 4–5 as Day 2 (MCP)
- Run Modules 6–7 as Day 3 (Agents)
- Reference guides for deep-dive sessions

### For Reference
- Keep reference guides bookmarked for extensibility work
- Use Module 3's "Quick Reference" for configuration file locations
- Module 0 troubleshooting guide for local LLM issues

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

# Start FCC server (Module 0)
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