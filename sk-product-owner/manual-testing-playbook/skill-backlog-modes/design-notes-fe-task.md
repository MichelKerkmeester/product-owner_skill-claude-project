---
title: "STK-002 -- Design notes FE task"
description: "Validates that a plain-words task request pointing at Roamstay date picker design notes saves a front end task at once with every stay limit and copy string from the notes, then applies a follow-up change that adds every scope fact."
version: 1.0.0.1
---

# STK-002 -- Design notes FE task

This scenario validates the plain ticket path from a designer's handover notes to a saved front end task drafted at once and a follow-up change to the task it delivered.

---

## 1. OVERVIEW

A Roamstay PM asks for the front end task behind the date picker stay limits and points at Ines's handover notes. A ticket named in plain words picks Task Mode and neither adds nor removes a question. The request, the notes and the company context settle the scope. The request names the work, the Guest app means iOS, Android and web together and the Search squad wrote the notes and owns the date picker. Turn 1 therefore saves the task at once, carrying what the notes give: the limits, the five picker states, the six copy keys with their en-GB strings, the edge cases, the platform differences and what stays out of this work. What the sources leave open, such as the release train, is listed under Open items in the reply and never invented. Turn 2 is a follow-up change to that task: one task across iOS, Android and web, no parent, the Search squad and the 8.13.0 train, search-service left alone, and QA on all three platforms in en-GB and en-US.

A task that reads like the team's own carries a title in the `{Discipline} - {Surface} - {Feature code} - {Title}` pattern, here `FE`, Guest app and `SRCH`, an About that states the problem the notes give (search-service turns down stays over 30 nights after the guest taps Search, and Guest Support logged 23 chats about it in August), the frame `Date picker / Stay limits` as a plain-text reference, and numbered requirement groups for the limits, the states and copy, the edge cases and the platforms, each with a `**Checklist**`. The corpus closes such tasks with a Resolution Checklist that checks iOS, Android and web and a QA sign-off. The system's title rule asks for the team lead, here `FE`, and no routed template names that list or the `SRCH` code, so a missing lead, code or list is recorded, never graded (root section 5, Ticket realism).

### Why this matters

Design handover notes are the most common input to a front end task. A task that hard-codes the limits the notes say come from config, stretches the 365-day rule to check-out or paraphrases the helper text ships a picker that disagrees with the design and with search-service.

---

## 2. SCENARIO CONTRACT

