# Module 0: FCC + NVIDIA NIM Setup (Ubuntu)

**File:** `00_Setup_FCC_NVIDIA_NIM_Ubuntu.pdf`  
**Format:** PDF (13 sections)  
**Prerequisites:** Ubuntu/Linux, sudo access  
**Estimated Time:** 30-45 minutes

---

## Overview

Set up **Free Claude Code (FCC)** with **NVIDIA NIM** for local LLM hosting on Ubuntu. This is the **first module** — complete it before any other module.

---

## Learning Objectives

- [ ] Install and configure FCC 6.19.33
- [ ] Generate and configure NVIDIA NIM API key
- [ ] Launch FCC server and Admin UI
- [ ] Connect Claude Code to local FCC instance
- [ ] Establish daily startup routine
- [ ] Troubleshoot common issues

---

## Section Summary

| # | Section | Description |
|---|---------|-------------|
| 1 | Update Ubuntu & install curl | System preparation |
| 2 | Install Claude Code | Official CLI installation |
| 3 | Install FCC 6.19.33 | Free Claude Code server |
| 4 | Generate NVIDIA NIM API key | Get API credentials |
| 5 | Start FCC server | Launch local server |
| 6 | Configure NVIDIA NIM in Admin UI | Connect NIM to FCC |
| 7 | Launch Claude Code through FCC | Use local LLM |
| 8 | Daily startup routine | Production workflow |
| 9 | Useful commands reference | Quick command cheatsheet |
| 10 | Troubleshooting (6 issues) | Common fixes |
| 11 | Verification checklist | Validate setup |
| 12 | Official resources | Links to docs |

---

## Quick Verification

After completion, verify:

```bash
# Check FCC status
fcc status

# Verify Claude Code connects to FCC
claude --version

# Test with a simple prompt
claude "Hello from local FCC + NVIDIA NIM!"
```

---

## Troubleshooting Quick Ref

| Issue | Solution |
|-------|----------|
| `curl: command not found` | `sudo apt-get install curl` |
| FCC still running | `pkill -f fcc` then restart |
| "System message inside messages" | Check NIM model compatibility |
| API Error 400 | Verify API key & NIM endpoint |
| Admin UI won't open | Check port 3000, firewall |
| FCC terminal closed | Use `nohup` or `screen`/`tmux` |

---

## Next Steps

→ **Module 1:** [Environment Setup](../01_environment_setup/README.md) — Verify Claude Code works with your FCC setup

---

## Resources

- [FCC Documentation](https://github.com/anthropics/free-claude-code)
- [NVIDIA NIM Documentation](https://docs.nvidia.com/nim/)
- [Claude Code Docs](https://docs.anthropic.com/claude-code)