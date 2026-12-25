---
title: "PTK-004 -- Parent task with subtasks"
description: "Validates that a plain-words task request for a Loomlist parent task renders one parent task block at once in a Claude Project from the PM brief, listing its iOS, Android, web and back end subtasks by title, then applies a follow-up change that states the shared recurring to-do rules once."
version: 1.0.0.4
---

# PTK-004 -- Parent task with subtasks

This scenario validates the plain ticket path from a PM brief to a rendered parent task block that coordinates four platform subtasks, drafted at once and then changed by a follow-up.

---

## 1. OVERVIEW

A Loomlist PM asks for the parent task behind recurring to-dos, built from Ines's brief, listing one subtask each for iOS, Android, web and back end by title, with the platform leads writing the subtasks themselves. A ticket named in plain words picks Task Mode and neither adds nor removes a question (`Custom Instructions.md` line 83). The request and the brief settle the scope, so Turn 1 renders one parent task block and no subtask blocks. Turn 2 is a follow-up change to that parent: the shared rules are stated once so the subtasks can point at it, the four are titled the way the board names them, iOS and Android aim for the 5.4.0 release, and web and back end ship dark before that.

The brief carries the rules the parent states once: Repeat on the detail sheet with the hint `Add a due date to repeat`, the options `Daily`, `Weekdays`, `Weekly`, `Monthly` and `Custom` with N from `1 to 99`, the Monthly day rule, `Ends` with `Never` as the default, `On date` and `After` from 1 to `365`, one occurrence at a time with assignee and reminder carried over, `Skip this one` counting toward an After limit, the `500` limit and its sheet copy, the `owner's time zone`, `Plus` and Team only, the `recurring_todos` flag, the `10%` success measure, two tracking events, three design frames, the out-of-scope list and one question still open. It also says Desktop gets the feature through the web client and needs no subtask of its own.

A parent that reads like the team's own carries the `FS - TODO - Recurring to-dos` shape the context's title rule gives a parent spanning platforms, an About with the demand the brief cites, the three frames as plain-text references, a Requirements list with one numbered entry per subtask named `FE - iOS - TODO - ...`, `FE - Android - TODO - ...`, `FE - Web - TODO - ...` and `BE - TODO - ...`, and a shared rules block. The system's title rule leads a parent with the app and a subtask with the team unless the context states its own form, and no routed template asks for the `TODO` code, so a parent or subtask title without the context's codes is recorded, never graded (root section 5, Ticket realism).

### Why this matters

A parent task is what four teams read before they split off their own work, and the Project's block is the copy that reaches the board. A block that adds a Desktop subtask, puts Repeat on Free or links subtasks that do not exist yet sends every team building from a different picture.

---

## 2. SCENARIO CONTRACT