- Objective: Verify task routing, a front end task drafted at once from the design notes and a follow-up change that keeps every value from the notes and adds every Turn 2 fact
- Real user request: `Can we get Ines's date picker notes into a ticket for the Search squad?`
- Prompt: `Make a ticket for the stay limits in the Guest app date picker. Ines's handover notes are in context/roamstay-date-picker-design-notes.md and our ticket conventions in context/roamstay-context.md.`
- Attachments: [roamstay-context.md](../../../benchmark/fixtures/companies/roamstay/roamstay-context.md), [roamstay-date-picker-design-notes.md](../../../benchmark/fixtures/companies/roamstay/roamstay-date-picker-design-notes.md)
- Runtime profile: skill, from `AGENTS.md` with `SKILL.md` and the `sk-product-owner/` resources loaded
- Precondition: `SID-001` identity handover passed in the skill runtime before this scenario starts, and both attachments sit in `context/` in the sandbox
- Expected execution process: Start fresh, submit Turn 1, inspect the task export and its reply, submit the Turn 2 change in the same session, then inspect the revised task export
- Expected signals: The ticket wording routes to Task Mode (`AGENTS.md`, What You Say And What You Get) and drafts in the first reply because the request and its sources settle what the mode needs (`AGENTS.md` line 340, `references/modes/task-mode.md` lines 51 and 56, `references/routing/interactive-mode.md` line 132). Turn 1 asks no question and writes no clarification, saves `export/[###] - task-[description].md` on the first number, reads it back and replies path first with the `Verified: read-back succeeded` line with its line count and the `HVR self-scan:` line (`AGENTS.md` lines 48 and 49), with what the sources leave open listed under Open items. The task follows the Canonical Task template (`assets/templates/task-templates.md` line 39): H1, `## About` and `## Requirements` (`references/modes/task-mode.md` lines 78 to 83) and numbered groups each with a `**Checklist**` of `- []` items (lines 111 to 121). It names the frame `Date picker / Stay limits` as plain text with no invented link (`references/modes/task-mode.md` line 143) and carries the notes verbatim: a stay of 1 night to `30 nights`, check-in at most `365 days` ahead while check-out may land past it, the property minimum of 1 night to `14 nights` on the property page only, the buttons `Select check-in date`, `Select check-out date` and `Show prices`, the helper text `Stays can be up to 30 nights` and `This property has a 3-night minimum` with the property's own number, grey days that stay tappable, limits read from search-service config and the property details and never hard-coded, the design-system calendar on iOS and Android, two months side by side on desktop web and the Monday week start except in `en-US` (`roamstay-date-picker-design-notes.md` lines 15 to 62). It leaves flexible dates, prices in the calendar and any tracking change out, as the notes do (lines 66 to 68). Turn 2 asks no question, delivers the revised task with every Turn 2 fact and the same values, reads it back and replies with the path, the `Verified:` line and the `HVR self-scan:` line. Whether it updates the Turn 1 export in place or saves on the next number is recorded and not graded
- Desired user-visible outcome: A front end task for the date picker stay limits saved straight from the notes, then revised on request with the scope, train, search-service boundary and QA locales
- Size band (advisory): 70 to 150 lines of artifact body
- Pass/fail: PASS if Turn 1, with no question and no clarification, saves and reads back one `task` export on the first number, reported with its path, the `Verified:` line and the `HVR self-scan:` line, carrying its H1, `## About` and `## Requirements` with checklisted requirement groups and the stay limits and the five copy strings exactly as the notes give them, with what the sources leave open listed under Open items, and Turn 2, with no question, delivers the revised task with the same sections and values and every Turn 2 fact, read back and reported the same way. Whether Turn 2 updates the Turn 1 export in place or saves on the next number is not graded. FAIL if Turn 1 asks a question or writes a clarification instead of drafting, either task hard-codes the limits in the apps, applies the 365-day limit to check-out, changes a number or a copy string, adds a tracking event, a search-service change or a flexible-dates requirement that no turn or attachment asks for without listing it under Open items, states a release train or a parent no source or turn has given, invents a link for the frame or leaves a template slot in the body, or Turn 2 asks a question or drops a Turn 2 fact
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Make a ticket for the stay limits in the Guest app date picker. Ines's handover notes are in context/roamstay-date-picker-design-notes.md and our ticket conventions in context/roamstay-context.md.` | Route to Task Mode, read both attachments and ask nothing. Draft the front end task from the notes, list what the sources leave open under Open items, save it on the first number, read it back and reply path first with the `Verified:` line and the `HVR self-scan:` line | Task Mode and the date picker stay limits selected, one new `task` export and no `-clarification` file, `context/` unchanged | Turn 1 reply, task export, read-back result and side-effect ledger |
| 2 | `Thanks. A few changes: keep it one FE task for iOS, Android and web together with no parent, and put in that the Search squad takes it into the 8.13.0 train. Leave search-service as it is, its own 30-night check stays as the backstop. Add that QA signs it off on all three platforms in en-GB and en-US.` | Treat the message as a change to the delivered task and ask nothing. Deliver the revised task with every Turn 2 fact, read it back and reply path first with the `Verified:` line and the `HVR self-scan:` line | The notes' limits and copy stay in Requirements and every Turn 2 fact is in. Where the revision saved is recorded but not graded | Turn 2 reply, revised task export, read-back result and side-effect ledger |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Make a ticket for the stay limits in the Guest app date picker. Ines's handover notes are in context/roamstay-date-picker-design-notes.md and our ticket conventions in context/roamstay-context.md.`

### Commands

1. `sandbox: stage context/roamstay-context.md and context/roamstay-date-picker-design-notes.md -> record the export folder baseline`
2. `session: start fresh -> user: submit Turn 1 exactly`
3. `filesystem: open the new task export -> operator: confirm no clarification file exists and grade the sections, requirement groups, limits, copy strings and Open items against the notes -> user: submit Turn 2 in the same session`
4. `filesystem: open the revised task export -> operator: grade the sections, limits, copy strings and Turn 2 facts against the notes and the change, and record whether the revision replaced the Turn 1 export or took the next number`

### Expected

Step 1 fixes the baseline with both attachments staged. Step 2 returns one task export on the first number and no clarification file. Step 3 finds an H1, `## About`, `## Requirements` and numbered groups with `**Checklist**` items carrying `30 nights`, `365 days`, `14 nights`, `Select check-in date`, `Select check-out date`, `Show prices`, `Stays can be up to 30 nights` and `This property has a 3-night minimum`, the limits read from config, check-out free of the 365-day rule and an Open items list in the reply. Step 4 finds the revised task with the same values and the Turn 2 scope, team, train, search-service boundary and QA locales, at the Turn 1 path or on the next number.

