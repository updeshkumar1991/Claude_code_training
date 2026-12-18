# Reference: Workshop Presentation

**File:** `Reference_Workshop_Presentation.pdf`  
**Format:** PDF (2.7 MB, slides)  
**Use When:** Instructor-led training sessions, team onboarding, conference workshops

---

## Overview

Complete slide deck for delivering the **Claude Code Training Curriculum** as a structured workshop.

---

## Slide Deck Structure

| Section | Slides | Duration | Modules Covered |
|---------|--------|----------|-----------------|
| Introduction | 5 | 10 min | — |
| Module 0: FCC + NVIDIA Setup | 8 | 15 min | 0 |
| Module 1: Environment Setup | 5 | 10 min | 1 |
| Module 2: Prompt Engineering | 15 | 45 min | 2 |
| Module 3: Skills Configuration | 12 | 30 min | 3 |
| **Break** | — | 15 min | — |
| Module 4: MCP Fundamentals | 18 | 45 min | 4 |
| Module 5: Advanced MCP | 15 | 30 min | 5 |
| Module 6: Subagents | 12 | 30 min | 6 |
| Module 7: Agent Teams | 15 | 30 min | 7 |
| References Overview | 5 | 10 min | Refs |
| Wrap-up / Q&A | 5 | 15 min | — |
| **Total** | **115** | **~5 hours** | **0-7 + Refs** |

---

## Delivery Formats

### 1. Full Day Workshop (6 hours)
```
09:00 - 09:15  Introduction & Setup Verification
09:15 - 10:00  Module 0 + 1 (Environment)
10:00 - 11:00  Module 2 (Prompt Engineering Labs)
11:00 - 11:15  Break
11:15 - 12:15  Module 3 (Skills)
12:15 - 13:15  Lunch
13:15 - 14:15  Module 4 (MCP Fundamentals)
14:15 - 14:45  Module 5 (Advanced MCP)
14:45 - 15:00  Break
15:00 - 15:45  Module 6 (Subagents)
15:45 - 16:30  Module 7 (Agent Teams)
16:30 - 16:45  References, Wrap-up, Q&A
```

### 2. Two Half-Days (3 hours each)
**Day 1:** Modules 0-3 (Foundation)
**Day 2:** Modules 4-7 + References (Advanced)

### 3. Self-Paced + Live Q&A
- Assign Modules 0-3 as pre-work
- Live session: Modules 4-7 deep dive
- Office hours for references

---

## Instructor Notes

### Pre-Workshop Checklist
- [ ] Verify all attendees have Ubuntu/WSL2 access
- [ ] Distribute Module 0 PDF 1 week prior
- [ ] Confirm FCC + NVIDIA NIM working for all
- [ ] Prepare example project repository
- [ ] Test all demo commands

### During Workshop
- **Demo first, then hands-on** — Show, then let them try
- **Pair programming** — Pair experienced with newcomers
- **Timebox labs** — Use timer, move on if stuck
- **Capture questions** — Parking lot for deep dives

### Common Issues & Solutions
| Issue | Solution |
|-------|----------|
| FCC won't start | Check port 3000, `fcc stop && fcc start` |
| NIM API key invalid | Regenerate at NVIDIA NGC, update FCC Admin |
| Claude Code auth fails | `claude auth logout && claude auth login` |
| MCP servers not loading | Check Node version, `npm cache clean` |
| Subagent timeout | Increase timeout in config, simplify prompt |

---

## Customization

### For Your Organization
1. **Brand slides** — Replace logos, colors
2. **Internal examples** — Use your codebase in demos
3. **Policy slides** — Add security/compliance section
4. **Tooling** — Include your internal MCP servers

### Adding/Removing Modules
- **Remove Modules 6-7** for beginner track (3.5 hrs)
- **Add custom module** for domain-specific skills
- **Expand Module 2** for prompt engineering focus

---

## Assets Extracted

| Asset | Source | Location |
|-------|--------|----------|
| Architecture diagrams | Slides 12, 28, 45, 67 | `assets/diagrams/` |
| UI screenshots | Slides 8, 15, 22 | `assets/screenshots/` |
| Code snippets | Throughout | `examples/` |

---

## Related

- [Curriculum Overview](../README.md)
- [Module 0: FCC + NVIDIA Setup](../modules/00_setup_fcc_nvidia_nim/README.md)
- [Module 2: Prompt Engineering Labs](../modules/02_prompt_engineering_labs/README.md)
- [Workshop Schedule Templates](../curriculum/schedule.md)