# Module 7: Agent Teams

**File:** `07_Module_Agent_Teams.pdf`  
**Format:** PDF  
**Prerequisites:** Modules 0-6 complete  
**Estimated Time:** 1-1.5 hours

---

## Overview

Master **multi-agent orchestration** — coordinating multiple subagents to solve complex tasks through pipelines, parallel execution, and hierarchical workflows.

---

## Learning Objectives

- [ ] Design multi-agent workflows (pipeline, parallel, hierarchical)
- [ ] Implement state sharing between agents
- [ ] Build verification & review loops
- [ ] Handle failures and retries gracefully
- [ ] Monitor team execution

---

## Orchestration Patterns

### 1. Pipeline (Sequential)

```
Input → Agent A → Agent B → Agent C → Output
```

**Use Case:** Code generation → Review → Test → Document

```python
def pipeline_workflow(input_data):
    result = input_data
    for agent in ["generator", "reviewer", "tester", "documenter"]:
        result = subagent(agent, result)
        if result.has_errors:
            return handle_failure(agent, result)
    return result
```

---

### 2. Parallel (Fan-out/Fan-in)

```
         ┌→ Agent A →┐
Input →  ├→ Agent B →├→ Aggregator → Output
         └→ Agent C →┘
```

**Use Case:** Analyze multiple files, generate tests for multiple modules

```python
def parallel_workflow(input_data):
    tasks = partition(input_data)  # Split work
    results = parallel(
        subagent("analyzer", task) for task in tasks
    )
    return aggregate(results)
```

---

### 3. Hierarchical (Manager + Workers)

```
Manager Agent
    │
    ├── Worker 1 (specialized)
    ├── Worker 2 (specialized)
    └── Worker 3 (specialized)
```

**Use Case:** Complex feature development with planning

```python
def hierarchical_workflow(goal):
    plan = subagent("planner", goal)  # Creates task breakdown
    tasks = plan.tasks
    
    # Manager assigns and monitors
    results = []
    for task in tasks:
        worker = select_worker(task.type)
        result = subagent(worker, task)
        results.append(result)
        
        # Manager reviews each result
        if not subagent("reviewer", result).approved:
            result = subagent(worker, task, feedback=reviewer.feedback)
    
    return assemble(results)
```

---

### 4. Verification Loops

```
Generator → Verifier → (if fail) → Generator → Verifier → ...
```

```python
def verified_generation(task, max_retries=3):
    for attempt in range(max_retries):
        output = subagent("generator", task)
        verdict = subagent("verifier", output)
        
        if verdict.passed:
            return output
        
        task = refine_task(task, verdict.feedback)
    
    raise MaxRetriesExceeded()
```

---

## State Sharing

### Shared Context (Read-only)
```python
# All agents read from shared context
context = {
    "project_spec": load_spec(),
    "coding_standards": load_standards(),
    "api_contracts": load_contracts()
}
```

### Shared Workspace (Read/Write)
```
.claude/workspace/
├── shared/
│   ├── spec.md
│   ├── interfaces.json
│   └── decisions.log
├── agent-a/
│   └── output.json
└── agent-b/
    └── output.json
```

### Message Passing
```python
# Agent A sends message to Agent B
message_bus.send(
    to="test-generator",
    type="NEW_INTERFACE",
    payload={"interface": new_api, "changed_by": "api-designer"}
)
```

---

## Team Configuration

```yaml
# .claude/teams/feature-team.yaml
name: feature-development-team
agents:
  - name: planner
    role: planning
    subagent: task-planner
  - name: backend
    role: implementation
    subagent: backend-developer
  - name: frontend
    role: implementation
    subagent: frontend-developer
  - name: tester
    role: verification
    subagent: test-engineer
  - name: reviewer
    role: quality
    subagent: code-reviewer
orchestration: hierarchical
max_parallel: 3
timeout: 600000
```

---

## Error Handling & Resilience

| Strategy | Implementation |
|----------|----------------|
| **Retry** | Exponential backoff, max 3 attempts |
| **Fallback** | Degraded mode (e.g., skip tests if generator fails) |
| **Circuit Breaker** | Stop calling failing agent, alert |
| **Checkpoint** | Save state every N steps, resume on failure |
| **Dead Letter** | Capture failed tasks for manual review |

---

## Monitoring

```python
# Emit events for observability
event_bus.emit("agent.started", {"agent": "backend", "task": "auth-api"})
event_bus.emit("agent.completed", {"agent": "backend", "duration_ms": 45000, "status": "success"})
event_bus.emit("agent.failed", {"agent": "tester", "error": "timeout", "retry": 2})
```

**Dashboard Metrics:**
- Team throughput (tasks/hour)
- Agent utilization
- Verification pass rate
- Mean time to recovery

---

## Verification

```bash
# Run a team workflow
claude team run feature-development-team --goal "Add OAuth2 login"

# Check team status
claude team status feature-development-team

# View execution trace
claude team trace feature-development-team --last
```

---

## Best Practices

1. **Explicit contracts** — Define input/output schemas for each agent
2. **Idempotency** — Agents should be safely retryable
3. **Observability** — Log everything, emit events
4. **Bounded parallelism** — Limit concurrent agents
5. **Graceful degradation** — Partial results > total failure
6. **Human in the loop** — Escalation path for stuck teams

---

## Next Steps

→ **References:** [Custom SubAgents](../references/custom_subagents/README.md) | [Hooks & Preprocessing](../references/hooks_preprocessing/README.md) | [Plugins Development](../references/plugins_development/README.md)

---

## Resources

- [Agent Teams Guide](https://docs.anthropic.com/claude-code/agent-teams)
- [Workflow Patterns](https://docs.anthropic.com/claude-code/workflows)
- [Custom SubAgents Reference](../references/custom_subagents/README.md)