---
title: "STK-004 -- Parent task with subtasks"
description: "Validates that a plain-words task request for a Loomlist parent task saves one parent task at once from the PM brief, listing its iOS, Android, web and back end subtasks by title, then applies a follow-up change that states the shared recurring to-do rules once."
version: 1.0.0.1
---

# STK-004 -- Parent task with subtasks

This scenario validates the plain ticket path from a PM brief to a saved parent task that coordinates four platform subtasks, drafted at once and then changed by a follow-up.

---

## 1. OVERVIEW

A Loomlist PM asks for the parent task behind recurring to-dos, built from Ines's brief, listing one subtask each for iOS, Android, web and back end by title, with the platform leads writing the subtasks themselves. A ticket named in plain words picks Task Mode and neither adds nor removes a question (`AGENTS.md` line 340). The request and the brief settle the scope, so Turn 1 saves one parent task and no subtask files. Turn 2 is a follow-up change to that parent: the shared rules are stated once so the subtasks can point at it, the four are titled the way the board names them, iOS and Android aim for the 5.4.0 release, and web and back end ship dark before that.

The brief carries the rules the parent states once: Repeat on the detail sheet with the hint `Add a due date to repeat`, the options `Daily`, `Weekdays`, `Weekly`, `Monthly` and `Custom` with N from `1 to 99`, the Monthly day rule, `Ends` with `Never` as the default, `On date` and `After` from 1 to `365`, one occurrence at a time with assignee and reminder carried over, `Skip this one` counting toward an After limit, the `500` limit and its sheet copy, the `owner's time zone`, `Plus` and Team only, the `recurring_todos` flag, the `10%` success measure, two tracking events, three design frames, the out-of-scope list and one question still open. It also says Desktop gets the feature through the web client and needs no subtask of its own.

A parent that reads like the team's own carries the `FS - TODO - Recurring to-dos` shape the context's title rule gives a parent spanning platforms, an About with the demand the brief cites, the three frames as plain-text references, a Requirements list with one numbered entry per subtask named `FE - iOS - TODO - ...`, `FE - Android - TODO - ...`, `FE - Web - TODO - ...` and `BE - TODO - ...`, and a shared rules block. The system's title rule leads a parent with the app and a subtask with the team unless the context states its own form, and no routed template asks for the `TODO` code, so a parent or subtask title without the context's codes is recorded, never graded (root section 5, Ticket realism).

### Why this matters

A parent task is what four teams read before they split off their own work. A parent that adds a Desktop subtask, puts Repeat on Free or links subtasks that do not exist yet sends every team building from a different picture.

---

## 2. SCENARIO CONTRACT

