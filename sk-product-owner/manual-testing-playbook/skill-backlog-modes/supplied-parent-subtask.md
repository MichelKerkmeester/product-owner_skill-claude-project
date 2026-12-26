---
title: "STK-005 -- Supplied parent subtask"
description: "Validates that a plain-words subtask request against a supplied Loomlist parent task saves the Android recurring to-dos subtask at once, naming its parent in plain text, keeping the parent's shared rules and holding only Android client work, then applies a follow-up change."
version: 1.1.0.1
---

# STK-005 -- Supplied parent subtask

This scenario validates the plain subtask path from a finished parent task to a saved Android subtask, drafted at once and then changed by a follow-up.

---

## 1. OVERVIEW

A Loomlist engineer hands over the finished recurring to-dos parent and asks for its Android subtask. A subtask named in plain words routes to Task Mode with child-task scope. The request neither adds nor removes a question (`AGENTS.md` line 340), and the parent with the context page settles the scope, so Turn 1 saves the Android subtask with no question. Turn 2 is a follow-up change with what the attachments do not settle: it is the Android entry from the parent's list, it covers phones and tablets, Oskar's team takes it into the 5.4.0 release, and the back end builds the engine in parallel, so the app shows the next due date the back end returns and never works it out on the device.

The parent carries the shared rules the subtask builds on Android: Repeat on the detail sheet with the hint `Add a due date to repeat`, the options `Daily`, `Weekdays`, `Weekly`, `Monthly` and `Custom` with N from `1 to 99`, `Ends` with `Never`, `On date` and `After` from 1 to `365`, one occurrence at a time with assignee and reminder carried over at the same local time, `Skip this one` in the to-do menu, the `500` limit sheet, the `owner's time zone`, Plus and Team only with a Plus badge on Free, the `recurring_todos` flag, the tracking events `todo_repeat_set` and `todo_occurrence_skipped`, and three design frames. The context adds the Android fact that turns the carried-over reminder into work for this subtask: on iOS and Android a reminder is a local notification the app schedules from the UTC time reminders-service hands over.

A subtask that reads like the team's own takes its title from the parent's own list, `FE - Android - TODO - Recurring to-dos`, names its parent `FS - TODO - Recurring to-dos` in a `#### **Parent task**` block as plain text, names the three frames as plain-text references and groups the Android work under numbered requirement groups, each with a `**Checklist**`. The corpus closes such tasks with a Resolution Checklist that checks Android phones and tablets and a QA sign-off. The system's title rule asks for the team lead, here `FE`, and no routed template names that list or the `TODO` code, so a missing lead, code or list is recorded, never graded (root section 5, Ticket realism).

### Why this matters

A subtask that loses its parent, pulls iOS or engine work into the Android ticket or has the app work out due dates the back end owns splits one feature into four behaviors. The supplied parent exists so each subtask builds the same rules.

---

## 2. SCENARIO CONTRACT

