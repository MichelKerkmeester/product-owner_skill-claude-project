---
title: "Implementation Plan: Review improvements"
description: "Fixes the confirmed review findings in the skill first, mirrors each in the Claude Project by hand and measures the command change with trials."
trigger_phrases:
  - "review improvements plan"
importance_tier: "normal"
contextType: "general"
---
<!-- SPECKIT_TEMPLATE_SOURCE: plan-core | v2.4 -->
# Implementation Plan: Review improvements

<!-- SPECKIT_LEVEL: 1 -->

---

<!-- ANCHOR:summary -->
## 1. SUMMARY

### Technical Context

| Aspect | Value |
|--------|-------|
| **Language/Stack** | Markdown, Python, JSON |
| **Framework** | Product Owner hub, its gates and the Claude Project mirror |
| **Storage** | None |
| **Testing** | `run_gates.sh`, router fixtures, trial requests, parity and residency |

### Overview
The command rule changes first, because it touches the most files. The scaffold, wording and router repairs follow, then the kernel. Each skill change gets the same change in its Project mirror in the same step.
<!-- /ANCHOR:summary -->

---

<!-- ANCHOR:quality-gates -->
## 2. QUALITY GATES

### Definition of Ready
- [x] Problem statement clear and scope documented
- [x] Success criteria measurable
- [x] Dependencies identified

### Definition of Done
- [ ] All acceptance criteria met
- [ ] `run_gates.sh` reports no gate red that the baseline had green
- [ ] Docs updated (spec/plan/tasks)
<!-- /ANCHOR:quality-gates -->

---

<!-- ANCHOR:architecture -->
## 3. ARCHITECTURE

### Pattern
One rule sentence, stated in full in `AGENTS.md`, `SKILL.md` and the kernel, and in one line in each mode reference

### Key Components
- **Command rule**: `AGENTS.md`, `SKILL.md`, the kernel, six mode references, the intake templates, the user docs and the playbook
- **Scaffolds**: the Story, Epic and Task templates and the Quick Task example
- **Shared card**: one source in `z — Knowledge/` and six copies
- **Routers**: the skill's router contract with its oracle and kernel copy, and the FigJam type table

### Data Flow
Skill source, then the Project mirror, then the declared statements, the versions and the `SYNC.md` record.
<!-- /ANCHOR:architecture -->

---

<!-- ANCHOR:phases -->
## 4. IMPLEMENTATION PHASES

Follow the ordered tasks in `tasks.md`.
<!-- /ANCHOR:phases -->

---

<!-- ANCHOR:testing -->
## 5. TESTING STRATEGY

The gates run from the final state and are compared with the baseline. Each router change gets a fixture that fails on the old words. Trial requests with Sonnet 5.6 at medium effort check the command rule on both packagings and compare the kernel with and without its router code.
<!-- /ANCHOR:testing -->

---

<!-- ANCHOR:dependencies -->
## 6. DEPENDENCIES

The outer `AI Systems` repository holds the shared card and the declared statements. Parity and residency read committed declarations, so they run after a commit.
<!-- /ANCHOR:dependencies -->

---

<!-- ANCHOR:rollback -->
## 7. ROLLBACK PLAN

Restore the changed files from git in the Product Owner repository. In the outer repository, reverse only the card line and the declared statements, because other work is uncommitted there.
<!-- /ANCHOR:rollback -->

---
