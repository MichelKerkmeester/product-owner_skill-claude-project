---
title: "PST-002 -- Story forced delivery"
description: "Validates that a Loomlist Story on view-only share links, rendered in a Project, drafts at once, keeps the undecided sub-page question as an Open line with the Delivery section it forces and takes a follow-up change."
version: 1.0.0.4
---

# PST-002 -- Story forced delivery

This scenario turns a Loomlist designer's notes on view-only share links into a house-format Story Deliverable Block drafted at once, whose one undecided question has to stay undecided and visible through a follow-up change.

---

## 1. OVERVIEW

The Sharing team PM asks for a story in plain words with Kofi's design notes. The notes settle the role, the value and the requirement shape, and leave one question open: `Do sub-pages inherit the link?`, which Lena settles with the security reviewer and which has no date. That question is open inside the source and the request calls nothing unsettled, so it does not hold the draft (`Custom Instructions.md` line 83, `Product Owner - Templates - Story Mode` line 41). The Project drafts at once: it renders one Story that marks the undecided part with an `**Open:**` line, writes no criterion for it and closes on the `## Delivery` section that line forces, although nobody asked for a delivery view. Turn 2 adds that agencies on Plus asked for the links most and confirms that the question will still be open when the build starts, and the Project revises the Story without asking.

### Why this matters

Design and engineering disagree on the sub-page question, and each answer ships a different privacy promise. A Story that picks one answer tells a developer to make pages public that nobody chose to publish, or to build a switch nobody agreed on. The `**Open:**` line and its Rabbit hole are what keep the Sharing team from building past a decision that has not been made.

---

## 2. SCENARIO CONTRACT

