---
title: "Tasks: Review improvements"
description: "Ordered tasks for the review improvements, each with the check that proves it."
trigger_phrases:
  - "review improvements tasks"
importance_tier: "normal"
contextType: "general"
---
<!-- SPECKIT_TEMPLATE_SOURCE: tasks-core | v2.4 -->
# Tasks: Review improvements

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
<!-- /ANCHOR:notation -->

---

<!-- ANCHOR:phase-1 -->
## Phase 1: Setup

- [x] T001 Record Michel's five answers and the review findings (`spec.md`). Verify: the scope names each choice.
- [x] T002 Run every gate before the first edit. Verify: `run_gates.sh` prints `1 of 18 gates failed`, on vendor sync.
<!-- /ANCHOR:phase-1 -->

---

<!-- ANCHOR:phase-2 -->
## Phase 2: Implementation

- [ ] T003 Let a command draft when the request is complete, in the skill, the mirrors, the kernel and the user docs. Verify: a search for the old wording finds only dated records.
- [ ] T004 Set each playbook scenario's first turn by the new rule (`sk-product-owner/manual-testing-playbook/`). Verify: no scenario expects a question on a complete command.
- [ ] T005 Add the enough-direction path for a clear task, briefing and bug (`interactive-mode.md`). Verify: the three states reach processing.
- [ ] T006 Repair the Story checklist, the Story and Epic scaffolds and the lone task section (`sk-product-owner/`). Verify: the format gate passes.
- [ ] T007 Add the Title Case exception to the shared card and its six copies. Verify: one hash across seven files.
- [ ] T008 Align the paragraph cap, the export number, the open question owner and the per-ticket refinement rule. Verify: a read of the changed lines.
- [ ] T009 Fix the two router words with a fixture each (`router-contract.md`, `route_contract.py`, `sk-create-figjam/ROUTER.md`). Verify: `run_fixtures.sh` passes.
- [ ] T010 Fix the FigJam rubric, the stale file entry, the Figma check and the agent CLI lines. Verify: the link and hub gates pass.
- [ ] T011 Put the voice blocker list in the kernel and repair its two pointers (`Custom Instructions.md`). Verify: a read of the changed lines.
- [ ] T012 Write one pending upload list (`SYNC.md`). Verify: every changed Project file is on it.
- [ ] T013 Resync the declared statements and release the new versions. Verify: `check_changelog_shape.py` prints PASS.
<!-- /ANCHOR:phase-2 -->

---

<!-- ANCHOR:phase-3 -->
## Phase 3: Verification

- [ ] T014 Try the command rule on both packagings. Verify: a complete request drafts and an open one asks.
- [ ] T015 Compare the kernel with and without its router code. Verify: the numbers are in the implementation summary.
- [ ] T016 Run the system gates from the final state. Verify: only vendor sync is red.
- [ ] T017 Run parity and residency after a commit. Verify: both print PASSED.
- [ ] T018 Validate this packet (`validate.sh --strict`). Verify: `RESULT: PASSED`.
<!-- /ANCHOR:phase-3 -->

---

<!-- ANCHOR:completion -->
## Completion Criteria

- [ ] All tasks marked `[x]`
- [ ] No `[B]` blocked tasks remaining
- [ ] Manual verification passed
<!-- /ANCHOR:completion -->

---

<!-- ANCHOR:cross-refs -->
## Cross-References

- **Specification**: See `spec.md`
- **Plan**: See `plan.md`
<!-- /ANCHOR:cross-refs -->

---