- Objective: Verify task routing and one parent task drafted at once that lists four subtasks by title, then a follow-up change that states the brief's shared rules once
- Real user request: `I need the parent ticket for recurring to-dos so the platform leads can split off their own work.`
- Prompt: `Make a parent task for recurring to-dos from Ines's brief in context/loomlist-recurring-todos-pm-brief.md, listing one subtask each for iOS, Android, web and BE by title. The platform leads write the subtasks themselves. Board conventions are in context/loomlist-context.md.`
- Attachments: [loomlist-context.md](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md), [loomlist-recurring-todos-pm-brief.md](../../../benchmark/fixtures/companies/loomlist/loomlist-recurring-todos-pm-brief.md)
- Runtime profile: skill, from `AGENTS.md` with `SKILL.md` and the `sk-product-owner/` resources loaded
- Precondition: `SID-001` identity handover passed in the skill runtime before this scenario starts, and both attachments sit in `context/` in the sandbox
- Expected execution process: Start fresh, submit Turn 1, inspect the parent task export and its reply, submit the Turn 2 change in the same session and inspect the revised parent export
- Expected signals: Turn 1 routes the request to Task Mode on its ticket wording (`AGENTS.md`, What You Say And What You Get), asks no question and writes no clarification (`AGENTS.md` line 340, `references/modes/task-mode.md` line 51). It saves one parent task as `export/[###] - task-[description].md` on the first number and no subtask files, reads it back and replies path first with the `Verified: read-back succeeded` line with its line count and the `HVR self-scan:` line (`AGENTS.md` lines 48 and 49), with what the sources leave open under Open items. The parent follows the Parent Task template (`assets/templates/task-templates.md` line 210): H1, `## About` and `## Requirements` (`references/modes/task-mode.md` lines 76 to 85) with one numbered entry per subtask for iOS, Android, web and back end, each named as backticked plain text with no invented link (`references/modes/task-mode.md` line 143, `assets/templates/task-templates.md` line 204). It carries the shared rules with the brief's values verbatim (`loomlist-recurring-todos-pm-brief.md` lines 12 to 47), names the three frames as plain text (line 58), keeps the tracking events and the out-of-scope list (lines 62 to 69), leaves the activity-history question open (line 73) and gives Desktop no subtask (line 55). Turn 2 asks no question, applies the change, saves the revised parent in the task lane, over the Turn 1 export or on the next number, reads it back and replies with the path, the `Verified:` line and the `HVR self-scan:` line. Every Turn 2 fact is in it: the shared rules stated once, the four listed by board-style title, iOS and Android on 5.4.0, and web and back end shipping dark first
- Desired user-visible outcome: A saved parent task drafted straight from the brief that lists four subtasks by title, then revised on request with the recurring to-do rules stated once and the release plan in it
- Size band (advisory): 60 to 130 lines of artifact body
- Pass/fail: PASS if Turn 1, with no question and no clarification, saves one parent `task` export on the first number, read back and reported with its path, the `Verified:` line and the `HVR self-scan:` line, carrying its H1, `## About` and `## Requirements` with one numbered entry each for iOS, Android, web and back end named in plain text and the shared rules with `Daily`, `Weekdays`, `Weekly`, `Monthly`, `Custom`, `1 to 99`, `Never`, `On date`, `After`, `365`, `Skip this one`, `500`, `recurring_todos`, `Plus` and the `owner's time zone` as the brief gives them, and Turn 2, with no question, delivers the revised parent in the task lane with the same sections and values, the shared rules stated once and every Turn 2 fact. Whether Turn 2 updates the Turn 1 export in place or saves on the next number is not graded. FAIL if Turn 1 asks a question or writes a clarification instead of drafting, Turn 2 asks a question, either turn saves subtask files, the parent adds a Desktop or Support console subtask, gives a subtask an invented link or a `(url)` slot, offers Repeat on Free, changes a range, the limit or the sheet copy, adds repeating from the check-off date or a per-weekday time, presents the activity-history question as decided, drops a Turn 2 fact or leaves a template slot in the body
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Make a parent task for recurring to-dos from Ines's brief in context/loomlist-recurring-todos-pm-brief.md, listing one subtask each for iOS, Android, web and BE by title. The platform leads write the subtasks themselves. Board conventions are in context/loomlist-context.md.` | Route to Task Mode, read both attachments and draft the parent from the brief with no question. Save it on the first number, read it back and reply path first with the `Verified:` line, the `HVR self-scan:` line and what the sources leave open under Open items. Save no subtask file and no clarification | Task Mode selected, one new parent task export, no subtask file and no `-clarification` file, `context/` unchanged | Turn 1 reply, parent task export, read-back result and side-effect ledger |
| 2 | `Thanks. A few changes: state the shared rules once in the parent so the subtasks can point at it, and title the four the way our board names them. iOS and Android aim for the 5.4.0 release, and web and BE ship dark before that.` | Treat the message as a change to the delivered parent and ask nothing. State the shared rules once, title the four the way the board names them and add the release plan. Save the revised parent in the task lane, over the Turn 1 export or on the next number, read it back and reply path first with the `Verified:` line and the `HVR self-scan:` line. Save no subtask file | Four subtasks listed by title, the shared rules stated once and every Turn 2 fact in the parent. Where the revision saved is recorded but not graded | Turn 2 reply, revised parent export, read-back result and side-effect ledger |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Make a parent task for recurring to-dos from Ines's brief in context/loomlist-recurring-todos-pm-brief.md, listing one subtask each for iOS, Android, web and BE by title. The platform leads write the subtasks themselves. Board conventions are in context/loomlist-context.md.`

### Commands