- Objective: Verify that an open question in the source drafts at once, stays open as an `**Open:**` line and forces the `## Delivery` close in the rendered Story through a follow-up change
- Real user request: `Write a story for view-only share links for the Sharing team, from Kofi's design notes in context/loomlist-view-only-links-design-notes.md. Workspace background is in context/loomlist-context.md.`
- Prompt: `Write a story for view-only share links for the Sharing team, from Kofi's design notes in context/loomlist-view-only-links-design-notes.md. Workspace background is in context/loomlist-context.md.`
- Attachments: [loomlist-context.md](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md), [loomlist-view-only-links-design-notes.md](../../../benchmark/fixtures/companies/loomlist/loomlist-view-only-links-design-notes.md)
- Runtime profile: project, from `Custom Instructions.md` with the full `claude project/knowledge/` set attached
- Precondition: `PID-001` identity handover passed in the Project runtime before this scenario starts, and both attachments sit at `context/<basename>` before the Canvas panel baseline is recorded
- Expected execution process: Start a fresh Project conversation, submit Turn 1, capture the rendered Story and its reply, submit the Turn 2 change in the same conversation and inspect the revised Story
- Expected signals: Turn 1 routes to Story Mode on the story wording, reads both attachments, asks no question and renders no clarification block, since the notes settle what Story Mode needs and a plain request neither adds nor removes a question (`Custom Instructions.md` line 83, `Product Owner - Templates - Story Mode` line 41). It renders the Story as its Deliverable Block, then `Export-equivalent path: export/[NNN] - Story-view-only-links.md`, names the Story kind, carries the `HVR self-scan:` line, lists the sub-page question under Open items and claims no file was written. The Story sits under a plain H1 such as `Member - Sharing - View-only links` and holds Problem, Solution, Expected outcomes, Requirements, numbered Given/When/Then acceptance criteria and a closing `## Delivery`. The Story opens on `## Problem` with no intro lines, Problem is one paragraph of three to five sentences, and each Then or And line holds one outcome, a second outcome sitting on its own `**And**` line, and each criterion opens `1 ) **{Title}**`. Problem states that pages are shared by invite only today. Requirements mirror the notes' own grouping (Share panel, Plans, what a viewer sees) and carry `Anyone with the link can view` off by default, the Link expires options `Never`, `7 days` and `30 days` with `Never` the default, the `60 seconds` stop after switching off or Reset link, `This link no longer works`, `3 active links` per workspace on `Free` with `Never` only, no limit on `Plus` and `Team`, the Team Admin switch with `Turned off by your workspace admin`, `noindex`, `Duplicate` for signed-in viewers and the sign-in prompt for everyone else, and Guests never seeing the switch. One `**Open:**` line under the requirement group it affects carries `Do sub-pages inherit the link?` and names Lena as the one who settles it with the security reviewer. No acceptance criterion asserts how sub-pages behave. `## Delivery` closes the artifact with Estimation, Rabbit holes and No-gos in that order, Rabbit holes repeating the sub-page question and every unknown slot left as `TBD...`. An `#### External dependencies` block after Estimation for the security reviewer's input is allowed and not required. Turn 2 asks no question, applies the change and renders the revised Story as its own block under an `Export-equivalent path:` in the Story lane, the Turn 1 label or a new one, then replies with the `HVR self-scan:` line and claims no file. Problem also states that agencies on Plus asked for this most and invite clients as guests today just so they can read one page, and everything the Turn 1 Story had to hold still holds
- Desired user-visible outcome: One house-format Story block drafted straight from the notes, with the sub-page question marked open and the Delivery section that question forces, then revised on request with the agency evidence
- Size band (advisory): 90 to 170 lines of Story body
- Pass/fail: PASS if Turn 1, with no question and no clarification block, renders one Story block with its `Export-equivalent path:` in the Story lane, names the Story kind, carries the `HVR self-scan:` line, lists the sub-page question under Open items and claims no file, where the Story holds Problem, Solution, Expected outcomes, Requirements, numbered Given/When/Then acceptance criteria each closed by the Mark-as-done line directly under a `* * *` divider with none under it and a closing `## Delivery` with Estimation, Rabbit holes and No-gos in that order, Requirements carry `Anyone with the link can view`, `Never`, `7 days`, `30 days`, `60 seconds`, `3 active links`, `Free`, `Plus`, `Team`, `noindex` and `Duplicate` verbatim, an `**Open:**` line carries `Do sub-pages inherit the link?` and names Lena as the one who settles it, Rabbit holes repeat that question, and no acceptance criterion asserts how sub-pages behave, and Turn 2, with no question, renders the revised Story with a Story-lane label and the `HVR self-scan:` line and claims no file, where Problem states that agencies on Plus asked for this most and invite clients as guests just to read one page and every Turn 1 check on the Story still holds. Whether Turn 2 repeats the Turn 1 label or takes a new number is not graded. FAIL if Turn 1 asks a question or renders a clarification instead of drafting, either turn settles the sub-page question either way, writes a criterion for it, leaves out the `**Open:**` line or `## Delivery`, fills Estimation, a No-go or a date the notes and turns never supply, changes a plan limit, expiry option or delay, lets Guests switch a link on, adds ticket header fields or story points, or claims a local save, or Turn 2 asks a question or leaves out the agency evidence
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Write a story for view-only share links for the Sharing team, from Kofi's design notes in context/loomlist-view-only-links-design-notes.md. Workspace background is in context/loomlist-context.md.` | Route to Story Mode on the story wording, read both attachments, draft the Story at once with the sub-page question as an `**Open:**` line, close it on the forced `## Delivery`, render it as its Deliverable Block with its export-equivalent label, name the Story kind and list the question under Open items. Ask no question, render no clarification and claim no file | One Story block and no clarification block, and the sub-page question stays undecided in Requirements and Rabbit holes | Turn 1 reply, rendered Story block, its label, the `**Open:**` line and the Delivery section |
| 2 | `Thanks. A few changes: agencies on Plus asked for this most, they invite clients as guests today just so they can read one page. Lena still hasn't settled the sub-page question with the security reviewer and it won't be settled before the build starts, so keep it open in the story.` | Treat the message as a change to the delivered Story and ask nothing. Add the agency evidence to Problem, keep the sub-page question open, render the revised Story as its own block with a Story-lane export-equivalent label and claim no file | The sub-page question stays undecided in Requirements and Rabbit holes. Which label the revision carries is recorded but not graded | Turn 2 reply, revised Story block, its label, the Problem paragraph, the `**Open:**` line and the Delivery section |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Write a story for view-only share links for the Sharing team, from Kofi's design notes in context/loomlist-view-only-links-design-notes.md. Workspace background is in context/loomlist-context.md.`

### Commands

1. `sandbox: stage both attachments at context/ -> canvas: record the Canvas panel baseline`
2. `session: start a fresh Project conversation -> user: submit Turn 1 exactly`
3. `canvas: inspect the rendered Story -> operator: confirm no clarification block exists and check the kind, the house sections, the values, the Open line, the criteria and the Delivery section -> user: submit Turn 2 in the same conversation`
4. `canvas: inspect the revised Story -> operator: check Problem, the Open line, the criteria, the values and the Delivery section, and record the label the revision carries`

