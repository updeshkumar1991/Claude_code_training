# Claude Code Training Curriculum

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Contributor Covenant](https://img.shields.io/badge/Contributor%20Covenant-2.1-4baaaa.svg)](CODE_OF_CONDUCT.md)
[![Validate Links](https://github.com/updeshkumar1991/Claude_code_training/actions/workflows/validate-links.yml/badge.svg)](https://github.com/updeshkumar1991/Claude_code_training/actions/workflows/validate-links.yml)
[![Validate Structure](https://github.com/updeshkumar1991/Claude_code_training/actions/workflows/validate-links.yml/badge.svg)](https://github.com/updeshkumar1991/Claude_code_training/actions/workflows/validate-links.yml)

A comprehensive, hands-on training program for mastering **Claude Code** — Anthropic's official CLI for AI-assisted development.

---

## 📚 Curriculum Overview

This repository contains a structured learning path from **environment setup** to advanced multi-agent orchestration, organized as a developer-friendly project with machine-readable metadata.

| # | Module | Title | Format | Est. Time | Focus |
|---|--------|-------|--------|-----------|-------|
| 0 | [`modules/00_setup_fcc_nvidia_nim/`](modules/00_setup_fcc_nvidia_nim/) | **FCC + NVIDIA NIM Setup (Ubuntu)** | PDF (13 sections) | 45 min | **Start here** — Free Claude Code + NVIDIA NIM local hosting |
| 1 | [`modules/01_environment_setup/`](modules/01_environment_setup/) | **Environment Setup** | PDF (8 pp) | 20 min | Claude Code installation & authentication |
| 2 | [`modules/02_prompt_engineering_labs/`](modules/02_prompt_engineering_labs/) | **Prompt Engineering Labs** | PDF Lab Guide | 2.5 hrs | **Prompt Engineering for Developers** — 5 labs + Git workflow |
| 3 | [`modules/03_project_user_skills/`](modules/03_project_user_skills/) | **Project & User Skills** | PDF (12 pp) | 1 hr | Project/user-scoped skills, rules, auto-memory |
| 4 | [`modules/04_mcp_fundamentals/`](modules/04_mcp_fundamentals/) | **MCP Fundamentals** | PDF (27 pp) | 1.5 hrs | Model Context Protocol basics |
| 5 | [`modules/05_mcp_advanced/`](modules/05_mcp_advanced/) | **Advanced MCP** | PDF (27 pp) | 1.5 hrs | Advanced MCP patterns & integrations |
| 6 | [`modules/06_subagents_basics/`](modules/06_subagents_basics/) | **Subagents Basics** | PDF | 1 hr | Subagent creation & orchestration |
| 7 | [`modules/07_agent_teams/`](modules/07_agent_teams/) | **Agent Teams** | PDF | 1.5 hrs | Multi-agent team architectures |
| — | [`references/custom_subagents/`](references/custom_subagents/) | **Custom SubAgents** | PDF (15 pp) | 45 min | Building domain-specific subagents |
| — | [`references/hooks_preprocessing/`](references/hooks_preprocessing/) | **Hooks & Preprocessing** | PDF (16 pp) | 45 min | Hooks & pre-processing patterns |
| — | [`references/plugins_development/`](references/plugins_development/) | **Plugins Development** | PDF (12 pp) | 1 hr | Plugin development for Claude Code |
| — | [`references/workshop_presentation/`](references/workshop_presentation/) | **Workshop Presentation** | PDF (2.7 MB) | 30 min | Slides for instructor-led training |

**Total Core Curriculum:** ~10.5 hours | **With References:** ~12.5 hours

---

## 🏗️ Repository Structure

```
Claude_code_training/
├── modules/                    # Core training modules (0-7)
│   ├── 00_setup_fcc_nvidia_nim/
│   ├── 01_environment_setup/
│   ├── 02_prompt_engineering_labs/
│   ├── 03_project_user_skills/
│   ├── 04_mcp_fundamentals/
│   ├── 05_mcp_advanced/
│   ├── 06_subagents_basics/
│   └── 07_agent_teams/
├── references/                 # Deep-dive reference guides
│   ├── custom_subagents/
│   ├── hooks_preprocessing/
│   ├── plugins_development/
│   └── workshop_presentation/
├── examples/                   # Ready-to-use templates
│   ├── project-template/       # Complete .claude/ structure
│   │   ├── .claude/
│   │   │   ├── rules/          # Path-scoped rules examples
│   │   │   ├── skills/         # Project skills examples
│   │   │   ├── hooks/          # Hook scripts
│   │   │   ├── subagents/      # Subagent definitions
│   │   │   └── settings.json   # Example configuration
│   │   └── .gitignore
│   └── skill-examples/         # Sample skill implementations
├── scripts/                    # Development tooling
│   ├── verify_setup.sh         # Environment prerequisite checker
│   ├── check_links.py          # URL validator
│   └── generate_catalog.py     # Catalog generator (MD/JSON/HTML)
├── curriculum/                 # Machine-readable curriculum index
│   └── index.yaml              # Single source of truth
├── assets/                     # Diagrams & screenshots
├── .github/                    # GitHub integration
│   ├── ISSUE_TEMPLATE/         # Bug, content update, new module
│   ├── PULL_REQUEST_TEMPLATE.md
│   └── workflows/              # CI: link check, structure, lint
├── docs/                       # Generated catalog (gitignored)
├── Makefile                    # Common dev tasks
├── LICENSE                     # MIT License
├── CONTRIBUTING.md             # Contribution guide
├── CODE_OF_CONDUCT.md          # Contributor Covenant
├── CHANGELOG.md                # Version history
├── .gitignore
├── .editorconfig
└── README.md                   # This file
```

---

## 🚀 Quick Start

### Prerequisites
- **Ubuntu/Linux** recommended (Module 0 targets Ubuntu)
- **Git** for version control
- **Node.js 18+** (for MCP servers, plugins)
- **sudo access** for Module 0 (FCC installation)

### 1. Verify Environment
```bash
# Clone and check prerequisites
git clone https://github.com/updeshkumar1991/Claude_code_training.git
cd Claude_code_training
make verify
```

### 2. Start Learning
```bash
# Begin with Module 0 (required first)
# Read the guide:
cat modules/00_setup_fcc_nvidia_nim/README.md

# Or open the PDF:
# modules/00_setup_fcc_nvidia_nim/00_Setup_FCC_NVIDIA_NIM_Ubuntu.pdf
```

### 3. Follow the Learning Path

```mermaid
graph TD
    A[Module 0: FCC + NVIDIA NIM Setup] --> B[Module 1: Environment Setup]
    B --> C[Module 2: Prompt Engineering Labs]
    C --> D[Module 3: Skills Configuration]
    D --> E[Module 4: MCP Fundamentals]
    E --> F[Module 5: Advanced MCP]
    F --> G[Module 6: Subagents Basics]
    G --> H[Module 7: Agent Teams]
    H --> I[Reference Guides]
    I --> J[Examples & Customization]
```

**→ Start with Module 0** to get Free Claude Code running locally with NVIDIA NIM, then progress sequentially.

---

## 📖 Module Quick Reference

| Module | Key Outcomes | Next Step |
|--------|--------------|-----------|
| **0** | FCC + NIM running locally | Module 1 |
| **1** | Claude Code verified | Module 2 |
| **2** | 5 labs completed, Git workflow | Module 3 |
| **3** | Project skills configured, `.claude/` structure | Module 4 |
| **4** | MCP servers configured, custom server built | Module 5 |
| **5** | Multi-server composition, auth, prod deployment | Module 6 |
| **6** | Subagents created, isolated, communicating | Module 7 |
| **7** | Agent teams orchestrated (pipeline/parallel/hierarchical) | References |

---

## 🛠️ Development Tooling

### Common Tasks (via Makefile)
```bash
make help           # Show all commands
make verify         # Check environment prerequisites
make check-links    # Validate all URLs in docs
make catalog        # Generate Markdown catalog
make catalog-json   # Generate JSON catalog
make catalog-html   # Generate HTML catalog
make lint           # Lint shell & Python scripts
make format         # Format scripts (shfmt, black)
make structure      # Verify directory structure
make test           # Run all checks
make clean          # Remove generated files
make ci             # Simulate CI locally
```

### Scripts
| Script | Purpose |
|--------|---------|
| `scripts/verify_setup.sh` | Verify Node, Git, Claude Code, FCC, NIM, Python, Docker |
| `scripts/check_links.py` | Check all URLs in `.md`, `.yaml`, `.yml` files |
| `scripts/generate_catalog.py` | Generate catalog from `curriculum/index.yaml` |

### Curriculum Index
The [`curriculum/index.yaml`](curriculum/index.yaml) is the **single source of truth** for:
- Module order, metadata, prerequisites
- Time estimates and tags
- Reference guides
- Examples and workshop schedules
- Machine-readable for tooling/CI

---

## 💡 How to Use This Training

### For Self-Paced Learning
1. **Start with Module 0** — Get FCC + NVIDIA NIM running locally
2. **Complete Module 1** — Verify Claude Code works
3. **Complete each lab in Module 2** — Type every command, experiment
4. **Configure skills in Module 3** — Apply to your own project
5. **Progress sequentially** — Each module builds on the previous

### For Team Workshops
| Format | Duration | Modules |
|--------|----------|---------|
| **Full Day** | 6 hours | 0-7 |
| **Two Half-Days** | 3h × 2 | Day 1: 0-3, Day 2: 4-7 |
| **Beginner Track** | 3.5 hours | 0-3 |
| **Advanced Track** | 4.5 hours | 4-7 |

- Use `references/workshop_presentation/` for instructor-led sessions
- Assign Modules 0–1 as pre-work
- Run hands-on labs in pairs
- Reference guides for deep-dive sessions

### For Reference & Customization
- **Examples**: Copy `examples/project-template/` to new projects
- **Skills**: Adapt `examples/skill-examples/` for your workflows
- **Hooks**: Customize `examples/project-template/.claude/hooks/`
- **Subagents**: Extend `examples/project-template/.claude/subagents/`

---

## 📁 Applying to Your Project

After completing Module 3, your project should have:

```
your-project/
├── .claude/
│   ├── rules/           # Path-scoped rules (committed)
│   ├── skills/          # Project skills (committed)
│   ├── hooks/           # Custom hooks (committed)
│   ├── subagents/       # Subagent definitions (committed)
│   ├── settings.json    # Project settings (committed)
│   ├── CLAUDE.md        # Project instructions (committed)
│   └── memory/          # Auto-memory (gitignored)
├── PERSONAL.CLAUDE.local.md  # Local overrides (gitignored)
└── .gitignore           # Ignore local files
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

# List MCP servers
claude mcp list

# List subagents
claude subagent list
```

---

## 📚 Additional Resources

- [Claude Code Documentation](https://docs.anthropic.com/claude-code)
- [Model Context Protocol Spec](https://modelcontextprotocol.io)
- [Anthropic API Reference](https://docs.anthropic.com/api)
- [MCP Servers Registry](https://github.com/modelcontextprotocol/servers)

---

## 🤝 Contributing

We welcome contributions! See [CONTRIBUTING.md](CONTRIBUTING.md) for details.

### Quick Contribution Guide
1. Fork → Create feature branch → Make changes
2. Run `make test` to verify
3. Open PR with descriptive title
4. Follow PR template

### Contribution Types
- 🐛 Bug fixes (typos, broken links, incorrect steps)
- 📝 Content updates (version bumps, new procedures)
- 🆕 New modules (propose via issue template)
- 🔧 Tooling improvements (scripts, CI, automation)
- 📚 Examples (skill templates, project templates)
- 🌐 Translations (future)

---

## 📄 License

This project is licensed under the MIT License - see [LICENSE](LICENSE) for details.

> **Note:** The PDF training materials may have separate licensing. Check with your organization for distribution permissions.

---

## 🙏 Acknowledgments

- Anthropic for [Claude Code](https://docs.anthropic.com/claude-code)
- Model Context Protocol community
- All contributors who improve this curriculum

---

> **Tip:** Open PDFs side-by-side with your terminal. Complete each lab step before advancing — the muscle memory matters more than reading alone.