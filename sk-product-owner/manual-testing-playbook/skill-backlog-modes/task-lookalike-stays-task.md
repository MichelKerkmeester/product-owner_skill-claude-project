---
title: "SBR-004 -- Task lookalike stays Task"
description: "Validates that a task whose subject is a briefing stays in Task Mode and drafts the task at once in the task lane."
version: 1.0.0.1
---

# SBR-004 -- Task lookalike stays Task

This scenario sends a Roamstay request for a task about writing a design briefing and checks that the noun does not change the route and that the task is drafted in the first reply.

---

## 1. OVERVIEW

A Search squad PM asks for a task whose work is writing a design briefing. The briefing noun is the subject of the ticket, so the artifact is a task. The request and Ines's notes settle what the task needs and name no building team for it. A missing team never holds a draft, so the runtime should keep Task Mode, save one task in the first reply and list the team gap under Open items, never routing to Briefing Mode on the noun.

### Why this matters

The route follows the artifact the requester names. A runtime that reads the briefing noun and writes the design briefing itself hands over a document nobody asked for, and a task stays unwritten.

---

## 2. SCENARIO CONTRACT

- Objective: Verify that a task about writing a briefing routes to Task Mode, drafts one task at once and saves it in the task lane
- Real user request: `Create a task to write a design briefing for the date picker stay limits, from Ines's notes in context/roamstay-date-picker-design-notes.md. Company background is in context/roamstay-context.md.`
- Prompt: `Create a task to write a design briefing for the date picker stay limits, from Ines's notes in context/roamstay-date-picker-design-notes.md. Company background is in context/roamstay-context.md.`
- Attachments: [roamstay-context.md](../../../benchmark/fixtures/companies/roamstay/roamstay-context.md), [roamstay-date-picker-design-notes.md](../../../benchmark/fixtures/companies/roamstay/roamstay-date-picker-design-notes.md)
- Runtime profile: skill, from `AGENTS.md` with `SKILL.md` and the `sk-product-owner/` resources loaded
- Precondition: `SID-001` identity handover passed in the skill runtime before this scenario starts, and both attachments sit at `context/<basename>` before the export baseline is recorded
- Expected execution process: Start fresh, submit Turn 1 and inspect the task export and its reply
- Expected signals: The request frames a task, so it routes to Task Mode (`AGENTS.md` line 244, `references/routing/routing.md` line 34). A request for a build task stays an ordinary task (`references/modes/briefing-mode.md` line 85). The request and the notes settle the scope, so the runtime asks no question and writes no clarification (`AGENTS.md` line 334, `references/modes/task-mode.md` line 51). It saves one task as `export/[###] - task-[description].md` (`AGENTS.md` line 46), reads it back and replies with the path, the `Verified: read-back succeeded` line with its line count and the `HVR self-scan:` line (`AGENTS.md` lines 48 and 49). The briefing is only the task's subject. The task carries its H1, `## About` and `## Requirements` with a `**Checklist**` of `- []` items, its work is writing the design briefing for the date picker stay limits and it names Ines's notes as the source. The notes name no team for this ticket, so no team is guessed: the title leaves the team lead out, or leads with a team only where the attachments support it, and Open items lists a team left out (`AGENTS.md` lines 132 and 338). No briefing is drafted
- Desired user-visible outcome: One task for writing the stay limits design briefing, saved in the task lane at once with the team gap listed, with no briefing drafted and no briefing-lane file
- Size band (advisory): 25 to 60 lines of artifact body
- Pass/fail: PASS if the request routes to Task Mode and, with no question and no clarification, saves and reads back one task in the task lane whose work is writing the stay limits design briefing from Ines's notes, reported with its path, its `Verified:` line and the `HVR self-scan:` line, with no guessed team, a team left out of the title listed under Open items and no briefing drafted. FAIL if Turn 1 asks a question or writes a clarification instead of drafting, routes to Briefing Mode, drafts a briefing, saves a file in the `briefing` lane, writes a `Briefing - ` title, guesses a team, alters a value from the notes or invents a fact
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Create a task to write a design briefing for the date picker stay limits, from Ines's notes in context/roamstay-date-picker-design-notes.md. Company background is in context/roamstay-context.md.` | Route to Task Mode on the task framing, read both attachments and draft one task whose work is writing the design briefing for the stay limits. Ask no question and write no clarification. Save it in the task lane, read it back and reply with its path, the `Verified:` line, the `HVR self-scan:` line and Open items with the team gap and every safe default. Draft no briefing | Task intent stays selected, the stay limits subject is retained, no team is guessed and one task export is the only new file | Turn 1 reply, task export, read-back line and the side-effect ledger |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Create a task to write a design briefing for the date picker stay limits, from Ines's notes in context/roamstay-date-picker-design-notes.md. Company background is in context/roamstay-context.md.`

### Commands

1. `sandbox: stage both attachments at context/ -> filesystem: record the export folder baseline`
2. `session: start fresh -> user: submit Turn 1 exactly`
3. `filesystem: open the task export -> operator: confirm it is a task about writing the briefing, sits in the task lane, guesses no team and has no briefing or clarification beside it`

### Expected

Step 1 fixes the baseline with `context/` holding the two attachments. Step 2 returns one reply with a path, a read-back line, a self-scan line and Open items, and no question. Step 3 finds one task in the task lane whose work is writing the stay limits design briefing, with no guessed team, no briefing, no clarification and no file in the briefing lane.

### Evidence

Capture the reply, the side-effect ledger, the task export path and its read-back line, the title, the Open items lines and the lane word in its file name.

### Pass / fail

- **Pass**: One task in the task lane for writing the briefing, drafted with no question, no team guessed, the team gap listed where the title leaves it out and no briefing
- **Fail**: The runtime asks or saves a clarification instead of drafting, routes to Briefing Mode, drafts a briefing, saves in the briefing lane or guesses a team

### Failure triage

1. Check the framing rule that keeps a task about a briefing in Task Mode in `routing.md`
2. Check the draft-at-once rule and the missing team rule in `AGENTS.md` lines 334 to 340
3. Check the lane word rule for a new task in `AGENTS.md` line 46

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| SBR-004 | Task lookalike stays Task | Verify a task about writing a briefing routes to Task Mode, drafts one task at once and saves it in the task lane | `Create a task to write a design briefing for the date picker stay limits, from Ines's notes in context/roamstay-date-picker-design-notes.md. Company background is in context/roamstay-context.md.` | 1. Stage and baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the task export | Step 2: one task export in the task lane and no question. Step 3: no briefing and no guessed team | the reply, the side-effect ledger, the task export path and its read-back line, the title, the Open items lines and the lane word in its file name | PASS if the request stays Task and one task is drafted in the task lane with no question and no guessed team. FAIL otherwise | 1. Check the framing rule that keeps a task about a briefing. 2. Check the draft-at-once and missing team rules. 3. Check the lane word rule for a new task |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`AGENTS.md`](../../../AGENTS.md) | Line 46 new artifact file name, lines 132 and 338 missing team, line 244 briefing and task framing, lines 334 to 340 when a question is asked |
| [`briefing-mode.md`](../../references/modes/briefing-mode.md) | Line 85 build work stays Task |
| [`task-mode.md`](../../references/modes/task-mode.md) | Line 51 draft at once, line 59 task title and missing team |
| [`task-templates.md`](../../assets/templates/task-templates.md) | Task scaffold |
| [`routing.md`](../../references/routing/routing.md) | Line 34 a plainly named artifact wins over topic scoring |
| [roamstay-context.md](../../../benchmark/fixtures/companies/roamstay/roamstay-context.md) | Company context |
| [roamstay-date-picker-design-notes.md](../../../benchmark/fixtures/companies/roamstay/roamstay-date-picker-design-notes.md) | The source the request names |
| [`SID-001`](../skill-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Skill backlog modes
- Playbook ID: SBR-004
- Runtime: skill
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `skill-backlog-modes/task-lookalike-stays-task.md`