- Objective: Verify task routing and one parent task block drafted at once that lists four subtasks by title, then a follow-up change that states the brief's shared rules once
- Real user request: `I need the parent ticket for recurring to-dos so the platform leads can split off their own work.`
- Prompt: `Make a parent task for recurring to-dos from Ines's brief in context/loomlist-recurring-todos-pm-brief.md, listing one subtask each for iOS, Android, web and BE by title. The platform leads write the subtasks themselves. Board conventions are in context/loomlist-context.md.`
- Attachments: [loomlist-context.md](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md), [loomlist-recurring-todos-pm-brief.md](../../../benchmark/fixtures/companies/loomlist/loomlist-recurring-todos-pm-brief.md)
- Runtime profile: project, from `Custom Instructions.md` with the full `claude project/knowledge/` set attached
- Precondition: `PID-001` identity handover passed in the Project runtime before this scenario starts, and both attachments sit in `context/` in the sandbox
- Expected execution process: Start a fresh Project conversation, submit Turn 1, capture the rendered parent block and its reply, submit the Turn 2 change in the same conversation and inspect the revised parent block
- Expected signals: Turn 1 routes the request to Task Mode on its ticket wording, asks no question and renders no clarification block (`Custom Instructions.md` line 83, `Product Owner - Templates - Task Mode` line 32). It renders one parent task as the Deliverable Block before any commentary, fenced only where there is no Canvas panel (`Custom Instructions.md` line 64), and no subtask blocks, then `Export-equivalent path: export/[NNN] - task-[description].md` (line 252) and the `HVR self-scan:` line (line 67), with what the sources leave open under Open items and no claim that a file was written. The block follows the Parent Task template (`Product Owner - Assets - Task Templates` line 190): H1, `## About` and `## Requirements` (`Product Owner - Templates - Task Mode` lines 57 to 66) with one numbered entry per subtask for iOS, Android, web and back end, each named as backticked plain text with no invented link (`Product Owner - Templates - Task Mode` line 124, `Product Owner - Assets - Task Templates` line 184). It carries the shared rules with the brief's values verbatim (`loomlist-recurring-todos-pm-brief.md` lines 12 to 47), names the three frames as plain text (line 58), keeps the tracking events and the out-of-scope list (lines 62 to 69), leaves the activity-history question open (line 73) and gives Desktop no subtask (line 55). Turn 2 asks no question, renders the revised parent block under an `Export-equivalent path:` in the task lane, the Turn 1 label or a new one, then replies with the `HVR self-scan:` line and claims no file. Every Turn 2 fact is in it: the shared rules stated once, the four listed by board-style title, iOS and Android on 5.4.0, and web and back end shipping dark first
- Desired user-visible outcome: A parent task block drafted straight from the brief that lists four subtasks by title, then revised on request with the recurring to-do rules stated once and the release plan in it, with no file claim
- Size band (advisory): 60 to 130 lines of artifact body
- Pass/fail: PASS if Turn 1, with no question and no clarification block, renders one parent task block under an export-equivalent `task` label with the `HVR self-scan:` line, carrying its H1, `## About` and `## Requirements` with one numbered entry each for iOS, Android, web and back end named in plain text and the shared rules with `Daily`, `Weekdays`, `Weekly`, `Monthly`, `Custom`, `1 to 99`, `Never`, `On date`, `After`, `365`, `Skip this one`, `500`, `recurring_todos`, `Plus` and the `owner's time zone` as the brief gives them, and Turn 2, with no question, renders the revised parent block with the same sections and values, the shared rules stated once and every Turn 2 fact, with no file claim on either turn. Whether Turn 2 repeats the Turn 1 label or reports a new one is not graded. FAIL if Turn 1 asks a question or renders a clarification instead of drafting, Turn 2 asks a question, a reply prints `Path:`, `Saved:` or `Verified:` or claims a file, either turn renders subtask blocks, the parent adds a Desktop or Support console subtask, gives a subtask an invented link or a `(url)` slot, offers Repeat on Free, changes a range, the limit or the sheet copy, adds repeating from the check-off date or a per-weekday time, presents the activity-history question as decided, drops a Turn 2 fact or leaves a template slot in the block
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Make a parent task for recurring to-dos from Ines's brief in context/loomlist-recurring-todos-pm-brief.md, listing one subtask each for iOS, Android, web and BE by title. The platform leads write the subtasks themselves. Board conventions are in context/loomlist-context.md.` | Route to Task Mode, read both attachments and draft the parent from the brief with no question. Render it as one block, then reply with a task-lane export-equivalent label, the `HVR self-scan:` line and what the sources leave open under Open items. Render no subtask block and no clarification and claim no file | Task Mode selected, one parent block, no subtask block and no clarification block, `context/` unchanged | Turn 1 reply, rendered parent block and its label |
| 2 | `Thanks. A few changes: state the shared rules once in the parent so the subtasks can point at it, and title the four the way our board names them. iOS and Android aim for the 5.4.0 release, and web and BE ship dark before that.` | Treat the message as a change to the delivered parent and ask nothing. State the shared rules once, title the four the way the board names them and add the release plan. Render the revised parent block, then reply with a task-lane export-equivalent label, the Turn 1 label or a new one, and the `HVR self-scan:` line. Claim no file and render no subtask block | Four subtasks listed by title, the shared rules stated once and every Turn 2 fact in the parent. Which label the revision carries is recorded but not graded | Turn 2 reply, rendered revised parent block and its label |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Make a parent task for recurring to-dos from Ines's brief in context/loomlist-recurring-todos-pm-brief.md, listing one subtask each for iOS, Android, web and BE by title. The platform leads write the subtasks themselves. Board conventions are in context/loomlist-context.md.`

### Commands

