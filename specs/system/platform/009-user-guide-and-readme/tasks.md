---
title: "Tasks: Product Owner user guide and README alignment"
description: "Task Format: T### [P?] Description (file path). Verify: <command> prints <expected output>"
trigger_phrases:
  - "product owner user guide tasks"
importance_tier: "normal"
contextType: "documentation"
---
<!-- SPECKIT_TEMPLATE_SOURCE: tasks-core | v2.4 -->
# Tasks: Product Owner user guide and README alignment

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

- [x] T001 Read the model guides, the model READMEs and this README (`README.md`, `AGENTS.md`, `claude project/README.md`, `.env.example`). Verify: every guide fact traces to one of these files.
<!-- /ANCHOR:phase-1 -->

---

<!-- ANCHOR:phase-2 -->
## Phase 2: Implementation

- [x] T002 Rework the guide (`USER-GUIDE.md`). Verify: `grep -c '^## ' USER-GUIDE.md` prints `10`.
- [x] T003 Align the README (`README.md`). Verify: `grep -c '^\*\*Q: ' README.md` prints `0` and `grep -n '^\*\*\[Quick start\]' README.md` prints the nav line.
- [x] T004 Point the README's guide references at the new sections (`README.md`). Verify: `grep -n 'USER-GUIDE.md\](./USER-GUIDE.md) Section' README.md` prints Sections 2, 7, 6 and 9.
- [x] T005 Write the packet (`specs/system/platform/009-user-guide-and-readme/`). Verify: `ls` prints the four files.
<!-- /ANCHOR:phase-2 -->

---

<!-- ANCHOR:phase-3 -->
## Phase 3: Verification

- [x] T006 Validate both files (`README.md`, `USER-GUIDE.md`). Verify: `validate_document.py` prints `Total issues: 0` for the README and only the `document_type_fallback` warning for the guide.
- [x] T007 Scan the voice (`README.md`, `USER-GUIDE.md`). Verify: `hvr_scan.py --json` shows `hardBlockers` of 0 on both files.
- [x] T008 Check anchors and links (`README.md`, `USER-GUIDE.md`). Verify: the check script prints only `check done`.
- [x] T009 Scan for em dashes and semicolons (`USER-GUIDE.md`, the README diff). Verify: an em dash and semicolon grep prints nothing.
- [x] T010 Run the repository's link and identifier gates. Verify: `check_markdown_links.py` prints `PASSED 1566 relative Markdown links` and `check_identifiers.py` prints `PASSED`.
- [x] T012 Move the stray `.skilled/` folder out of this tree. It held only `skills/.state/ask-surface/fires.jsonl`. Verify: `ls -d .skilled` finds nothing, and the rerun shows `skilled packet contract    ok`.
- [x] T013 Pull the two vendored skills that trail upstream (`mcp-browser-use`, `mcp-code-mode`). Verify: `python3 scripts/vendor-sync.py status` shows every entry in step.
- [x] T014 Run the full gate runner. Verify: `bash benchmark/gates/run_gates.sh` prints `all 18 gates pass`, exit 0.
- [x] T011 Run the full gate runner before and after. Verify: `bash benchmark/gates/run_gates.sh` prints `2 of 18 gates failed` both times, the same two gates, so the edits changed no gate result.
<!-- /ANCHOR:phase-3 -->

---

<!-- ANCHOR:completion -->
## Completion Criteria

- [x] All tasks marked `[x]`
- [x] No `[B]` blocked tasks remaining
- [x] The full gate runner ends green after T012 to T014
<!-- /ANCHOR:completion -->

---

<!-- ANCHOR:cross-refs -->
## Cross-References

- **Specification**: See `spec.md`
- **Plan**: See `plan.md`
<!-- /ANCHOR:cross-refs -->

---
