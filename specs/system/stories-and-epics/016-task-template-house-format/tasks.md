---
title: "Tasks: Task template house format"
description: "Task Format: T### [P?] Description (file path). Verify: <command> prints <expected output>"
trigger_phrases:
  - "task template house format tasks"
importance_tier: "normal"
contextType: "general"
---
<!-- SPECKIT_TEMPLATE_SOURCE: tasks-core | v2.4 -->
# Tasks: Task template house format

<!-- SPECKIT_LEVEL: 1 -->

---

<!-- ANCHOR:notation -->
## Task Notation

| Prefix | Meaning |
|--------|---------|
| `[ ]` | Pending |
| `[x]` | Completed |
| `[P]` | Parallelizable |
| `[B]` | Blocked |

**Task Format**: `T### [P?] Description (file path). Verify: <command> prints <expected output>`

`V` is `benchmark/format/validate-output-format.cjs`. `SL` is `../z — Claude Project Sync Loop`. Commands run from the Product Owner root.
<!-- /ANCHOR:notation -->

---

<!-- ANCHOR:phase-1 -->
## Phase 1: Setup

- [x] T001 Run the HEAD validator on copies of the three reference tasks with `[ ]` written `[]` as the red case. Verify: 16 Checklist errors, 10 in Pin Multiple Messages and 6 in Translation
<!-- /ANCHOR:phase-1 -->

---

<!-- ANCHOR:phase-2 -->
## Phase 2: Implementation

- [x] T002 Read a task off its team lead and open its sections on `N\. **Title**` lines or `### **` headings, with no divider needed under its Checklist, in both validators (`V`, `SL/validate-output-format.cjs`). Verify: both exit 0 on the three copies
- [x] T003 Add `task-requirements-silent.md` and `task-checklist-scope-violation.md` with three runner checks (`benchmark/format/`). Verify: `bash benchmark/format/run_fixtures.sh` prints `PASSED all format-validator fixtures`
- [x] T004 Rewrite Sections 2 to 5 of the template (`sk-product-owner/assets/task-templates.md`). Verify: each extracted scaffold exits 0 under `SL/validate-output-format.cjs --system product-owner`
- [x] T005 Rewrite Task Mode Sections 2 to 5 with Patterns A, B and C (`sk-product-owner/references/task-mode.md`). Verify: `rg -c 'Requirement Section Patterns' sk-product-owner/references/task-mode.md` prints 2
- [x] T006 Convert the five task examples (`sk-product-owner/assets/examples/task/`). Verify: each exits 0 under the shared validator
- [x] T007 Update `SKILL.md` rules 10 and 11 word for word neutral, the skill README, Story Mode and `AGENTS.md` (`sk-product-owner/SKILL.md`). Verify: `validate_skill_package.py --strict` passes at the 5000 word cap
- [x] T008 Update the playbook scenarios that name the task shape and remap their line citations (`sk-product-owner/manual-testing-playbook/`). Verify: a search of the playbook for the backticked H3 Requirements heading finds none
<!-- /ANCHOR:phase-2 -->

---

<!-- ANCHOR:phase-3 -->
## Phase 3: Project

- [x] T009 Rebuild the Task Templates, Task Mode and five example mirrors by a transform that reproduces each old mirror first, and carry the block names into the Story Mode mirror (`claude project/knowledge/`). Verify: each transform reproduced the old mirror byte for byte before writing
- [x] T010 Change kernel rule 4, move the kernel to v1.2.26 with its README claims and add the dated parity note (`claude project/Custom Instructions.md`, `SYNC.md`). Verify: `rg -c 'v1.2.26' 'claude project/Custom Instructions.md'` prints 1
- [x] T011 Resync the rule 4 statement and the two declared omitted lines (`SL/systems.py`). Verify: a second `resync_statement.py` run reports the key already carries the new text
<!-- /ANCHOR:phase-3 -->

---

<!-- ANCHOR:phase-4 -->
## Phase 4: Verification

- [x] T012 Rerun every gate and runner from the final state. Verify: results in `implementation-summary.md`
- [x] T013 Run parity and residency in a sparse scratch clone with only this change committed. Verify: `PASSED 1 system(s)` and the two parity findings HEAD shows
<!-- /ANCHOR:phase-4 -->

---

<!-- ANCHOR:completion -->
## Completion Criteria

- [x] All tasks marked `[x]`
- [x] No `[B]` blocked tasks remaining
- [x] Manual verification passed
<!-- /ANCHOR:completion -->

---

<!-- ANCHOR:cross-refs -->
## Cross-References

- **Specification**: See `spec.md`
- **Plan**: See `plan.md`
<!-- /ANCHOR:cross-refs -->

---
