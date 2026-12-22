---
title: "Feature Specification: Review improvements"
description: "Builds the improvements a full review of the skill and the Claude Project suggested. Commands draft when a request is complete, and the scaffolds, rules and kernel follow."
trigger_phrases:
  - "review improvements"
importance_tier: "normal"
contextType: "general"
---
<!-- SPECKIT_TEMPLATE_SOURCE: spec-core | v2.4 -->
# Feature Specification: Review improvements

<!-- SPECKIT_LEVEL: 1 -->
---

<!-- ANCHOR:metadata -->
## 1. METADATA

| Field | Value |
|-------|-------|
| **Level** | 1 |
| **Priority** | P1 |
| **Status** | Complete |
| **Created** | 2026-12-22 |
| **Branch** | `main` |
<!-- /ANCHOR:metadata -->

---

<!-- ANCHOR:problem -->
## 2. PROBLEM & PURPOSE

### Problem Statement
A review of the whole system on 2026-12-22 read the skill, the hub, the FigJam packet and the Claude Project, and ran three trial requests. It found that an explicit command always asks a question first, even when the request already holds everything a draft needs. It also found scaffolds that miss a section close, two checklists that contradict a newer rule, an export number with no definition, a title rule the shared voice card bans and a kernel that points at a template it does not hold.

### Purpose
A complete request gets its draft in the first reply, and each confirmed finding is fixed at its source and in its Project mirror.
<!-- /ANCHOR:problem -->

<!-- ANCHOR:measured-behavior -->
### Measured Behavior
```text
trial a, $task with a complete request: a seven-question clarification, no draft
trial b, the same request without a command: a drafted task, every floor met
run_gates.sh before any edit: 17 of 18 pass, vendor sync red on 4 entries behind upstream
```
<!-- /ANCHOR:measured-behavior -->

---

<!-- ANCHOR:scope -->
## 3. SCOPE

### In Scope
- A command picks the artifact and neither adds nor removes a question, on Michel's choice "Draft when complete"
- An enough-direction path for a clear plain-language task, briefing and bug in the state machine
- Story, Epic and Task scaffold repairs, the paragraph cap, the export number rule, owners on open questions and one refinement file per ticket
- One Title Case exception for backlog ticket titles in the shared voice card, in all seven copies, on Michel's choice
- Two router vocabulary fixes, each with a fixture
- A task split only a source names is settled, on Michel's choice "Draft the brief's list", and a later change to that split saves the bundle again
- A Doc on where something stands asks who reads it when no reader is named, on Michel's choice "Ask first"
- The FigJam rubric wording, the stale file entry, the Figma check steps and the agent CLI setup lines
- The Claude Project: the mirrors, the voice blocker list in the kernel, a router code measurement, one pending upload list and two kernel wording repairs

### Out of Scope
- Re-pinning the vendored packets that are behind upstream
- Uploading the Claude Project, which Michel does by hand
- The review findings marked refuted, and F2 and F6, which were not in the chosen list
- `context/.gitkeep` and `context/README.md`, which were deleted before this work

### Files to Change

| File Path | Change Type | Description |
|-----------|-------------|-------------|
| `AGENTS.md`, `SKILL.md`, `README.md`, `USER-GUIDE.md`, `SYNC.md`, `mode-registry.json` | Modify | The command rule, setup lines, versions and the record |
| `sk-product-owner/` | Modify | Mode references, scaffolds, the card copy, the router contract and the playbook |
| `sk-create-figjam/` | Modify | Rubric wording and the gantt signal words |
| `claude project/` | Modify | The kernel and the hand-written mirrors |
| `benchmark/router/` | Modify | The route oracle and two fixtures |
| `../z — Knowledge/`, `../Barter - Copywriter/`, `../Barter - Deal Templates/` | Modify | The shared voice card and its copies |
| `../z — Claude Project Sync Loop/systems.py` | Modify | Declared kernel statements |
<!-- /ANCHOR:scope -->

---

<!-- ANCHOR:requirements -->
## 4. REQUIREMENTS

### P0 - Blockers (MUST complete)

| ID | Requirement | Acceptance Criteria |
|----|-------------|---------------------|
| REQ-001 | A command drafts at once when the request and its sources settle what the mode needs | A trial of a complete `$task` request drafts in the first reply on both packagings |
| REQ-002 | A command still asks when scope is missing, a promised source has not arrived or a decision is unsettled | A trial of a `$task` request with a bare feature name asks one question and drafts nothing |
| REQ-003 | No gate regresses | `run_gates.sh` reports the same single red gate as the baseline |

### P1 - Required (complete OR user-approved deferral)

| ID | Requirement | Acceptance Criteria |
|----|-------------|---------------------|
| REQ-004 | No live file still says a command always asks first | A search for the old wording finds only dated records |
| REQ-005 | Every scaffold follows the section close and lone section rules | A read of the changed lines and the format gate |
| REQ-006 | The seven voice card copies stay identical | One hash across all seven |
| REQ-007 | The two router words route as intended | A new fixture for each fails on the old code and passes on the new |
| REQ-008 | The router code measurement is reported with its numbers | The implementation summary holds the results |
| REQ-009 | One list names every Project file that waits for upload | `SYNC.md` holds it |
<!-- /ANCHOR:requirements -->

---

<!-- ANCHOR:success-criteria -->
## 5. SUCCESS CRITERIA

- **SC-001**: A complete command request gets its draft in the first reply
- **SC-002**: Every changed skill rule reads the same in its Project mirror
<!-- /ANCHOR:success-criteria -->

---

<!-- ANCHOR:risks -->
## 6. RISKS & DEPENDENCIES

| Type | Item | Impact | Where | Mitigation |
|------|------|--------|--------|------------|
| Risk | A model drafts on a request that leaves scope open | Medium | Every mode's intake rule | The rule names the three cases that hold a draft, and a trial covers one |
| Risk | Another session is editing the outer repository | Medium | The shared card and `systems.py` | Change only the named lines and compare before writing |
| Dependency | Michel uploads the Project files | Medium | The live Claude Project | One pending upload list |
<!-- /ANCHOR:risks -->

---

<!-- ANCHOR:questions -->
## 7. OPEN QUESTIONS

None block this packet. The date of the last Claude Project upload is unknown, so the pending upload list in `SYNC.md` starts at the oldest unconfirmed release, 2026-11-05. Michel can shorten it by naming a later upload.
<!-- /ANCHOR:questions -->

---