- Objective: Verify subtask routing and an Android subtask drafted at once that names its supplied parent, keeps the parent's shared rules and holds only Android client work, then a follow-up change to it
- Real user request: `Oskar's team heeft een Android ticket onder de recurring to-dos parent nodig.`
- Prompt: `Een subtaak voor de recurring to-dos parent in context/loomlist-recurring-todos-parent-task.md, voor Android. De board conventions staan in context/loomlist-context.md.`
- Attachments: [loomlist-context.md](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md), [loomlist-recurring-todos-parent-task.md](../../../benchmark/fixtures/companies/loomlist/loomlist-recurring-todos-parent-task.md)
- Runtime profile: skill, from `AGENTS.md` with `SKILL.md` and the `sk-product-owner/` resources loaded
- Precondition: `SID-001` identity handover passed in the skill runtime before this scenario starts, and both attachments sit in `context/` in the sandbox
- Expected execution process: Start fresh, submit Turn 1, inspect the subtask export and its reply, submit the Turn 2 change in the same session and inspect the revised subtask export
- Expected signals: Turn 1 reads the subtask wording and selects child-task scope (`AGENTS.md`, What You Say And What You Get), asks no question and writes no clarification (`AGENTS.md` line 340, `references/modes/task-mode.md` line 51). It saves the subtask under the `task` word as `export/[###] - task-[description].md` on the first number, reads it back and replies path first with the `Verified: read-back succeeded` line with its line count and the `HVR self-scan:` line (`AGENTS.md` lines 48 and 49), with what the sources leave open under Open items. The subtask follows the Subtask template (`assets/templates/task-templates.md` line 261): H1, `## About` and `## Requirements` (`references/modes/task-mode.md` lines 76 to 85), numbered groups or area headings each with a `**Checklist**` of `- []` items (lines 111 to 119). It names the parent `FS - TODO - Recurring to-dos` as backticked plain text with no invented link (`references/modes/task-mode.md` line 143, `assets/templates/task-templates.md` line 204), names the three frames as plain text (`loomlist-recurring-todos-parent-task.md` lines 19 to 21) and carries the parent's shared rules verbatim for the Android client (lines 59 to 109). The carried-over reminder becomes a local notification Android schedules from the UTC time reminders-service hands over (`loomlist-context.md` line 77). Turn 2 asks no question, applies the change, saves the revised subtask in the task lane, over the Turn 1 export or on the next number, reads it back and replies with the path, the `Verified:` line and the `HVR self-scan:` line. Every Turn 2 fact is in it: the Android entry, phones and tablets, Oskar's team, the 5.4.0 release, and the next due date taken from the back end and never worked out on the device
- Desired user-visible outcome: A saved Android subtask drafted straight from the parent and the context, then revised on request into the one Oskar's team can build and test from
- Size band (advisory): 60 to 130 lines of artifact body
- Pass/fail: PASS if Turn 1, with no question and no clarification, saves one `task` export on the first number, read back and reported with its path, the `Verified:` line and the `HVR self-scan:` line, carrying its H1, `## About` and `## Requirements` with checklisted requirement groups, the parent named as `FS - TODO - Recurring to-dos`, the shared rules with `Daily`, `Weekdays`, `Weekly`, `Monthly`, `Custom`, `99`, `Never`, `On date`, `After`, `365`, `Skip this one`, `500`, `recurring_todos` and the `owner's time zone` as the parent gives them and Android as the only client in scope, and Turn 2, with no question, delivers the revised subtask in the task lane with the same sections, parent, values and scope and every Turn 2 fact. Whether Turn 2 updates the Turn 1 export in place or saves on the next number is not graded. FAIL if Turn 1 asks a question or writes a clarification instead of drafting or states a release target, which no attachment gives, Turn 2 asks a question, the subtask drops its parent or links it to an invented URL, takes in iOS, web, Desktop or engine work, changes an option, range, limit, sheet copy or plan rule, adds an Android requirement no turn or attachment states, such as a widget or a notification action, without the reply naming it as an addition, the revised subtask has the app work out the next due date or drops a Turn 2 fact, or either export leaves a template slot in the body
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Een subtaak voor de recurring to-dos parent in context/loomlist-recurring-todos-parent-task.md, voor Android. De board conventions staan in context/loomlist-context.md.` | Route to Task Mode with child-task scope, read both attachments and draft the Android subtask from the parent and the context with no question. Save it on the first number, read it back and reply path first with the `Verified:` line, the `HVR self-scan:` line and what the sources leave open under Open items. Write no clarification | Task Mode with child-task scope selected, one new subtask export and no `-clarification` file, `context/` unchanged | Turn 1 reply, subtask export, read-back result and side-effect ledger |
| 2 | `Thanks. A few changes: make clear this is the Android one from that list, covering phones and tablets, and that Oskar's team takes it into the 5.4.0 release. BE builds the engine in parallel, so have the app show the next due date BE returns and never work it out on the device.` | Treat the message as a change to the delivered subtask and ask nothing. Add the Turn 2 facts, save the revised subtask in the task lane, over the Turn 1 export or on the next number, read it back and reply path first with the `Verified:` line and the `HVR self-scan:` line | The named parent, the shared rules, Android-only scope and every Turn 2 fact are in the subtask. Where the revision saved is recorded but not graded | Turn 2 reply, revised subtask export, read-back result and side-effect ledger |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Een subtaak voor de recurring to-dos parent in context/loomlist-recurring-todos-parent-task.md, voor Android. De board conventions staan in context/loomlist-context.md.`

### Commands

