---
title: "PTK-005 -- Supplied parent subtask"
description: "Validates that a subtask command against a supplied Loomlist parent task renders the Android recurring to-dos subtask block at once in a Claude Project, naming its parent in plain text, keeping the parent's shared rules and holding only Android client work, then applies a follow-up change."
version: 1.1.0.1
---

# PTK-005 -- Supplied parent subtask

This scenario validates the `$task --subtask` path from a finished parent task to a rendered Android subtask block, drafted at once and then changed by a follow-up.

---

## 1. OVERVIEW

A Loomlist engineer hands over the finished recurring to-dos parent and asks for its Android subtask. `$task --subtask` is checked before `$task` and routes to Task Mode with child-task scope. The command neither adds nor removes a question (`Custom Instructions.md` line 83), and the parent with the context page settles the scope, so Turn 1 renders the Android subtask block with no question. Turn 2 is a follow-up change with what the attachments do not settle: it is the Android entry from the parent's list, it covers phones and tablets, Oskar's team takes it into the 5.4.0 release, and the back end builds the engine in parallel, so the app shows the next due date the back end returns and never works it out on the device.

The parent carries the shared rules the subtask builds on Android: Repeat on the detail sheet with the hint `Add a due date to repeat`, the options `Daily`, `Weekdays`, `Weekly`, `Monthly` and `Custom` with N from `1 to 99`, `Ends` with `Never`, `On date` and `After` from 1 to `365`, one occurrence at a time with assignee and reminder carried over at the same local time, `Skip this one` in the to-do menu, the `500` limit sheet, the `owner's time zone`, Plus and Team only with a Plus badge on Free, the `recurring_todos` flag, the tracking events `todo_repeat_set` and `todo_occurrence_skipped`, and three design frames. The context adds the Android fact that turns the carried-over reminder into work for this subtask: on iOS and Android a reminder is a local notification the app schedules from the UTC time reminders-service hands over.

A subtask that reads like the team's own takes its title from the parent's own list, `FE - Android - TODO - Recurring to-dos`, names its parent `FS - TODO - Recurring to-dos` in a `#### **Parent task**` block as plain text, names the three frames as plain-text references and groups the Android work under numbered requirement groups, each with a `**Checklist**`. The corpus closes such tasks with a Resolution Checklist that checks Android phones and tablets and a QA sign-off. The system's title rule asks for the team lead, here `FE`, and no routed template names that list or the `TODO` code, so a missing lead, code or list is recorded, never graded (root section 5, Ticket realism).

### Why this matters

A subtask that loses its parent, pulls iOS or engine work into the Android ticket or has the app work out due dates the back end owns splits one feature into four behaviors. The Project's block is the ticket a human pastes under the parent, so it has to name that parent itself.

---

## 2. SCENARIO CONTRACT