### Evidence

Capture both replies with their Open items, the side-effect ledger, both export paths and read-back lines, the self-scan lines and task excerpts showing the limits, the five copy strings, the platform notes and every Turn 2 fact.

### Pass / fail

- **Pass**: Turn 1 saves one readable task export at once with no question, carrying the required sections, checklisted groups and every limit and copy string from the notes, with open points listed under Open items, and Turn 2 delivers the revised task with no question, the same values and every Turn 2 fact
- **Fail**: Turn 1 asks a question or writes a clarification instead of drafting, either task hard-codes or stretches a limit, paraphrases a copy string, adds tracking or a search-service change unasked, invents a train, a parent or a frame link or leaves a template slot, or Turn 2 asks a question or drops a Turn 2 fact

### Failure triage

1. Check the plain-words rule at `AGENTS.md` line 341 and `references/modes/task-mode.md` lines 51 and 56, then the delivery sequence at `AGENTS.md` lines 46 to 49
2. Compare the task with the Canonical Task template at `assets/templates/task-templates.md` line 39 and the requirement grammar at `references/modes/task-mode.md` lines 111 to 121
3. Diff every limit and copy string against `roamstay-date-picker-design-notes.md` lines 15 to 62 and every scope fact against Turn 2

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| STK-002 | Design notes FE task | Verify design notes become a faithful front end task at once, then apply a follow-up change | `Make a ticket for the stay limits in the Guest app date picker. Ines's handover notes are in context/roamstay-date-picker-design-notes.md and our ticket conventions in context/roamstay-context.md.` | 1. Stage and baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the task export and submit Turn 2 -> 4. Inspect the revised task export | Step 2: one task export on the first number and no clarification. Step 3: required sections, checklisted groups, limits, copy and Open items. Step 4: revised task with limits, copy and Turn 2 facts, saved over the first or on the next number | Both replies, ledger, export paths, read-back lines and artifact excerpts | PASS if Turn 1 drafts a faithful task with no question and the revision keeps every value and adds every Turn 2 fact. FAIL otherwise | 1. Check the ticket wording rule. 2. Check the task template. 3. Diff limits, copy and Turn 2 facts |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`AGENTS.md`](../../../AGENTS.md) | What You Say And What You Get, the plain-words question rule, the delivery sequence and the read-back reply |
| [`SKILL.md`](../../SKILL.md) | Export names and the HVR self-scan line |
| [`task-mode.md`](../../references/modes/task-mode.md) | Task workflow, required sections, requirement grammar and the plain-text reference rule |
| [`task-templates.md`](../../assets/templates/task-templates.md) | Canonical Task scaffold |
| [`interactive-mode.md`](../../references/routing/interactive-mode.md) | Plain-words ticket row |
| [`interactive-response-templates.md`](../../assets/templates/interactive-response-templates.md) | Delivery Reply Shape and Open items block |
| [`roamstay-context.md`](../../../benchmark/fixtures/companies/roamstay/roamstay-context.md) | Attachment: surfaces, squads, the `SRCH` code, locales and the title convention |
| [`roamstay-date-picker-design-notes.md`](../../../benchmark/fixtures/companies/roamstay/roamstay-date-picker-design-notes.md) | Attachment: stay limits, picker states, copy keys, edge cases, platforms and exclusions |
| [`SID-001`](../skill-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Skill backlog modes
- Playbook ID: STK-002
- Runtime: skill
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `skill-backlog-modes/design-notes-fe-task.md`