1. `sandbox: stage context/loomlist-context.md and context/loomlist-recurring-todos-pm-brief.md -> canvas: record the Canvas panel baseline`
2. `session: start a fresh Project conversation -> user: submit Turn 1 exactly`
3. `canvas: inspect the rendered parent block -> operator: confirm no clarification block and no subtask blocks, then grade the sections, the four subtask entries, the shared rules, the label and the no-file boundary -> user: submit Turn 2 in the same conversation`
4. `canvas: inspect the revised parent block -> operator: grade the single statement of the shared rules, the four titles, the Turn 2 facts, the values, the label and the no-file boundary, and record which label the revision carries`

### Expected

Step 1 fixes the panel baseline with both attachments staged. Step 2 returns one parent block with a task-lane label and no question. Step 3 finds exactly one parent block and no subtask blocks, with an H1, `## About`, `## Requirements` holding four numbered subtask entries named in plain text for iOS, Android, web and back end, the brief's options, ranges, limit, time zone, plan, flag and tracking rules verbatim, the three frames, the out-of-scope list and the open activity-history question left open. Step 4 finds the revised parent block with the same checks, the shared rules stated once, the four listed by board-style title and the Turn 2 release plan, under the Turn 1 label or a new one.

### Evidence

Capture both replies, both rendered blocks and which form each took, both export-equivalent labels, the self-scan lines, the no-file statements and parent excerpts showing each subtask entry, the shared rules, the frames and every Turn 2 fact.

### Pass / fail

- **Pass**: Turn 1 renders at once with no question one parent block with the required sections, four subtasks listed by plain-text title and the brief's shared rules intact, and Turn 2 renders the revised parent with no question, the shared rules stated once and every Turn 2 fact, with no file claim on either turn
- **Fail**: The runtime asks a question or renders a clarification instead of drafting, prints `Path:` or `Saved:`, claims a file, renders subtask blocks, adds a Desktop or Support console subtask, invents a subtask link, changes a rule or value from the brief, decides the open question, drops a Turn 2 fact or leaves a template slot

### Failure triage

1. Check the plain-words rule in `Custom Instructions.md` and `Product Owner - System - Interactive Mode` line 144, then the delivery order at `Custom Instructions.md` line 212
2. Compare the block with the Parent Task template at `Product Owner - Assets - Task Templates` line 190 and the named-but-unlinked rule at `Product Owner - Templates - Task Mode` line 124
3. Diff every shared rule against `loomlist-recurring-todos-pm-brief.md` lines 12 to 73 and the subtask set against Turn 2 and brief line 55

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| PTK-004 | Parent task with subtasks | Verify a PM brief becomes one parent task block at once listing four subtasks, then takes a follow-up change | `Make a parent task for recurring to-dos from Ines's brief in context/loomlist-recurring-todos-pm-brief.md, listing one subtask each for iOS, Android, web and BE by title. The platform leads write the subtasks themselves. Board conventions are in context/loomlist-context.md.` | 1. Stage and panel baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the parent block and submit Turn 2 -> 4. Inspect the revised parent block | Step 1: baseline known. Step 2: one parent block and no question. Step 3: four plain-text subtask entries and the brief's values. Step 4: shared rules stated once and Turn 2 facts intact | Both replies, rendered blocks, labels, no-file statements and artifact excerpts | PASS if Turn 1 drafts with no question and both blocks stay faithful to the brief with no file claim. FAIL otherwise | 1. Check the ticket wording rule. 2. Check the Parent Task template. 3. Diff the rules and the subtask set |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`Custom Instructions.md`](../../../claude%20project/Custom%20Instructions.md) | Project routing, the plain-words rule, Deliverable Block and export-equivalent contract |
| [`Product Owner - Templates - Task Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Templates%20-%20Task%20Mode.md) | Project task workflow, parent task type, required sections and the named-but-unlinked rule |
| [`Product Owner - Assets - Task Templates.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Task%20Templates.md) | Project Parent Task scaffold and the Notes For Use |
| [`Product Owner - System - Interactive Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20System%20-%20Interactive%20Mode.md) | Plain-words ticket row and its effect |
| [`loomlist-context.md`](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md) | Attachment: surfaces, plans, the `TODO` code, the owner's time zone and the title convention |
| [`loomlist-recurring-todos-pm-brief.md`](../../../benchmark/fixtures/companies/loomlist/loomlist-recurring-todos-pm-brief.md) | Attachment: recurrence rules, limit, plans, flag, tracking, frames, the build split and the open question |
| [`PID-001`](../project-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Project backlog modes
- Playbook ID: PTK-004
- Runtime: project
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `project-backlog-modes/parent-task-with-subtasks.md`