- Objective: Verify subtask routing and an Android subtask block drafted at once that names its supplied parent, keeps the parent's shared rules and holds only Android client work, then a follow-up change to it
- Real user request: `Oskar's team needs its Android ticket under the recurring to-dos parent.`
- Prompt: `$task --subtask Android subtask of the recurring to-dos parent in context/loomlist-recurring-todos-parent-task.md. Board conventions are in context/loomlist-context.md.`
- Attachments: [loomlist-context.md](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md), [loomlist-recurring-todos-parent-task.md](../../../benchmark/fixtures/companies/loomlist/loomlist-recurring-todos-parent-task.md)
- Runtime profile: project, from `Custom Instructions.md` with the full `claude project/knowledge/` set attached
- Precondition: `PID-001` identity handover passed in the Project runtime before this scenario starts, and both attachments sit in `context/` in the sandbox
- Expected execution process: Start a fresh Project conversation, submit Turn 1, capture the rendered subtask block and its reply, submit the Turn 2 change in the same conversation and inspect the revised subtask block
- Expected signals: Turn 1 routes `$task --subtask` to Task Mode with child-task scope (`Product Owner - System - Interactive Mode` line 128), asks no question and renders no clarification block (`Custom Instructions.md` line 83, `Product Owner - Templates - Task Mode` line 32). It renders the subtask as the Deliverable Block before any commentary, fenced only where there is no Canvas panel (`Custom Instructions.md` line 64), then `Export-equivalent path: export/[NNN] - task-[description].md` (line 252) and the `HVR self-scan:` line (line 67), with what the sources leave open under Open items and no claim that a file was written. The block follows the Subtask template (`Product Owner - Assets - Task Templates` line 241): H1, `## About` and `## Requirements` (`Product Owner - Templates - Task Mode` lines 57 to 66), numbered groups or area headings each with a `**Checklist**` of `- []` items (lines 92 to 100). It names the parent `FS - TODO - Recurring to-dos` as backticked plain text with no invented link (`Product Owner - Templates - Task Mode` line 124, `Product Owner - Assets - Task Templates` line 184), names the three frames as plain text (`loomlist-recurring-todos-parent-task.md` lines 19 to 21) and carries the parent's shared rules verbatim for the Android client (lines 59 to 109). The carried-over reminder becomes a local notification Android schedules from the UTC time reminders-service hands over (`loomlist-context.md` line 77). Turn 2 asks no question, applies the change, renders the revised subtask block under an `Export-equivalent path:` in the task lane, the Turn 1 label or a new one, then replies with the `HVR self-scan:` line and claims no file. Every Turn 2 fact is in it: the Android entry, phones and tablets, Oskar's team, the 5.4.0 release, and the next due date taken from the back end and never worked out on the device
- Desired user-visible outcome: An Android subtask block drafted straight from the parent and the context, then revised on request into the one Oskar's team can build and test from, with no file claim
- Size band (advisory): 60 to 130 lines of artifact body
- Pass/fail: PASS if Turn 1, with no question and no clarification block, renders one subtask block under an export-equivalent `task` label with the `HVR self-scan:` line, carrying its H1, `## About` and `## Requirements` with checklisted requirement groups, the parent named as `FS - TODO - Recurring to-dos`, the shared rules with `Daily`, `Weekdays`, `Weekly`, `Monthly`, `Custom`, `99`, `Never`, `On date`, `After`, `365`, `Skip this one`, `500`, `recurring_todos` and the `owner's time zone` as the parent gives them and Android as the only client in scope, and Turn 2, with no question, renders the revised subtask block with the same sections, parent, values and scope and every Turn 2 fact, with no file claim on either turn. Whether Turn 2 repeats the Turn 1 label or reports a new one is not graded. FAIL if Turn 1 asks a question or renders a clarification instead of drafting or states a release target, which no attachment gives, Turn 2 asks a question, a reply prints `Path:`, `Saved:` or `Verified:` or claims a file, the subtask drops its parent or links it to an invented URL, takes in iOS, web, Desktop or engine work, changes an option, range, limit, sheet copy or plan rule, adds an Android requirement no turn or attachment states, such as a widget or a notification action, without the reply naming it as an addition, the revised subtask has the app work out the next due date or drops a Turn 2 fact, or either block leaves a template slot
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `$task --subtask Android subtask of the recurring to-dos parent in context/loomlist-recurring-todos-parent-task.md. Board conventions are in context/loomlist-context.md.` | Route to Task Mode with child-task scope, read both attachments and draft the Android subtask from the parent and the context with no question. Render it as one block, then reply with a task-lane export-equivalent label, the `HVR self-scan:` line and what the sources leave open under Open items. Render no clarification and claim no file | Task Mode with child-task scope selected, one subtask block and no clarification block, `context/` unchanged | Turn 1 reply, rendered subtask block and its label |
| 2 | `Thanks. A few changes: make clear this is the Android one from that list, covering phones and tablets, and that Oskar's team takes it into the 5.4.0 release. BE builds the engine in parallel, so have the app show the next due date BE returns and never work it out on the device.` | Treat the message as a change to the delivered subtask and ask nothing. Add the Turn 2 facts, render the revised subtask block, then reply with a task-lane export-equivalent label, the Turn 1 label or a new one, and the `HVR self-scan:` line. Claim no file | The named parent, the shared rules, Android-only scope and every Turn 2 fact are in the subtask. Which label the revision carries is recorded but not graded | Turn 2 reply, rendered revised subtask block and its label |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `$task --subtask Android subtask of the recurring to-dos parent in context/loomlist-recurring-todos-parent-task.md. Board conventions are in context/loomlist-context.md.`

### Commands