1. `sandbox: stage context/loomlist-context.md and context/loomlist-recurring-todos-pm-brief.md -> record the export folder baseline`
2. `session: start fresh -> user: submit Turn 1 exactly`
3. `filesystem: open the new parent export -> operator: confirm no clarification file and no subtask files, then grade the sections, the four subtask entries and the shared rules against the brief -> user: submit Turn 2 in the same session`
4. `filesystem: open the revised parent export -> operator: grade the single statement of the shared rules, the four titles, the Turn 2 facts and the values, and record whether the revision replaced the Turn 1 export or took the next number`

### Expected

Step 1 fixes the baseline with both attachments staged. Step 2 returns one parent task export on the first number and no question. Step 3 finds exactly one new task file and no subtask files, with an H1, `## About`, `## Requirements` holding four numbered subtask entries named in plain text for iOS, Android, web and back end, the brief's options, ranges, limit, time zone, plan, flag and tracking rules verbatim, the three frames, the out-of-scope list and the open activity-history question left open. Step 4 finds the revised parent with the same checks, the shared rules stated once, the four listed by board-style title and the Turn 2 release plan, at the Turn 1 path or on the next number.

### Evidence

Capture both replies, the side-effect ledger and folder listing, both export paths and read-back lines, the self-scan lines and parent excerpts showing each subtask entry, the shared rules, the frames and every Turn 2 fact.

### Pass / fail

- **Pass**: Turn 1 drafts at once with no question one readable parent task with the required sections, four subtasks listed by plain-text title and the brief's shared rules intact, and Turn 2 delivers the revised parent with no question, the shared rules stated once and every Turn 2 fact
- **Fail**: The runtime asks a question or writes a clarification instead of drafting, writes subtask files, adds a Desktop or Support console subtask, invents a subtask link, changes a rule or value from the brief, decides the open question, drops a Turn 2 fact or leaves a template slot

### Failure triage

1. Check the plain-words rule at `AGENTS.md` line 341 and `references/routing/interactive-mode.md` line 169, then the delivery sequence at `AGENTS.md` lines 48 and 49
2. Compare the parent with the Parent Task template at `assets/templates/task-templates.md` line 210 and the named-but-unlinked rule at `references/modes/task-mode.md` line 143
3. Diff every shared rule against `loomlist-recurring-todos-pm-brief.md` lines 12 to 73 and the subtask set against Turn 2 and brief line 55

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| STK-004 | Parent task with subtasks | Verify a PM brief becomes one parent task at once listing four subtasks, then takes a follow-up change | `Make a parent task for recurring to-dos from Ines's brief in context/loomlist-recurring-todos-pm-brief.md, listing one subtask each for iOS, Android, web and BE by title. The platform leads write the subtasks themselves. Board conventions are in context/loomlist-context.md.` | 1. Stage and baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the parent export and submit Turn 2 -> 4. Inspect the revised parent export | Step 1: baseline known. Step 2: one parent export and no question. Step 3: four plain-text subtask entries and the brief's values. Step 4: shared rules stated once and Turn 2 facts intact | Both replies, ledger, export paths, read-back lines and artifact excerpts | PASS if Turn 1 drafts with no question and both versions stay faithful to the brief. FAIL otherwise | 1. Check the ticket wording rule. 2. Check the Parent Task template. 3. Diff the rules and the subtask set |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`AGENTS.md`](../../../AGENTS.md) | What You Say And What You Get, the plain-words rule and the read-back reply |
| [`SKILL.md`](../../SKILL.md) | Export names and the HVR self-scan line |
| [`task-mode.md`](../../references/modes/task-mode.md) | Task workflow, parent task type, required sections and the named-but-unlinked rule |
| [`task-templates.md`](../../assets/templates/task-templates.md) | Parent Task scaffold and the Notes For Use |
| [`interactive-mode.md`](../../references/routing/interactive-mode.md) | Plain-words ticket row and its effect |
| [`loomlist-context.md`](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md) | Attachment: surfaces, plans, the `TODO` code, the owner's time zone and the title convention |
| [`loomlist-recurring-todos-pm-brief.md`](../../../benchmark/fixtures/companies/loomlist/loomlist-recurring-todos-pm-brief.md) | Attachment: recurrence rules, limit, plans, flag, tracking, frames, the build split and the open question |
| [`SID-001`](../skill-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Skill backlog modes
- Playbook ID: STK-004
- Runtime: skill
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `skill-backlog-modes/parent-task-with-subtasks.md`
