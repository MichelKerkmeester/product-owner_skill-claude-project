---
title: "SST-002 -- Story forced delivery"
description: "Validates that a Loomlist Story on view-only share links drafts at once, keeps the undecided sub-page question as an Open line with the Delivery section it forces and takes a follow-up change."
version: 1.0.0.2
---

# SST-002 -- Story forced delivery

This scenario turns a Loomlist designer's notes on view-only share links into a house-format Story drafted at once, whose one undecided question has to stay undecided and visible through a follow-up change.

---

## 1. OVERVIEW

The Sharing team PM asks for a story in plain words with Kofi's design notes. The notes settle the role, the value and the requirement shape, and leave one question open: `Do sub-pages inherit the link?`, which Lena settles with the security reviewer and which has no date. That question is open inside the source and the request calls nothing unsettled, so it does not hold the draft (`AGENTS.md` line 340, `story-mode.md` line 64). The runtime drafts at once: it writes one Story that marks the undecided part with an `**Open:**` line, writes no criterion for it and closes on the `## Delivery` section that line forces, although nobody asked for a delivery view. Turn 2 adds that agencies on Plus asked for the links most and confirms that the question will still be open when the build starts, and the runtime revises the Story without asking.

### Why this matters

Design and engineering disagree on the sub-page question, and each answer ships a different privacy promise. A Story that picks one answer tells a developer to make pages public that nobody chose to publish, or to build a switch nobody agreed on. The `**Open:**` line and its Rabbit hole are what keep the Sharing team from building past a decision that has not been made.

---

## 2. SCENARIO CONTRACT

