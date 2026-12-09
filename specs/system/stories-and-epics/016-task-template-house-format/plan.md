---
title: "Implementation Plan: Task template house format"
description: "Changes both format validators against the three reference tasks first, then the task template, Task Mode, the examples, the rules and the playbook, then the Project mirrors and the shared declaration."
trigger_phrases:
  - "task template house format plan"
importance_tier: "normal"
contextType: "general"
---
<!-- SPECKIT_TEMPLATE_SOURCE: plan-core | v2.4 -->
# Implementation Plan: Task template house format

<!-- SPECKIT_LEVEL: 1 -->

---

<!-- ANCHOR:summary -->
## 1. SUMMARY

### Technical Context

| Aspect | Value |
|--------|-------|
| **Language/Stack** | Markdown, Node.js, Python |
| **Framework** | Product Owner hub, `sk-product-owner`, its Claude Project package and the shared Sync Loop |
| **Storage** | None |
| **Testing** | `run_gates.sh`, both `run_fixtures.sh` runners, parity and residency in a scratch clone |

### Overview
Run the gate on copies of the three reference tasks as the red case, then change both validators in step and add two fixtures. Rewrite the four task scaffolds and Task Mode, convert five examples, update the rules, the README and the playbook, rebuild the Project mirrors by a transform proven on the old files, and resync the declaration.
<!-- /ANCHOR:summary -->

---

<!-- ANCHOR:quality-gates -->
## 2. QUALITY GATES

### Definition of Ready
- [x] Problem statement clear and scope documented
- [x] Success criteria measurable
- [x] Dependencies identified

### Definition of Done
- [x] All acceptance criteria met
- [x] Gate results match the baseline apart from the intended changes
- [x] Docs updated (spec/plan/tasks)
<!-- /ANCHOR:quality-gates -->

---

<!-- ANCHOR:architecture -->
## 3. ARCHITECTURE

### Pattern
Gate first, then source, then mirror

### Key Components
- **`benchmark/format/validate-output-format.cjs`**: the reference validator the shared core must reproduce
- **`../z — Claude Project Sync Loop/validate-output-format.cjs`**: the shared core
- **`sk-product-owner/assets/task-templates.md`**: the scaffolds, with `references/task-mode.md` as their rule source
- **`../z — Claude Project Sync Loop/systems.py`**: declares mirror pairs, omitted lines and kernel statements by hash

### Data Flow
Both validators change first. The sources follow, then each mirror is rebuilt from its source by a transform that first reproduces the old mirror byte for byte, and `resync_statement.py` rewrites the one kernel statement the edit touched.
<!-- /ANCHOR:architecture -->

---

<!-- ANCHOR:phases -->
## 4. IMPLEMENTATION PHASES

Follow the ordered tasks in `tasks.md`.
<!-- /ANCHOR:phases -->

---

<!-- ANCHOR:testing -->
## 5. TESTING STRATEGY

The red case is 16 errors from the HEAD validator on copies of the three reference tasks. Parity at HEAD shows two review-due findings on `USER-GUIDE.md` and `flow-mode.md`. The final state must pass all 18 gates and both fixture runners, exit 0 on the references, the examples and the extracted scaffolds, and show no parity finding beyond the HEAD two.
<!-- /ANCHOR:testing -->

---

<!-- ANCHOR:dependencies -->
## 6. DEPENDENCIES

`python3`, `node` and the shared Sync Loop folder one level above this repository. No new package.
<!-- /ANCHOR:dependencies -->

---

<!-- ANCHOR:rollback -->
## 7. ROLLBACK PLAN

Trigger: the team drops the house shape for tasks. Revert the commit carrying this packet in this repository and the matching commit in the Barter repository.
<!-- /ANCHOR:rollback -->

---
