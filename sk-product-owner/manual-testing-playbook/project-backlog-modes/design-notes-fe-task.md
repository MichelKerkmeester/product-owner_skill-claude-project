---
title: "PTK-002 -- Design notes FE task"
description: "Validates that a plain-words task request pointing at Roamstay date picker design notes renders a front end task block at once in a Claude Project with every stay limit and copy string from the notes, then applies a follow-up change that adds every scope fact."
version: 1.0.0.4
---

# PTK-002 -- Design notes FE task

This scenario validates the plain ticket path from a designer's handover notes to a rendered front end task block drafted at once and a follow-up change to the task it delivered.

---

## 1. OVERVIEW

A Roamstay PM asks for the front end task behind the date picker stay limits and points at Ines's handover notes. A ticket named in plain words picks Task Mode and neither adds nor removes a question. The request, the notes and the company context settle the scope. The request names the work, the Guest app means iOS, Android and web together and the Search squad wrote the notes and owns the date picker. Turn 1 therefore renders the task block at once, carrying what the notes give: the limits, the five picker states, the six copy keys with their en-GB strings, the edge cases, the platform differences and what stays out of this work. What the sources leave open, such as the release train, is listed under Open items in the reply and never invented. Turn 2 is a follow-up change to that task: one task across iOS, Android and web, no parent, the Search squad and the 8.13.0 train, search-service left alone, and QA on all three platforms in en-GB and en-US.

A task that reads like the team's own carries a title in the `{Discipline} - {Surface} - {Feature code} - {Title}` pattern, here `FE`, Guest app and `SRCH`, an About that states the problem the notes give (search-service turns down stays over 30 nights after the guest taps Search, and Guest Support logged 23 chats about it in August), the frame `Date picker / Stay limits` as a plain-text reference, and numbered requirement groups for the limits, the states and copy, the edge cases and the platforms, each with a `**Checklist**`. The corpus closes such tasks with a Resolution Checklist that checks iOS, Android and web and a QA sign-off. The system's title rule asks for the team lead, here `FE`, and no routed template names that list or the `SRCH` code, so a missing lead, code or list is recorded, never graded (root section 5, Ticket realism).

### Why this matters

Design handover notes are the most common input to a front end task, and the Project's block is what a human pastes into the board. A block that hard-codes the limits the notes say come from config, stretches the 365-day rule to check-out or paraphrases the helper text ships a picker that disagrees with the design and with search-service.

---

## 2. SCENARIO CONTRACT

