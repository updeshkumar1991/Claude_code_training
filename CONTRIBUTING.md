# Contributing to Claude Code Training Curriculum

Thank you for contributing! This guide covers how to propose changes, add content, and maintain quality.

## Ways to Contribute

- 🐛 **Bug fixes** - Typos, broken links, incorrect instructions
- 📝 **Content updates** - New labs, updated procedures, version bumps
- 🆕 **New modules** - Additional training topics
- 🔧 **Tooling** - Scripts, automation, CI improvements
- 📚 **Examples** - Skill templates, project templates, subagents
- 🌐 **Translations** - Localize curriculum (future)

## Quick Start

```bash
# 1. Fork and clone
git clone https://github.com/YOUR_FORK/Claude_code_training.git
cd Claude_code_training

# 2. Create feature branch
git checkout -b feat/your-change

# 3. Make changes
# ... edit files ...

# 4. Verify
make verify          # Check environment
make check-links     # Validate URLs
make lint            # Lint scripts

# 5. Commit and push
git add .
git commit -m "feat: your descriptive message"
git push origin feat/your-change

# 6. Open PR
```

## Content Guidelines

### Module PDFs
- **Do not edit PDFs directly** - They are source artifacts
- Instead: Update the corresponding `README.md` in the module directory
- If PDF needs update: Note in PR, maintainers will regenerate

### Module READMEs
Follow the established structure:
```markdown
# Module N: Title
**File:** `NN_Module_Title.pdf`
**Format:** PDF (X pages)
**Prerequisites:** ...
**Estimated Time:** ...

## Overview
...

## Learning Objectives
- [ ] Objective 1
- [ ] Objective 2

## Content
...

## Verification
...

## Next Steps
...
```

### Reference READMEs
```markdown
# Reference: Title
**File:** `Reference_Title.pdf`
**Format:** PDF (X pages)
**Prerequisites:** ...
**Use When:** ...

## Overview
...

## Quick Reference
...

## Related
...
```

### Naming Conventions
- Modules: `NN_Module_Title.pdf` (zero-padded, 2 digits)
- References: `Reference_Category_Topic.pdf`
- Directories: `kebab-case` matching module/reference ID
- Scripts: `snake_case.sh` or `snake_case.py`

## Code Standards

### Shell Scripts (`scripts/*.sh`)
- `#!/usr/bin/env bash`
- `set -euo pipefail`
- Shellcheck clean (`make lint`)
- Formatted with `shfmt -i 4` (`make format`)
- Functions for repeated logic
- Descriptive variable names

### Python Scripts (`scripts/*.py`)
- Type hints where practical
- Black formatted (`make format`)
- Standard library preferred
- Clear docstrings

### YAML (`curriculum/index.yaml`)
- Valid YAML 1.2
- Consistent indentation (2 spaces)
- All modules/references have required fields
- Run `make catalog` to validate

## Pull Request Process

### PR Title Format
```
<type>(<scope>): <description>

Types: feat, fix, docs, refactor, test, chore, ci
Scopes: module-N, reference-X, scripts, examples, docs, ci
```

Examples:
- `fix(module-2): correct lab 3 debugging steps`
- `feat(reference-hooks): add preToolUse example for secret scanning`
- `docs(readme): add workshop schedule template`
- `ci: add link checking workflow`

### PR Description Template
```markdown
## Summary
Brief description of changes

## Type
- [ ] Bug fix
- [ ] New content
- [ ] Documentation update
- [ ] Tooling improvement
- [ ] Example addition

## Testing
- [ ] `make verify` passes
- [ ] `make check-links` passes
- [ ] `make lint` passes
- [ ] Manual verification: [describe]

## Checklist
- [ ] Follows naming conventions
- [ ] Module/README structure maintained
- [ ] No direct PDF edits
- [ ] Curriculum index updated (if adding modules)
- [ ] Examples work end-to-end
```

### Review Criteria
- Content accuracy and completeness
- Consistency with existing style
- All checks pass
- No breaking changes without discussion

## Adding a New Module

1. **Choose next number** (e.g., `08_`)
2. **Create directory**: `modules/08_new_topic/`
3. **Add PDF** (maintainers handle this)
4. **Create `README.md`** following template
5. **Update `curriculum/index.yaml`** with module metadata
6. **Add to learning path** in main `README.md`
7. **Update workshop schedules** if applicable
7. **Run `make catalog-all`** to verify

## Adding a Reference Guide

1. **Create directory**: `references/new_topic/`
2. **Add PDF**
3. **Create `README.md`** following template
4. **Update `curriculum/index.yaml`** references section
5. **Link from relevant modules**

## Adding Examples

1. **Choose category**: `project-template/` or `skill-examples/`
2. **Create files** following existing patterns
4. **Document in example's `README.md`**
5. **Test end-to-end** with a fresh project

## Updating Curriculum Index

The `curriculum/index.yaml` is the single source of truth for:
- Module order and metadata
- Prerequisites and dependencies
- Time estimates
- Tags for filtering
- Workshop schedules

Always update it when:
- Adding/removing modules or references
- Changing prerequisites
- Adjusting time estimates
- Adding tags

Validate with:
```bash
python3 scripts/generate_catalog.py --format json
```

## CI/CD

GitHub Actions run on every PR:
- `verify-links.yml` - Checks all URLs
- `validate-structure.yml` - Verifies directory structure
- `lint-scripts.yml` - Runs shellcheck/py_compile

## Questions?

Open an issue with the `question` label or start a discussion.

---

**Thank you for making this curriculum better!** 🎓