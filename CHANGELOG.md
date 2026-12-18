# Changelog

All notable changes to this curriculum will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-12-18

### Added
- Complete curriculum restructuring with dev-style organization
- **Modules 0-7** with individual READMEs:
  - Module 0: FCC + NVIDIA NIM Setup (Ubuntu)
  - Module 1: Environment Setup
  - Module 2: Prompt Engineering Labs (5 labs + Git workflow)
  - Module 3: Project & User Scoped Skills (11-step guide)
  - Module 4: MCP Fundamentals
  - Module 5: Advanced MCP
  - Module 6: Subagents Basics
  - Module 7: Agent Teams
- **Reference Guides** with READMEs:
  - Custom SubAgents
  - Hooks & Preprocessing
  - Plugins Development
  - Workshop Presentation
- **Machine-readable curriculum index** (`curriculum/index.yaml`)
- **Example project template** with `.claude/` structure:
  - Path-scoped rules examples
  - Project skills examples
  - Settings configuration
  - Hooks (validate-changes, format-and-lint)
  - Subagents (code-reviewer, test-generator)
- **Skill examples**: api-design, database-migration, security-audit, performance-profiling
- **Development tooling**:
  - `scripts/verify_setup.sh` - Environment prerequisite checker
  - `scripts/check_links.py` - URL validator
  - `scripts/generate_catalog.py` - Catalog generator (MD/JSON/HTML)
  - `Makefile` - Common dev tasks
- **GitHub integration**:
  - Issue templates (bug, content update, new module)
  - PR template
  - Link validation workflow
- **Standard files**: LICENSE (MIT), CONTRIBUTING.md, CODE_OF_CONDUCT.md
- **Configuration**: .gitignore, .editorconfig
- **Assets directories** for diagrams and screenshots
- **Updated main README** with badges, TOC, quick-start table

### Changed
- Renamed all PDFs with meaningful, numbered names
- Moved Module 0 (FCC + NVIDIA NIM) to first position in learning path
- Reorganized flat structure into `modules/` and `references/` directories
- Enhanced all module documentation with objectives, verification, next steps

### Fixed
- Broken internal links in documentation
- Missing prerequisites in module descriptions

## [0.1.0] - 2026-05-20 (Initial)

### Added
- Original PDF-based curriculum
- 12 training modules as PDFs
- Basic README.md

---

## Release Process

1. Update version in `curriculum/index.yaml`
2. Update this CHANGELOG.md
3. Create git tag: `git tag -a vX.Y.Z -m "Release vX.Y.Z"`
4. Push tag: `git push origin vX.Y.Z`
5. GitHub Actions creates release