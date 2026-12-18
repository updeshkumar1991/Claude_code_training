# Project Skills

Place skill definitions here (`.yaml` or `.md` files) to share across the team.

## Example: `code-review.yaml`
```yaml
name: code-review
version: "1.0.0"
description: "Comprehensive code review for security, performance, and style"
prompt: |
  You are a senior engineer performing a code review. Analyze the changes for:

  1. **Correctness** - Logic bugs, edge cases, error handling
  2. **Security** - Injection, auth bypass, data exposure
  3. **Performance** - N+1 queries, memory leaks, algorithmic complexity
  4. **Maintainability** - Naming, coupling, documentation
  5. **Testing** - Coverage, edge cases, flaky tests

  Output format:
  ```json
  {
    "findings": [
      {"file": "path", "line": 42, "severity": "high|medium|low", "category": "security|performance|style", "message": "..."}
    ],
    "summary": "Overall assessment",
    "approved": true|false
  }
  ```
tools:
  - read
  - grep
  - glob
isolation: workspace
timeout: 120000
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
          severity: {type: string, enum: [high, medium, low]}
          category: {type: string}
          message: {type: string}
    summary: {type: string}
    approved: {type: boolean}
```

## Example: `generate-tests.yaml`
```yaml
name: generate-tests
version: "1.0.0"
description: "Generate comprehensive test suite for a module"
prompt: |
  Generate tests for the provided code. Include:

  1. Happy path tests
  2. Edge cases (empty, null, boundaries)
  3. Error conditions
  4. Property-based tests where applicable
  5. Integration tests for external dependencies

  Follow project testing conventions (see `.claude/rules/`).
tools:
  - read
  - write
  - bash
isolation: workspace
timeout: 180000
```

## Example: `update-docs.yaml`
```yaml
name: update-docs
version: "1.0.0"
description: "Update documentation from code changes"
prompt: |
  Update documentation based on the changes:
  - API reference (from docstrings/OpenAPI)
  - README usage examples
  - Architecture diagrams (Mermaid)
  - Changelog entry

  Use existing documentation style and format.
tools:
  - read
  - write
  - grep
isolation: workspace
timeout: 60000
```

## Loading Skills

Skills in this directory are automatically available to all team members when they clone the repo and run `claude skills list`.