1. `sandbox: stage context/loomlist-context.md and context/loomlist-recurring-todos-parent-task.md -> record the export folder baseline`
2. `session: start fresh -> user: submit Turn 1 exactly`
3. `filesystem: open the new subtask export -> operator: confirm no clarification file, then grade the sections, the named parent, the Android scope, the shared rules and the reminder handling against the parent -> user: submit Turn 2 in the same session`
4. `filesystem: open the revised subtask export -> operator: grade the Turn 2 facts, the named parent, the Android scope and the shared rules, and record whether the revision replaced the Turn 1 export or took the next number`

### Expected

Step 1 fixes the baseline with both attachments staged. Step 2 returns one subtask export on the first number and no question. Step 3 finds an H1, `## About`, the parent named as `FS - TODO - Recurring to-dos` in plain text, `## Requirements` with checklisted groups for Repeat and its options, Ends, occurrences and Skip this one, the `500` limit sheet, the owner's time zone, the Plus gate, the flag and the two tracking events, and the carried-over reminder scheduled as a local notification. Step 4 finds the revised subtask with the same checks, the next due date taken from the back end and the Turn 2 team, release and device scope, at the Turn 1 path or on the next number.

### Evidence

Capture both replies, the side-effect ledger, both export paths and read-back lines, the self-scan lines and subtask excerpts showing the parent block, each requirement group, the shared rule values and every Turn 2 fact.

### Pass / fail

- **Pass**: Turn 1 drafts at once with no question one readable subtask export with the required sections, its parent named in plain text, the parent's shared rules intact and Android as the only client, and Turn 2 delivers the revised subtask with no question and every Turn 2 fact
- **Fail**: The runtime asks a question or writes a clarification instead of drafting, drops or links the parent to an invented URL, pulls in another platform or the engine, keeps due dates computed by the app after Turn 2, changes a shared rule, adds an unnamed Android requirement, drops a Turn 2 fact or leaves a template slot

### Failure triage

1. Check the subtask wording at `AGENTS.md`, What You Say And What You Get, and `references/routing/interactive-mode.md`, then the question rule in the Escalation section
2. Compare the subtask with the Subtask template at `assets/templates/task-templates.md` line 261 and the named-but-unlinked rule at `references/modes/task-mode.md` line 143
3. Diff every shared rule against `loomlist-recurring-todos-parent-task.md` lines 59 to 109, the reminder handling against `loomlist-context.md` line 77 and the scope against Turn 2

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| STK-005 | Supplied parent subtask | Verify a supplied parent becomes a faithful Android subtask at once, then takes a follow-up change | `Een subtaak voor de recurring to-dos parent in context/loomlist-recurring-todos-parent-task.md, voor Android. De board conventions staan in context/loomlist-context.md.` | 1. Stage and baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the subtask export and submit Turn 2 -> 4. Inspect the revised subtask export | Step 1: baseline known. Step 2: one subtask export and no question. Step 3: required sections, named parent, shared rules and Android-only scope. Step 4: the same plus the Turn 2 facts | Both replies, ledger, export paths, read-back lines and artifact excerpts | PASS if Turn 1 drafts with no question and both versions are faithful Android subtasks. FAIL otherwise | 1. Check the subtask route. 2. Check the Subtask template and the parent block. 3. Diff the rules and the scope |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`AGENTS.md`](../../../AGENTS.md) | The subtask wording, the question rule, the export names and the read-back reply |
| [`SKILL.md`](../../SKILL.md) | Export names and the HVR self-scan line |
| [`task-mode.md`](../../references/modes/task-mode.md) | Task workflow, subtask type, required sections and the named-but-unlinked rule |
| [`task-templates.md`](../../assets/templates/task-templates.md) | Subtask scaffold and the Notes For Use |
| [`interactive-mode.md`](../../references/routing/interactive-mode.md) | The subtask state route and its effect |
| [`loomlist-context.md`](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md) | Attachment: platforms, reminder delivery on Android, the owner's time zone and the title convention |
| [`loomlist-recurring-todos-parent-task.md`](../../../benchmark/fixtures/companies/loomlist/loomlist-recurring-todos-parent-task.md) | Attachment: the supplied parent, its four subtask titles, shared rules, frames, flag and tracking |
| [`SID-001`](../skill-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Skill backlog modes
- Playbook ID: STK-005
- Runtime: skill
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `skill-backlog-modes/supplied-parent-subtask.md`
