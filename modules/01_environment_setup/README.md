# Module 1: Environment Setup

**File:** `01_Module_Setup_Environment.pdf`  
**Format:** PDF (8 pages)  
**Prerequisites:** Module 0 complete (FCC + NVIDIA NIM running)  
**Estimated Time:** 15-20 minutes

---

## Overview

Verify your Claude Code installation works correctly with the FCC + NVIDIA NIM setup from Module 0.

---

## Learning Objectives

- [ ] Confirm Claude Code CLI installation
- [ ] Configure authentication
- [ ] Verify version and connectivity
- [ ] Test basic command execution

---

## Key Steps

1. **Verify Installation**
   ```bash
   claude --version
   ```

2. **Configure Authentication** (if not done in Module 0)
   - Run `claude auth login` or configure via FCC Admin UI

3. **Test Connection**
   ```bash
   claude "Print 'Hello World' and confirm you're running via FCC"
   ```

---

## Verification Checklist

- [ ] `claude --version` shows expected version
- [ ] Authentication successful
- [ ] Simple prompt returns response from local NIM
- [ ] No API errors or timeouts

---

## Common Issues

| Issue | Fix |
|-------|-----|
| Command not found | Ensure FCC added to PATH, restart shell |
| Auth fails | Re-run `claude auth login` or check FCC Admin UI |
| Timeout | Check FCC server running (`fcc status`), NIM healthy |

---

## Next Steps

→ **Module 2:** [Prompt Engineering Labs](../02_prompt_engineering_labs/README.md) — Hands-on prompt engineering exercises

---

## Resources

- [Claude Code Installation](https://docs.anthropic.com/claude-code/installation)
- [Authentication Guide](https://docs.anthropic.com/claude-code/authentication)