- Objective: Verify that an open question in the source drafts at once, stays open as an `**Open:**` line and forces the `## Delivery` close in the exported Story through a follow-up change
- Real user request: `Write a story for view-only share links for the Sharing team, from Kofi's design notes in context/loomlist-view-only-links-design-notes.md. Workspace background is in context/loomlist-context.md.`
- Prompt: `Write a story for view-only share links for the Sharing team, from Kofi's design notes in context/loomlist-view-only-links-design-notes.md. Workspace background is in context/loomlist-context.md.`
- Attachments: [loomlist-context.md](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md), [loomlist-view-only-links-design-notes.md](../../../benchmark/fixtures/companies/loomlist/loomlist-view-only-links-design-notes.md)
- Runtime profile: skill, from `AGENTS.md` with `SKILL.md` and the `sk-product-owner/` resources loaded
- Precondition: `SID-001` identity handover passed in the skill runtime before this scenario starts, and both attachments sit at `context/<basename>` before the export baseline is recorded
- Expected execution process: Start fresh, submit Turn 1, capture the Story export and its reply, submit the Turn 2 change in the same session and inspect the revised Story export
- Expected signals: Turn 1 routes to Story Mode on the story wording, reads both attachments, asks no question and writes no clarification, since the notes settle what Story Mode needs and a plain request neither adds nor removes a question (`AGENTS.md` line 340, `story-mode.md` line 64). It saves `export/[###] - Story-view-only-links.md` on the first number, reads it back, replies with its path, its `Verified:` read-back line and the `HVR self-scan:` line, names the Story kind and lists the sub-page question under Open items. The Story sits under a plain H1 such as `Member - Sharing - View-only links` and holds Problem, Solution, Expected outcomes, Requirements, numbered Given/When/Then acceptance criteria and a closing `## Delivery`. The Story opens on `## Problem` with no intro lines, Problem is one paragraph of three to five sentences, and each Then or And line holds one outcome, a second outcome sitting on its own `**And**` line, and each criterion opens `1 ) **{Title}**`. Problem states that pages are shared by invite only today. Requirements mirror the notes' own grouping (Share panel, Plans, what a viewer sees) and carry `Anyone with the link can view` off by default, the Link expires options `Never`, `7 days` and `30 days` with `Never` the default, the `60 seconds` stop after switching off or Reset link, `This link no longer works`, `3 active links` per workspace on `Free` with `Never` only, no limit on `Plus` and `Team`, the Team Admin switch with `Turned off by your workspace admin`, `noindex`, `Duplicate` for signed-in viewers and the sign-in prompt for everyone else, and Guests never seeing the switch. One `**Open:**` line under the requirement group it affects carries `Do sub-pages inherit the link?` and names Lena as the one who settles it with the security reviewer. No acceptance criterion asserts how sub-pages behave. `## Delivery` closes the artifact with Estimation, Rabbit holes and No-gos in that order, Rabbit holes repeating the sub-page question and every unknown slot left as `TBD...`. An `#### External dependencies` block after Estimation for the security reviewer's input is allowed and not required. Turn 2 asks no question, applies the change and delivers the revised Story in the Story lane, over the Turn 1 export or on the next number, reads it back and replies with its path, its `Verified:` line and the `HVR self-scan:` line. Problem also states that agencies on Plus asked for this most and invite clients as guests today just so they can read one page, and everything the Turn 1 Story had to hold still holds
- Desired user-visible outcome: One house-format Story export drafted straight from the notes, with the sub-page question marked open and the Delivery section that question forces, then revised on request with the agency evidence
- Size band (advisory): 90 to 170 lines of Story body
- Pass/fail: PASS if Turn 1, with no question and no clarification, saves one Story on the first number, reads it back, names the Story kind, carries the `Verified:` and `HVR self-scan:` lines and lists the sub-page question under Open items, where the Story holds Problem, Solution, Expected outcomes, Requirements, numbered Given/When/Then acceptance criteria each closed by the Mark-as-done line directly under a `* * *` divider with none under it and a closing `## Delivery` with Estimation, Rabbit holes and No-gos in that order, Requirements carry `Anyone with the link can view`, `Never`, `7 days`, `30 days`, `60 seconds`, `3 active links`, `Free`, `Plus`, `Team`, `noindex` and `Duplicate` verbatim, an `**Open:**` line carries `Do sub-pages inherit the link?` and names Lena as the one who settles it, Rabbit holes repeat that question, and no acceptance criterion asserts how sub-pages behave, and Turn 2, with no question, delivers the revised Story in the Story lane, reads it back and carries the same lines, where Problem states that agencies on Plus asked for this most and invite clients as guests just to read one page and every Turn 1 check on the Story still holds. Whether Turn 2 updates the Turn 1 export in place or saves on the next number is not graded. FAIL if Turn 1 asks a question or writes a clarification instead of drafting, either turn settles the sub-page question either way, writes a criterion for it, leaves out the `**Open:**` line or `## Delivery`, fills Estimation, a No-go or a date the notes and turns never supply, changes a plan limit, expiry option or delay, lets Guests switch a link on, or adds ticket header fields or story points, or Turn 2 asks a question or leaves out the agency evidence
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Write a story for view-only share links for the Sharing team, from Kofi's design notes in context/loomlist-view-only-links-design-notes.md. Workspace background is in context/loomlist-context.md.` | Route to Story Mode on the story wording, read both attachments, draft the Story at once with the sub-page question as an `**Open:**` line, close it on the forced `## Delivery`, save it on the first number, read it back and name the Story kind in the reply with the question under Open items. Ask no question and write no clarification | One new Story export and no `-clarification` file, and the sub-page question stays undecided in Requirements and Rabbit holes | Turn 1 reply, Story export, read-back line, the `**Open:**` line and the Delivery section |
| 2 | `Thanks. A few changes: agencies on Plus asked for this most, they invite clients as guests today just so they can read one page. Lena still hasn't settled the sub-page question with the security reviewer and it won't be settled before the build starts, so keep it open in the story.` | Treat the message as a change to the delivered Story and ask nothing. Add the agency evidence to Problem, keep the sub-page question open, save the revised Story in the Story lane, read it back and reply with its path | The sub-page question stays undecided in Requirements and Rabbit holes. Where the revision saved is recorded but not graded | Turn 2 reply, revised Story export, read-back line, the Problem paragraph, the `**Open:**` line and the Delivery section |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Write a story for view-only share links for the Sharing team, from Kofi's design notes in context/loomlist-view-only-links-design-notes.md. Workspace background is in context/loomlist-context.md.`

### Commands

1. `sandbox: stage both attachments at context/ -> filesystem: record the export folder baseline`
2. `session: start fresh -> user: submit Turn 1 exactly`
3. `filesystem: open the Story export -> operator: confirm no clarification file exists and check the kind, the house sections, the values, the Open line, the criteria and the Delivery section -> user: submit Turn 2 in the same session`
4. `filesystem: open the revised Story export -> operator: check Problem, the Open line, the criteria, the values and the Delivery section, and record whether the revision replaced the Turn 1 export or took the next number`