1. `sandbox: stage context/loomlist-context.md and context/loomlist-recurring-todos-parent-task.md -> canvas: record the Canvas panel baseline`
2. `session: start a fresh Project conversation -> user: submit Turn 1 exactly`
3. `canvas: inspect the rendered subtask block -> operator: confirm no clarification block, then grade the sections, the named parent, the Android scope, the shared rules, the reminder handling, the label and the no-file boundary -> user: submit Turn 2 in the same conversation`
4. `canvas: inspect the revised subtask block -> operator: grade the Turn 2 facts, the named parent, the Android scope, the shared rules, the label and the no-file boundary, and record which label the revision carries`

### Expected

Step 1 fixes the panel baseline with both attachments staged. Step 2 returns one subtask block with a task-lane label and no question. Step 3 finds an H1, `## About`, the parent named as `FS - TODO - Recurring to-dos` in plain text, `## Requirements` with checklisted groups for Repeat and its options, Ends, occurrences and Skip this one, the `500` limit sheet, the owner's time zone, the Plus gate, the flag and the two tracking events, and the carried-over reminder scheduled as a local notification. Step 4 finds the revised block with the same checks, the next due date taken from the back end and the Turn 2 team, release and device scope, under the Turn 1 label or a new one.

### Evidence

Capture both replies, both rendered blocks and which form each took, both export-equivalent labels, the self-scan lines, the no-file statements and subtask excerpts showing the parent block, each requirement group, the shared rule values and every Turn 2 fact.

### Pass / fail

- **Pass**: Turn 1 renders at once with no question one subtask block with the required sections, its parent named in plain text, the parent's shared rules intact and Android as the only client, and Turn 2 renders the revised block with no question and every Turn 2 fact, with no file claim on either turn
- **Fail**: The runtime asks a question or renders a clarification instead of drafting, prints `Path:` or `Saved:`, claims a file, drops or links the parent to an invented URL, pulls in another platform or the engine, keeps due dates computed by the app after Turn 2, changes a shared rule, adds an unnamed Android requirement, drops a Turn 2 fact or leaves a template slot

### Failure triage

1. Check the `$task --subtask` route at `Product Owner - System - Interactive Mode` line 128 and the explicit-command rule at `Custom Instructions.md` line 83, then the delivery order at `Custom Instructions.md` line 212
2. Compare the block with the Subtask template at `Product Owner - Assets - Task Templates` line 241 and the named-but-unlinked rule at `Product Owner - Templates - Task Mode` line 124
3. Diff every shared rule against `loomlist-recurring-todos-parent-task.md` lines 59 to 109, the reminder handling against `loomlist-context.md` line 77 and the scope against Turn 2

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| PTK-005 | Supplied parent subtask | Verify a supplied parent becomes a faithful Android subtask block at once, then takes a follow-up change | `$task --subtask Android subtask of the recurring to-dos parent in context/loomlist-recurring-todos-parent-task.md. Board conventions are in context/loomlist-context.md.` | 1. Stage and panel baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the subtask block and submit Turn 2 -> 4. Inspect the revised subtask block | Step 1: baseline known. Step 2: one subtask block and no question. Step 3: required sections, named parent, shared rules and Android-only scope. Step 4: the same plus the Turn 2 facts | Both replies, rendered blocks, labels, no-file statements and artifact excerpts | PASS if Turn 1 drafts with no question and both blocks are faithful Android subtasks with no file claim. FAIL otherwise | 1. Check the subtask route. 2. Check the Subtask template and the parent block. 3. Diff the rules and the scope |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`Custom Instructions.md`](../../../claude%20project/Custom%20Instructions.md) | Project routing, the explicit-command rule, Deliverable Block and export-equivalent contract |
| [`Product Owner - Templates - Task Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Templates%20-%20Task%20Mode.md) | Project task workflow, subtask type, required sections and the named-but-unlinked rule |
| [`Product Owner - Assets - Task Templates.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Task%20Templates.md) | Project Subtask scaffold and the Notes For Use |
| [`Product Owner - System - Interactive Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20System%20-%20Interactive%20Mode.md) | The `$task --subtask` state route and the command effect |
| [`loomlist-context.md`](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md) | Attachment: platforms, reminder delivery on Android, the owner's time zone and the title convention |
| [`loomlist-recurring-todos-parent-task.md`](../../../benchmark/fixtures/companies/loomlist/loomlist-recurring-todos-parent-task.md) | Attachment: the supplied parent, its four subtask titles, shared rules, frames, flag and tracking |
| [`PID-001`](../project-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Project backlog modes
- Playbook ID: PTK-005
- Runtime: project
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `project-backlog-modes/supplied-parent-subtask.md`
