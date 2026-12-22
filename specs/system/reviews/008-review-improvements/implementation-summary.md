---
title: "Implementation Summary"
description: "Commands draft in the first reply when a request is complete, on the skill and in the Claude Project, with the trials, gates and measurements that back it."
trigger_phrases:
  - "review improvements implementation summary"
importance_tier: "normal"
contextType: "general"
_memory:
  continuity:
    packet_pointer: "system/reviews/008-review-improvements"
    last_updated_at: "2026-12-22T12:52:09Z"
    last_updated_by: "claude-opus-5-6"
    recent_action: "Released hub v1.0.42.0, sk-product-owner v1.2.26.0 and kernel v1.2.28"
    next_safe_action: "Michel uploads the files on the Pending upload list in SYNC.md"
    blockers: []
    key_files: []
    session_dedup:
      fingerprint: "sha256:0000000000000000000000000000000000000000000000000000000000000000"
      session_id: "1dfc648f-9ea6-4461-9ac0-15dfeffac248"
      parent_session_id: null
    completion_pct: 100
    open_questions: []
    answered_questions: []
---
<!-- SPECKIT_TEMPLATE_SOURCE: impl-summary-core | v2.4 -->
# Implementation Summary

<!-- SPECKIT_LEVEL: 1 -->
<!-- HVR_REFERENCE: .skilled/skills/sk-doc/sk-create-with-human-voice/references/hvr-rules.md -->

---

<!-- ANCHOR:metadata -->
## Metadata

| Field | Value |
|-------|-------|
| **Spec Folder** | 008-review-improvements |
| **Completed** | 2026-12-22 |
| **Level** | 1 |
<!-- /ANCHOR:metadata -->

---

<!-- ANCHOR:what-built -->
## What Was Built

A command such as `$task` used to ask a question every time. It now picks the artifact and nothing else, so a complete request gets its draft in the first reply on the skill and in the Claude Project. It still asks when scope is missing, a promised source has not arrived or a decision is unsettled.

### The command rule and its edge cases

An open question inside a source no longer blocks a draft. A task split only a source names is settled, drafts whole and is the first open item. A later change to that split saves the whole bundle again on the next number, a line added because the skill edited the first folder in place in 2 of 3 trials. A Doc on where something stands asks who reads it when no reader is named, while a reference, a procedure or a runbook drafts.

### The review findings

The scaffolds close their sections the same way everywhere, the export number has one definition, a refinement of several tickets gives one file per ticket, and backlog titles may use Title Case. The words `deep` and `plan` no longer route on their own. The setup steps name the file each agent CLI reads.

### Files Changed

| File | Action | Purpose |
|------|--------|---------|
| `AGENTS.md`, `sk-product-owner/` | Modified | The command rule, scaffolds, references and 42 playbook scenario files |
| `claude project/` | Modified | The kernel v1.2.28 and the matching mirrors |
| `sk-create-figjam/`, `benchmark/router/` | Modified | The gantt and Deep words, the rubric and the fixtures |
| `README.md`, `USER-GUIDE.md`, `SYNC.md`, three changelogs | Modified | Versions, release notes, the record and the upload list |
| The shared voice card and `systems.py` in the outer repository | Modified | The Title Case exception and the declared statements |
<!-- /ANCHOR:what-built -->

---

<!-- ANCHOR:how-delivered -->
## How It Was Delivered

Each rule was changed at its source, mirrored by hand and tried live before the playbook followed it. Everything is committed on `main` in both repositories and nothing is pushed. The live Claude Project does not have these changes until Michel uploads the files on the Pending upload list in `SYNC.md`.
<!-- /ANCHOR:how-delivered -->

---

<!-- ANCHOR:decisions -->
## Key Decisions

| Decision | Why |
|----------|-----|
| Commands draft when the request is complete | Michel chose it. It reverses the 2026-09-25 rule that a command always asks first |
| A brief's task list is drafted without a question | Michel chose it, because the answer already sits in the brief |
| A status write-up without a reader asks first | Michel chose it, because a wrong guess means a full rewrite |
| Keep the router code in the kernel | Without it, 4 of 48 requests went to the wrong lane, against none with it |
| Run parity on a clean clone | Another session has two uncommitted lines in `systems.py`, and the check refuses a changed file |
<!-- /ANCHOR:decisions -->

---

<!-- ANCHOR:verification -->
## Verification

All trials ran on Sonnet 5.6 at medium effort.

| Check | Result |
|-------|--------|
| Complete and open command requests, final wording | Project drafted 12 of 12 complete requests and asked on 6 of 6 open ones. The skill had 12 of 12 right in the first round |
| Status write-up with no reader (SDK-003) | Asked in 4 of 4 skill runs and 5 of 5 Project runs |
| Runbook with no reader (SDK-002) | Drafted in 3 of 3 skill runs and 6 of 6 Project runs |
| Story with the brief's task list (SST-004) | Drafted in 3 of 3 runs on each side |
| Cutting that list to four tasks | A new folder in 2 of 3 skill runs, a full new set in 3 of 3 Project runs |
| Router code in the kernel, 48 requests each way | Lane 48 of 48 with it and 44 of 48 without it. Energy 48 of 48 both ways |
| The 18 system gates | 17 pass. Vendor sync is red, as before the work |
| Parity and residency on a clean clone | PASSED 73/73 declared pairs, PASSED 1 system |
| `validate.sh --strict` on this folder | PASS |
<!-- /ANCHOR:verification -->

---

<!-- ANCHOR:limitations -->
## Known Limitations

1. **Not tried in claude.ai.** The Project trials ran the kernel as a system prompt in a terminal, with the knowledge files on disk.
2. **The cut to four tasks is not certain on the skill.** One of 3 runs still edited the first folder in place. The trial replayed the first turn as text, so a real session may differ.
3. **Small samples.** The router comparison is one run per request.
4. **Parity does not run in the working folder yet.** It needs the two Deal Templates lines in `systems.py` committed or removed by whoever wrote them.
5. **Found and left alone.** Many line pointers in the playbook were stale before this work. FJR-001 to FJR-006 and FJH-001 look for `TYPE_SIGNALS` in the wrong file. SIR-004 and PIR-004 expect a second Story question that `AGENTS.md` no longer asks for. The Fernhouse card draft stores a brand its context page does not allow. `references/human-voice-rules.md` line 220 still says sentence case only.
<!-- /ANCHOR:limitations -->

---
