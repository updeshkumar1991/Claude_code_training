# Workshop Schedule Templates

Reusable schedule templates for delivering the curriculum as workshops.

---

## Template 1: Full Day Workshop (6 Hours)

### Pre-Workshop (Attendees)
- Complete Module 0: FCC + NVIDIA NIM Setup
- Complete Module 1: Environment Setup
- Verify: `claude --version` and `fcc status` work

### Schedule

| Time | Duration | Activity | Modules |
|------|----------|----------|---------|
| 09:00 | 15 min | Welcome, introductions, agenda | — |
| 09:15 | 45 min | **Prompt Engineering Labs (Part 1)** | Module 2: Labs 1-2 |
| 10:00 | 15 min | Break | — |
| 10:15 | 45 min | **Prompt Engineering Labs (Part 2)** | Module 2: Labs 3-5 |
| 11:00 | 15 min | Break | — |
| 11:15 | 60 min | **Skills Configuration** | Module 3 |
| 12:15 | 60 min | Lunch | — |
| 13:15 | 60 min | **MCP Fundamentals** | Module 4 |
| 14:15 | 30 min | **Advanced MCP Overview** | Module 5 |
| 14:45 | 15 min | Break | — |
| 15:00 | 45 min | **Subagents Basics** | Module 6 |
| 15:45 | 45 min | **Agent Teams** | Module 7 |
| 16:30 | 15 min | References, Wrap-up, Q&A | References |
| 16:45 | — | End | — |

### Instructor Notes
- **Pair programming** recommended for labs
- **Timebox** each lab strictly; move on if stuck
- **Demo first**, then hands-on
- **Capture questions** in parking lot for end

---

## Template 2: Two Half-Days (3 Hours Each)

### Day 1: Foundation (Modules 0-3)

#### Pre-Work (Required)
- Module 0: FCC + NVIDIA NIM Setup
- Module 1: Environment Setup

| Time | Duration | Activity |
|------|----------|----------|
| 09:00 | 15 min | Welcome, verify setup |
| 09:15 | 60 min | Prompt Engineering Labs 1-3 |
| 10:15 | 15 min | Break |
| 10:30 | 60 min | Prompt Engineering Labs 4-5 + Git |
| 11:30 | 15 min | Break |
| 11:45 | 75 min | Skills Configuration (Module 3) |
| 13:00 | — | End Day 1 |

#### Day 1 Homework
- Review Module 3 `.claude/` structure in own project
- Read Module 4 MCP Fundamentals README

### Day 2: Advanced (Modules 4-7)

| Time | Duration | Activity |
|------|----------|----------|
| 09:00 | 15 min | Recap, questions |
| 09:15 | 60 min | MCP Fundamentals (Module 4) |
| 10:15 | 15 min | Break |
| 10:30 | 45 min | Advanced MCP (Module 5) |
| 11:15 | 15 min | Break |
| 11:30 | 45 min | Subagents Basics (Module 6) |
| 12:15 | 15 min | Break |
| 12:30 | 45 min | Agent Teams (Module 7) |
| 13:15 | 15 min | References, Next Steps, Q&A |
| 13:30 | — | End Day 2 |

---

## Template 3: Beginner Track (3.5 Hours)

*For teams new to AI-assisted development*

| Time | Duration | Activity |
|------|----------|----------|
| Pre-work | 45 min | Module 0: FCC + NVIDIA NIM Setup |
| Pre-work | 20 min | Module 1: Environment Setup |
| 09:00 | 15 min | Welcome, verify setup |
| 09:15 | 90 min | Prompt Engineering Labs (abridged: Labs 1, 2, 4) |
| 10:45 | 15 min | Break |
| 11:00 | 60 min | Skills Configuration (Module 3) |
| 12:00 | 15 min | Next steps, references, Q&A |
| 12:15 | — | End |

**Covers:** Core prompting skills + project configuration
**Skips:** MCP, Subagents, Agent Teams

---

## Template 4: Advanced Track (4.5 Hours)

*For teams with prompting experience, focusing on orchestration*

### Prerequisites
- Completed Modules 0-3
- Familiar with prompt engineering
- Project has `.claude/` configured

| Time | Duration | Activity |
|------|----------|----------|
| 09:00 | 15 min | Recap, verify prerequisites |
| 09:15 | 60 min | MCP Fundamentals (Module 4) |
| 10:15 | 15 min | Break |
| 10:30 | 45 min | Advanced MCP (Module 5) |
| 11:15 | 15 min | Break |
| 11:30 | 45 min | Subagents Basics (Module 6) |
| 12:15 | 15 min | Break |
| 12:30 | 60 min | Agent Teams (Module 7) |
| 13:30 | 15 min | Customization (References), Q&A |
| 13:45 | — | End |

---

## Template 5: Custom Deep-Dive (2 Hours)

*Focus on one specific area*

### Option A: MCP Deep-Dive
| Time | Activity |
|------|----------|
| 0:00 | MCP Fundamentals recap (15 min) |
| 0:15 | Advanced MCP patterns (45 min) |
| 1:00 | Hands-on: Build custom MCP server (45 min) |
| 1:45 | Production deployment patterns (15 min) |

### Option B: Agent Orchestration Deep-Dive
| Time | Activity |
|------|----------|
| 0:00 | Subagents recap (15 min) |
| 0:15 | Agent Teams patterns (45 min) |
| 1:00 | Hands-on: Build agent team (45 min) |
| 1:45 | Verification loops & monitoring (15 min) |

### Option C: Extensibility Deep-Dive
| Time | Activity |
|------|----------|
| 0:00 | Skills & Hooks recap (15 min) |
| 0:15 | Custom SubAgents (30 min) |
| 0:45 | Plugins Development (30 min) |
| 1:15 | Hands-on: Build skill/plugin (45 min) |

---

## Facilitator Checklist

### Before Workshop
- [ ] Verify all attendee environments (run `make verify`)
- [ ] Prepare example project repository
- [ ] Test all demo commands
- [ ] Print/prepare quick-reference cards
- [ ] Set up parking lot (whiteboard/doc for questions)

### During Workshop
- [ ] Start each section with live demo
- [ ] Pair experienced with newcomers
- [ ] Timebox labs (use visible timer)
- [ ] Capture questions for parking lot
- [ ] Encourage experimentation over perfection

### After Workshop
- [ ] Share recording/slides
- [ ] Distribute example project repo
- [ ] Collect feedback (short survey)
- [ ] Schedule follow-up office hours
- [ ] Update curriculum based on feedback

---

## Time Estimates by Module

| Module | Lecture | Hands-on | Total |
|--------|---------|----------|-------|
| 0 | 15 min | 30 min | 45 min |
| 1 | 10 min | 10 min | 20 min |
| 2 | 30 min | 120 min | 150 min |
| 3 | 20 min | 40 min | 60 min |
| 4 | 45 min | 45 min | 90 min |
| 5 | 30 min | 60 min | 90 min |
| 6 | 20 min | 40 min | 60 min |
| 7 | 30 min | 60 min | 90 min |

**Buffer:** Add 15-20% for questions, technical issues, transitions.

---

## Virtual Delivery Adjustments

- **Breakout rooms** for pair programming
- **Screen sharing** for demos
- **Collaborative doc** for parking lot questions
- **Record sessions** for async review
- **Shorter sessions** (2-3h max) with breaks
- **Async pre-work** more critical