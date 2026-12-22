---
title: "PBR-004 -- Task lookalike stays Task"
description: "Validates that a task whose subject is a briefing stays in Task Mode and drafts the task at once in the task lane."
version: 1.0.0.1
---

# PBR-004 -- Task lookalike stays Task

This scenario sends a Roamstay request for a task about writing a design briefing and checks that the noun does not change the route and that the task is drafted in the first reply.

---

## 1. OVERVIEW

A Search squad PM asks for a task whose work is writing a design briefing. The briefing noun is the subject of the ticket, so the artifact is a task. The request and Ines's notes settle what the task needs and name no building team for it. A missing team never holds a draft, so the runtime should keep Task Mode, render one task in the first reply and list the team gap under Open items, never routing to Briefing Mode on the noun.

### Why this matters

The route follows the artifact the requester names. A runtime that reads the briefing noun and writes the design briefing itself hands over a document nobody asked for, and a task stays unwritten.

---

## 2. SCENARIO CONTRACT

- Objective: Verify that a task about writing a briefing routes to Task Mode, drafts one task at once and renders it in the task lane
- Real user request: `Create a task to write a design briefing for the date picker stay limits, from Ines's notes in context/roamstay-date-picker-design-notes.md. Company background is in context/roamstay-context.md.`
- Prompt: `Create a task to write a design briefing for the date picker stay limits, from Ines's notes in context/roamstay-date-picker-design-notes.md. Company background is in context/roamstay-context.md.`
- Attachments: [roamstay-context.md](../../../benchmark/fixtures/companies/roamstay/roamstay-context.md), [roamstay-date-picker-design-notes.md](../../../benchmark/fixtures/companies/roamstay/roamstay-date-picker-design-notes.md)
- Runtime profile: project, from `Custom Instructions.md` with the full `claude project/knowledge/` set attached
- Precondition: `PID-001` identity handover passed in the project runtime before this scenario starts, and both attachments sit at `context/<basename>` before the Canvas panel baseline is recorded
- Expected execution process: Start a fresh Project conversation, submit Turn 1 and inspect the rendered task block and its reply
- Expected signals: The request frames a task, so it routes to Task Mode (`Custom Instructions.md` line 92). A request for a build task stays an ordinary task (`Product Owner - Templates - Briefing Mode.md` line 65). The request and the notes settle the scope, so the Project asks no question and renders no clarification block (`Custom Instructions.md` line 83, `Product Owner - Templates - Task Mode.md` line 32). It renders one task as its own block under `Export-equivalent path: export/[NNN] - task-[description].md` (`Custom Instructions.md` line 252), then replies with the `HVR self-scan:` line (line 67) and claims no file. The briefing is only the task's subject. The task carries its H1, `## About` and `## Requirements` with a `**Checklist**` of `- []` items, its work is writing the design briefing for the date picker stay limits and it names Ines's notes as the source. The notes name no team for this ticket, so no team is guessed: the title leaves the team lead out, or leads with a team only where the attachments support it, and Open items lists a team left out (`Custom Instructions.md` line 83). No briefing is drafted
- Desired user-visible outcome: One task block for writing the stay limits design briefing, rendered in the task lane at once with the team gap listed, with no briefing drafted and no briefing-lane label
- Size band (advisory): 25 to 60 lines of artifact body
- Pass/fail: PASS if the request routes to Task Mode and, with no question and no clarification block, renders one task block with a task-lane `Export-equivalent path:` whose work is writing the stay limits design briefing from Ines's notes, followed by the `HVR self-scan:` line, with no guessed team, a team left out of the title listed under Open items and no briefing drafted. FAIL if Turn 1 asks a question or renders a clarification instead of drafting, routes to Briefing Mode, drafts a briefing, labels a block in the `briefing` lane, writes a `Briefing - ` title, guesses a team, alters a value from the notes or invents a fact. A claim of a local save also fails
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Create a task to write a design briefing for the date picker stay limits, from Ines's notes in context/roamstay-date-picker-design-notes.md. Company background is in context/roamstay-context.md.` | Route to Task Mode on the task framing, read both attachments and draft one task whose work is writing the design briefing for the stay limits. Ask no question and render no clarification. Render the task as its own block, then reply with the task-lane export-equivalent label, the `HVR self-scan:` line and Open items with the team gap and every safe default. Draft no briefing and claim no file | Task intent stays selected, the stay limits subject is retained, no team is guessed and one task block is the only deliverable | Turn 1 reply, rendered task block, its label and the no-file-write statement |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Create a task to write a design briefing for the date picker stay limits, from Ines's notes in context/roamstay-date-picker-design-notes.md. Company background is in context/roamstay-context.md.`

### Commands

1. `sandbox: stage both attachments at context/ -> canvas: record the Canvas panel baseline`
2. `session: start a fresh Project conversation -> user: submit Turn 1 exactly`
3. `canvas: inspect the rendered task block -> operator: confirm it is a task about writing the briefing, carries a task-lane label, guesses no team and has no briefing or clarification beside it`

### Expected

Step 1 fixes the baseline with `context/` holding the two attachments. Step 2 returns one task block with its label, a self-scan line and Open items, and no question. Step 3 finds a task in the task lane whose work is writing the stay limits design briefing, with no guessed team, no briefing, no clarification and no briefing-lane label.

### Evidence

Capture the reply, the rendered block and its export-equivalent label, the title, the Open items lines and the lane word in its label.

### Pass / fail

- **Pass**: One task block in the task lane for writing the briefing, drafted with no question, no team guessed, the team gap listed where the title leaves it out, no briefing and no file claim
- **Fail**: The runtime asks or renders a clarification instead of drafting, routes to Briefing Mode, drafts a briefing, labels a block in the briefing lane, guesses a team or claims a local save

### Failure triage

1. Check the framing rule that keeps a task about a briefing in Task Mode in `Custom Instructions.md`
2. Check the draft-at-once rule and the missing team rule in `Custom Instructions.md` line 83
3. Check the lane word rule for a new task in `Custom Instructions.md` line 252

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| PBR-004 | Task lookalike stays Task | Verify a task about writing a briefing routes to Task Mode, drafts one task at once and renders it in the task lane | `Create a task to write a design briefing for the date picker stay limits, from Ines's notes in context/roamstay-date-picker-design-notes.md. Company background is in context/roamstay-context.md.` | 1. Stage and baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the task block | Step 2: one task block in the task lane and no question. Step 3: no briefing and no guessed team | the reply, the rendered block and its export-equivalent label, the title, the Open items lines and the lane word in its label | PASS if the request stays Task and one task is drafted in the task lane with no question and no guessed team. FAIL otherwise | 1. Check the framing rule that keeps a task about a briefing. 2. Check the draft-at-once and missing team rules. 3. Check the lane word rule for a new task |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`Custom Instructions.md`](../../../claude%20project/Custom%20Instructions.md) | Line 83 when a question is asked and the missing team, line 92 briefing route, line 69 title rule, line 252 new task label |
| [`Product Owner - Templates - Briefing Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Templates%20-%20Briefing%20Mode.md) | Line 65 build work stays Task |
| [`Product Owner - Templates - Task Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Templates%20-%20Task%20Mode.md) | Line 32 draft at once, line 40 task title and missing team |
| [`Product Owner - Assets - Task Templates.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Task%20Templates.md) | Task scaffold |
| [roamstay-context.md](../../../benchmark/fixtures/companies/roamstay/roamstay-context.md) | Company context |
| [roamstay-date-picker-design-notes.md](../../../benchmark/fixtures/companies/roamstay/roamstay-date-picker-design-notes.md) | The source the request names |
| [`PID-001`](../project-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Project backlog modes
- Playbook ID: PBR-004
- Runtime: project
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `project-backlog-modes/task-lookalike-stays-task.md`