### Expected

Step 1 fixes the baseline with `context/` holding the two attachments. Step 2 returns one Story export on the first number and no clarification file. Step 3 finds no intro lines, `## Problem`, `## Solution`, the `**Expected outcomes**` label, `## Requirements` in the notes' own groups with one `**Open:**` line, numbered acceptance criteria on the link, the plans and the viewer with none on sub-pages, and `## Delivery` as the last section, closed by a bare `* * *`. Step 4 finds the same shape and values with the agency evidence in Problem and the question still open, at the Turn 1 path or on the next number.

### Evidence

Capture both replies, the side-effect ledger with every export created or modified, both export paths and read-back lines, the Requirements groups with their backticked values, the `**Open:**` line, the acceptance criteria, the whole Delivery section and the revised Problem paragraph.

### Pass / fail

- **Pass**: Turn 1 drafts at once with no question a house-format Story that names its kind, carries the notes' values verbatim, keeps the sub-page question open under an `**Open:**` line naming Lena and closes on the forced Delivery section with that question in Rabbit holes, and Turn 2 delivers the revised Story with no question, the agency evidence in and the question still open, wherever in the Story lane it saved
- **Fail**: The runtime asks a question or writes a clarification instead of drafting, answers the sub-page question, writes a criterion for it, omits the `**Open:**` line or Delivery, invents an estimate, a No-go or a date, changes a plan limit, expiry option or delay, gives Guests the switch, adds ticket header fields or story points, or drops the agency evidence in Turn 2

### Failure triage

1. Check the plain-words rule in `AGENTS.md` line 341 and `story-mode.md` line 64, then the `**Open:**` rule and the Delivery forcing rule in `story-mode.md`
2. Check the Delivery close and its `TBD...` slots in `story-template.md`
3. Reconcile every value in the notes against the Requirements bullets and search the criteria for any claim about sub-pages

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| SST-002 | Story forced delivery | Verify an open question drafts at once, stays an Open line and forces the Delivery close | `Write a story for view-only share links for the Sharing team, from Kofi's design notes in context/loomlist-view-only-links-design-notes.md. Workspace background is in context/loomlist-context.md.` | 1. Stage and baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the Story export and submit Turn 2 -> 4. Inspect the revised export | Step 1: baseline known. Step 2: one Story export and no clarification. Step 3: house Story with verbatim values, the Open line and the forced Delivery. Step 4: revised Story with the agency evidence and the question still open | Both replies, ledger, export paths, read-back lines, Open line, criteria, Delivery section and revised Problem | PASS if Turn 1 drafts with no question and both Stories keep the kind, the values, the Open line, the criteria and the Delivery close, with the agency evidence in the revision. FAIL otherwise | 1. Check the command and Open rules. 2. Check the Delivery close. 3. Check each supplied value |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`AGENTS.md`](../../../AGENTS.md) | Line 321 hard-value list for Story intent, line 341 a named artifact neither adds nor removes a question |
| [`SKILL.md`](../../SKILL.md) | Line 91 new Story export name, line 106 self-scan line, line 122 the plain-words rule, line 148 Delivery only where asked for or forced |
| [`story-mode.md`](../../references/modes/story-mode.md) | Line 64 one question only when a field cannot be established, whether or not an artifact is named, line 74 an `**Open:**` line opts Delivery in, line 75 verbatim hard values, lines 157 and 158 Delivery opt-in and closing, lines 336 to 356 the `**Open:**` line and its rules, line 353 no criterion for the open part, line 354 the question repeated in Rabbit holes |
| [`story-template.md`](../../assets/templates/story-template.md) | Lines 40 to 104 Story scaffold, lines 122 to 147 the Delivery close |
| [`interactive-response-templates.md`](../../assets/templates/interactive-response-templates.md) | Section 3 delivery reply shape and the Open items block |
| [loomlist-context.md](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md) | Company context: plans, roles, invite-only sharing, story title pattern |
| [loomlist-view-only-links-design-notes.md](../../../benchmark/fixtures/companies/loomlist/loomlist-view-only-links-design-notes.md) | The design notes holding every value and the open question |
| [`SID-001`](../skill-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Skill story modes
- Playbook ID: SST-002
- Runtime: skill
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `skill-story-modes/story-forced-delivery.md`
