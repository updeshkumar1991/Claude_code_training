# Makefile - Common development tasks for Claude Code Training Curriculum
# Usage: make <target>

.PHONY: help verify check-links catalog clean install test lint format

# Default target
help:
	@echo "Claude Code Training Curriculum - Development Commands"
	@echo ""
	@echo "Environment:"
	@echo "  make verify          Verify all prerequisites (run before training)"
	@echo "  make verify-fix      Verify and attempt to fix issues"
	@echo ""
	@echo "Documentation:"
	@echo "  make check-links     Validate all URLs in docs (requires requests)"
	@echo "  make catalog         Generate curriculum catalog (Markdown)"
	@echo "  make catalog-json    Generate curriculum catalog (JSON)"
	@echo "  make catalog-html    Generate curriculum catalog (HTML)"
	@echo ""
	@echo "Development:"
	@echo "  make install         Install script dependencies"
	@echo "  make lint            Lint shell scripts (shellcheck)"
	@echo "  make format          Format shell scripts (shfmt)"
	@echo ""
	@echo "Testing:"
	@echo "  make test            Run all tests"
	@echo ""
	@echo "Maintenance:"
	@echo "  make clean           Remove generated files"
	@echo "  make structure       Verify directory structure"

# Environment verification
verify:
	@bash scripts/verify_setup.sh --verbose

verify-fix:
	@bash scripts/verify_setup.sh --fix --verbose

# Link checking
check-links:
	@python3 scripts/check_links.py --verbose

check-links-quick:
	@python3 scripts/check_links.py

# Catalog generation
catalog:
	@python3 scripts/generate_catalog.py --format markdown --output docs/

catalog-json:
	@python3 scripts/generate_catalog.py --format json --output docs/

catalog-html:
	@python3 scripts/generate_catalog.py --format html --output docs/

catalog-all: catalog catalog-json catalog-html

# Dependencies
install:
	@echo "Installing Python dependencies..."
	@pip install -q requests pyyaml
	@echo "Checking shell tools..."
	@command -v shellcheck >/dev/null || echo "  shellcheck not found (install for linting)"
	@command -v shfmt >/dev/null || echo "  shfmt not found (install for formatting)"

# Linting
lint:
	@echo "Linting shell scripts..."
	@find scripts -name "*.sh" -exec shellcheck {} \;
	@echo "Linting Python scripts..."
	@python3 -m py_compile scripts/*.py && echo "  Python syntax OK"

# Formatting
format:
	@echo "Formatting shell scripts..."
	@find scripts -name "*.sh" -exec shfmt -w -i 4 {} \;
	@echo "Formatting Python scripts..."
	@python3 -m black scripts/*.py 2>/dev/null || echo "  black not installed, skipping"

# Testing
test: verify check-links lint
	@echo "All tests passed!"

# Structure verification
structure:
	@echo "Verifying curriculum structure..."
	@bash -c ' \
		required_dirs=( \
			"modules/00_setup_fcc_nvidia_nim" \
			"modules/01_environment_setup" \
			"modules/02_prompt_engineering_labs" \
			"modules/03_project_user_skills" \
			"modules/04_mcp_fundamentals" \
			"modules/05_mcp_advanced" \
			"modules/06_subagents_basics" \
			"modules/07_agent_teams" \
			"references/custom_subagents" \
			"references/hooks_preprocessing" \
			"references/plugins_development" \
			"references/workshop_presentation" \
			"examples/project-template/.claude/rules" \
			"examples/project-template/.claude/skills" \
			"examples/skill-examples" \
			"scripts" \
			"assets/diagrams" \
			"assets/screenshots" \
			"curriculum" \
			".github/ISSUE_TEMPLATE" \
			".github/workflows" \
		); \
		for dir in "$${required_dirs[@]}"; do \
			if [[ -d "$$dir" ]]; then \
				echo "  ✓ $$dir"; \
			else \
				echo "  ✗ MISSING: $$dir"; \
				exit 1; \
			fi; \
		done; \
		echo "All directories present" \
	'

# Clean generated files
clean:
	@rm -rf docs/
	@find . -name "*.pyc" -delete
	@find . -name "__pycache__" -type d -exec rm -rf {} + 2>/dev/null || true
	@echo "Cleaned generated files"

# CI simulation
ci: verify check-links lint structure
	@echo "CI checks passed!"