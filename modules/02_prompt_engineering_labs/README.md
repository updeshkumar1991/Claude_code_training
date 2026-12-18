# Module 2: Prompt Engineering Labs

**File:** `02_Module_Prompt_Engineering_Labs.pdf`  
**Format:** PDF Lab Guide (5 labs + appendix)  
**Prerequisites:** Modules 0-1 complete  
**Estimated Time:** 2-3 hours

---

## Overview

Hands-on labs for **Prompt Engineering for Developers** — core techniques through practical exercises.

---

## Learning Objectives

- [ ] Master few-shot, chain-of-thought, and structured prompting
- [ ] Generate, modify, and refactor code with Claude
- [ ] Debug applications using Claude Code
- [ ] Write and improve test suites
- [ ] Generate documentation automatically
- [ ] Apply Git branching workflow for AI-assisted development

---

## Lab Summary

| Lab | Title | Focus | Est. Time |
|-----|-------|-------|-----------|
| 1 | Prompt Engineering | Core techniques, few-shot, CoT | 30 min |
| 2 | Code Generation & Modification | Scaffolding, refactoring, migration | 45 min |
| 3 | Debugging with Claude Code | Log analysis, breakpoint strategies | 30 min |
| 4 | Writing & Improving Tests | Unit, integration, property-based | 45 min |
| 5 | Documentation Generation | API docs, README, architecture | 30 min |
| — | Appendix: Git Branching Workflow | Feature branches, PRs, merges | 15 min |

---

## Lab 1: Prompt Engineering

**Key Techniques:**
- Zero-shot vs few-shot prompting
- Chain-of-thought reasoning
- Structured output (JSON, XML, Markdown)
- Role assignment and context setting

**Exercise:** Create prompts for: code review, bug analysis, feature planning

---

## Lab 2: Code Generation & Modification

**Scenarios:**
- Scaffold new project from spec
- Refactor legacy code to modern patterns
- Migrate between frameworks/languages
- Generate boilerplate (tests, configs, CI)

**Exercise:** Generate a REST API from OpenAPI spec, then add authentication

---

## Lab 3: Debugging with Claude Code

**Approaches:**
- Paste error logs → get root cause analysis
- Share code + test failure → get fix suggestions
- Interactive debugging: set breakpoints, inspect state
- Performance profiling guidance

**Exercise:** Debug a failing test suite with multiple error types

---

## Lab 4: Writing & Improving Tests

**Test Types:**
- Unit tests (happy path + edge cases)
- Integration tests (API, database)
- Property-based tests (invariant checking)
- Mutation testing for test quality

**Exercise:** Achieve 90%+ coverage on a sample module

---

## Lab 5: Documentation Generation

**Outputs:**
- API reference from code + comments
- README with usage examples
- Architecture diagrams (Mermaid)
- Changelog from Git history

**Exercise:** Generate full docs for a sample microservice

---

## Appendix: Git Branching Workflow

```bash
# Feature branch for each lab
git checkout -b lab/prompt-engineering
# ... work ...
git commit -am "Lab 1: Prompt engineering exercises"
git push origin lab/prompt-engineering
# Create PR, review, merge to main
```

---

## Verification

After each lab:
- [ ] Code runs without errors
- [ ] Tests pass
- [ ] Output matches expectations
- [ ] Committed to feature branch

---

## Next Steps

→ **Module 3:** [Project & User Skills](../03_project_user_skills/README.md) — Configure persistent skills for your projects

---

## Resources

- [Prompt Engineering Guide](https://docs.anthropic.com/claude-code/prompt-engineering)
- [Claude Code Best Practices](https://docs.anthropic.com/claude-code/best-practices)