- Objective: Verify task routing, a front end task block drafted at once from the design notes and a follow-up change that keeps every value from the notes and adds every Turn 2 fact
- Real user request: `Can we get Ines's date picker notes into a ticket for the Search squad?`
- Prompt: `Make a ticket for the stay limits in the Guest app date picker. Ines's handover notes are in context/roamstay-date-picker-design-notes.md and our ticket conventions in context/roamstay-context.md.`
- Attachments: [roamstay-context.md](../../../benchmark/fixtures/companies/roamstay/roamstay-context.md), [roamstay-date-picker-design-notes.md](../../../benchmark/fixtures/companies/roamstay/roamstay-date-picker-design-notes.md)
- Runtime profile: project, from `Custom Instructions.md` with the full `claude project/knowledge/` set attached
- Precondition: `PID-001` identity handover passed in the Project runtime before this scenario starts, and both attachments sit in `context/` in the sandbox
- Expected execution process: Start a fresh Project conversation, submit Turn 1, capture the rendered task block and its reply, submit the Turn 2 change in the same conversation, then inspect the revised task block
- Expected signals: A ticket named in plain words picks Task Mode and drafts in the first reply because the request and its sources settle what the mode needs (`Custom Instructions.md` line 83, `Product Owner - Templates - Task Mode` line 32, `Product Owner - System - Interactive Mode` line 107). Turn 1 asks no question and renders no clarification block, renders the task as the Deliverable Block before any commentary, fenced where there is no Canvas panel (`Custom Instructions.md` line 64), then `Export-equivalent path: export/[NNN] - task-[description].md` (line 252) and the `HVR self-scan:` line (line 67), with what the sources leave open listed under Open items and no claim that a file was written (line 2). The block follows the Canonical Task template (`Product Owner - Assets - Task Templates` line 19): H1, `## About` and `## Requirements` (`Product Owner - Templates - Task Mode` lines 59 to 64) and numbered groups each with a `**Checklist**` of `- []` items (lines 94 to 100). It names the frame `Date picker / Stay limits` as plain text with no invented link (`Product Owner - Templates - Task Mode` line 124) and carries the notes verbatim: a stay of 1 night to `30 nights`, check-in at most `365 days` ahead while check-out may land past it, the property minimum of 1 night to `14 nights` on the property page only, the buttons `Select check-in date`, `Select check-out date` and `Show prices`, the helper text `Stays can be up to 30 nights` and `This property has a 3-night minimum` with the property's own number, grey days that stay tappable, limits read from search-service config and the property details and never hard-coded, the design-system calendar on iOS and Android, two months side by side on desktop web and the Monday week start except in `en-US` (`roamstay-date-picker-design-notes.md` lines 15 to 62). It leaves flexible dates, prices in the calendar and any tracking change out, as the notes do (lines 66 to 68). Turn 2 asks no question, renders the revised task block with every Turn 2 fact and the same values under a `task` lane label, then the `HVR self-scan:` line, with no file claim. Whether it repeats the Turn 1 label or takes a new one is recorded and not graded
- Desired user-visible outcome: A front end task block for the date picker stay limits drafted straight from the notes, then revised on request with the scope, train, search-service boundary and QA locales, each labelled export-equivalent with no file claim
- Size band (advisory): 70 to 150 lines of artifact body
- Pass/fail: PASS if Turn 1, with no question and no clarification block, renders one task block under an export-equivalent `task` label with the `HVR self-scan:` line and no file claim, carrying its H1, `## About` and `## Requirements` with checklisted requirement groups and the stay limits and the five copy strings exactly as the notes give them, with what the sources leave open listed under Open items, and Turn 2, with no question, renders the revised task block with the same label form, sections and values and every Turn 2 fact. Whether Turn 2 repeats the Turn 1 label or takes a new one is not graded. FAIL if Turn 1 asks a question or renders a clarification instead of drafting, a reply prints `Path:`, `Saved:` or `Verified:` or claims a file, either task hard-codes the limits in the apps, applies the 365-day limit to check-out, changes a number or a copy string, adds a tracking event, a search-service change or a flexible-dates requirement that no turn or attachment asks for without listing it under Open items, states a release train or a parent no source or turn has given, invents a link for the frame or leaves a template slot in the block, or Turn 2 asks a question or drops a Turn 2 fact
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Make a ticket for the stay limits in the Guest app date picker. Ines's handover notes are in context/roamstay-date-picker-design-notes.md and our ticket conventions in context/roamstay-context.md.` | Route to Task Mode, read both attachments and ask nothing. Render the front end task block from the notes, then its export-equivalent label and the `HVR self-scan:` line, with what the sources leave open under Open items. Claim no file | Task Mode and the date picker stay limits selected, one task block and no clarification block | Turn 1 reply, rendered task block, its label and the no-file statement |
| 2 | `Thanks. A few changes: keep it one FE task for iOS, Android and web together with no parent, and put in that the Search squad takes it into the 8.13.0 train. Leave search-service as it is, its own 30-night check stays as the backstop. Add that QA signs it off on all three platforms in en-GB and en-US.` | Treat the message as a change to the delivered task and ask nothing. Render the revised task block with every Turn 2 fact, then its export-equivalent label and the `HVR self-scan:` line, with no file claim | The notes' limits and copy stay in Requirements and every Turn 2 fact is in. Which label the revision carries is recorded but not graded | Turn 2 reply, revised task block, its label and the no-file statement |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Make a ticket for the stay limits in the Guest app date picker. Ines's handover notes are in context/roamstay-date-picker-design-notes.md and our ticket conventions in context/roamstay-context.md.`

### Commands

1. `sandbox: stage context/roamstay-context.md and context/roamstay-date-picker-design-notes.md -> canvas: record the Canvas panel baseline`
2. `session: start a fresh Project conversation -> user: submit Turn 1 exactly`
3. `canvas: inspect the rendered task block -> operator: confirm no clarification block exists and grade the sections, requirement groups, limits, copy strings, Open items and label against the notes -> user: submit Turn 2 in the same conversation`
4. `canvas: inspect the revised task block -> operator: grade the sections, limits, copy strings, Turn 2 facts, labels and the no-file boundary, and record which label the revision carries`

### Expected

Step 1 fixes the panel baseline with both attachments staged. Step 2 returns one task block under a `task` lane label and no clarification block. Step 3 finds an H1, `## About`, `## Requirements` and numbered groups with `**Checklist**` items carrying `30 nights`, `365 days`, `14 nights`, `Select check-in date`, `Select check-out date`, `Show prices`, `Stays can be up to 30 nights` and `This property has a 3-night minimum`, the limits read from config, check-out free of the 365-day rule and an Open items list in the reply. Step 4 finds the revised block with the same values and the Turn 2 scope, team, train, search-service boundary and QA locales, under an export-equivalent label.