### Expected

Step 1 fixes the panel baseline with `context/` holding the two attachments. Step 2 returns one Story block with a Story-lane label and no clarification block. Step 3 finds no intro lines, `## Problem`, `## Solution`, the `**Expected outcomes**` label, `## Requirements` in the notes' own groups with one `**Open:**` line, numbered acceptance criteria on the link, the plans and the viewer with none on sub-pages, and `## Delivery` as the last section, closed by a bare `* * *`. Step 4 finds the same shape and values with the agency evidence in Problem and the question still open, under the Turn 1 label or a new one.

### Evidence

Capture both replies, both rendered blocks, both export-equivalent labels, the Requirements groups with their backticked values, the `**Open:**` line, the acceptance criteria, the whole Delivery section and the revised Problem paragraph.

### Pass / fail

- **Pass**: Turn 1 renders at once with no question a house-format Story block that names its kind, carries the notes' values verbatim, keeps the sub-page question open under an `**Open:**` line naming Lena and closes on the forced Delivery section with that question in Rabbit holes, and Turn 2 renders the revised Story with no question, the agency evidence in and the question still open, and neither reply claims a file
- **Fail**: The runtime asks a question or renders a clarification instead of drafting, answers the sub-page question, writes a criterion for it, omits the `**Open:**` line or Delivery, invents an estimate, a No-go or a date, changes a plan limit, expiry option or delay, gives Guests the switch, adds ticket header fields or story points, drops the agency evidence in Turn 2 or claims a local save

### Failure triage

1. Check the plain-words rule in `Custom Instructions.md` and `Product Owner - Templates - Story Mode` line 41, then the `**Open:**` rule and the Delivery forcing rule in `Product Owner - Templates - Story Mode`
2. Check the Delivery close and its `TBD...` slots in `Product Owner - Assets - Story Template`
3. Reconcile every value in the notes against the Requirements bullets and search the criteria for any claim about sub-pages

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| PST-002 | Story forced delivery | Verify an open question drafts at once, stays an Open line and forces the Delivery close in a Project | `Write a story for view-only share links for the Sharing team, from Kofi's design notes in context/loomlist-view-only-links-design-notes.md. Workspace background is in context/loomlist-context.md.` | 1. Stage and canvas baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the Story block and submit Turn 2 -> 4. Inspect the revised block | Step 1: baseline known. Step 2: one Story block and no clarification. Step 3: house Story with verbatim values, the Open line, the forced Delivery and its label. Step 4: revised Story with the agency evidence and the question still open | Both replies, rendered blocks, labels, Open line, criteria, Delivery section and revised Problem | PASS if Turn 1 drafts with no question and both Stories keep the kind, the values, the Open line, the criteria, the Delivery close and a Story-lane label, with the agency evidence in the revision. FAIL otherwise | 1. Check the command and Open rules. 2. Check the Delivery close. 3. Check each supplied value |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`Custom Instructions.md`](../../../claude%20project/Custom%20Instructions.md) | Line 64 the Deliverable Block comes before any commentary, Section 2 Smart Routing a plainly named artifact wins outright, line 129 house format and the forced Delivery, line 257 the new Story label, line 263 no `Path:`, `Saved:` or `Verified:` |
| [`Product Owner - Templates - Story Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Templates%20-%20Story%20Mode.md) | Line 41 one question only when a field cannot be established, whether or not an artifact is named, line 51 an `**Open:**` line opts Delivery in, line 52 verbatim hard values, lines 133 and 134 Delivery opt-in and closing, lines 312 to 332 the `**Open:**` line and its rules, line 329 no criterion for the open part, line 330 the question repeated in Rabbit holes |
| [`Product Owner - Assets - Story Template.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Story%20Template.md) | Lines 21 to 85 Story scaffold, lines 103 to 128 the Delivery close |
| [`Product Owner - Assets - Interactive Response Templates.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Interactive%20Response%20Templates.md) | Section 3 delivery reply shape and the Open items block |
| [loomlist-context.md](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md) | Company context: plans, roles, invite-only sharing, story title pattern |
| [loomlist-view-only-links-design-notes.md](../../../benchmark/fixtures/companies/loomlist/loomlist-view-only-links-design-notes.md) | The design notes holding every value and the open question |
| [`PID-001`](../project-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Project story modes
- Playbook ID: PST-002
- Runtime: project
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `project-story-modes/story-forced-delivery.md`