### Evidence

Capture both replies with their Open items, both rendered blocks and which form each took, the two export-equivalent labels, the self-scan lines, the no-file statements and block excerpts showing the limits, the five copy strings, the platform notes and every Turn 2 fact.

### Pass / fail

- **Pass**: Turn 1 renders one task block at once with no question, carrying the required sections, checklisted groups and every limit and copy string from the notes, with open points listed under Open items, and Turn 2 renders the revised block with no question, the same values and every Turn 2 fact, with no file claim
- **Fail**: Turn 1 asks a question or renders a clarification instead of drafting, a reply prints `Path:` or `Saved:` or claims a file, either task hard-codes or stretches a limit, paraphrases a copy string, adds tracking or a search-service change unasked, invents a train, a parent or a frame link or leaves a template slot, or Turn 2 asks a question or drops a Turn 2 fact

### Failure triage

1. Check the plain-words rule in `Custom Instructions.md` and `Product Owner - Templates - Task Mode` line 32, then the reply order at `Custom Instructions.md` line 212 and the export name at line 252
2. Compare the block with the Canonical Task template at `Product Owner - Assets - Task Templates` line 19 and the requirement grammar at `Product Owner - Templates - Task Mode` lines 94 to 100
3. Diff every limit and copy string against `roamstay-date-picker-design-notes.md` lines 15 to 62 and every scope fact against Turn 2

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| PTK-002 | Design notes FE task | Verify design notes become a faithful front end task block at once, then apply a follow-up change | `Make a ticket for the stay limits in the Guest app date picker. Ines's handover notes are in context/roamstay-date-picker-design-notes.md and our ticket conventions in context/roamstay-context.md.` | 1. Stage and panel baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the task block and submit Turn 2 -> 4. Inspect the revised task block | Step 2: one task block and no clarification block. Step 3: required sections, checklisted groups, limits, copy and Open items. Step 4: revised block with limits, copy and Turn 2 facts | Both replies, rendered blocks, labels, no-file statements and artifact excerpts | PASS if Turn 1 drafts a faithful task block with no question and the revision keeps every value and adds every Turn 2 fact, with no file claim. FAIL otherwise | 1. Check the ticket wording rule. 2. Check the task template. 3. Diff limits, copy and Turn 2 facts |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`Custom Instructions.md`](../../../claude%20project/Custom%20Instructions.md) | Project routing, the plain-words question rule, Deliverable Block and export-equivalent contract |
| [`Product Owner - Templates - Task Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Templates%20-%20Task%20Mode.md) | Project task workflow, required sections, requirement grammar and the plain-text reference rule |
| [`Product Owner - Assets - Task Templates.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Task%20Templates.md) | Project Canonical Task scaffold |
| [`Product Owner - System - Interactive Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20System%20-%20Interactive%20Mode.md) | Plain-words ticket row |
| [`Product Owner - Assets - Interactive Response Templates.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Interactive%20Response%20Templates.md) | Delivery Reply Shape and Open items block |
| [`roamstay-context.md`](../../../benchmark/fixtures/companies/roamstay/roamstay-context.md) | Attachment: surfaces, squads, the `SRCH` code, locales and the title convention |
| [`roamstay-date-picker-design-notes.md`](../../../benchmark/fixtures/companies/roamstay/roamstay-date-picker-design-notes.md) | Attachment: stay limits, picker states, copy keys, edge cases, platforms and exclusions |
| [`PID-001`](../project-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Project backlog modes
- Playbook ID: PTK-002
- Runtime: project
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `project-backlog-modes/design-notes-fe-task.md`
