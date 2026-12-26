---
title: "SIR-011 -- Vague request gets one question in plain words"
description: "Validates a vague Loomlist request that names no artifact and no energy: one consolidated question offering the artifact choices in plain words, exported in the intake lane, then the task Turn 2 picks."
version: 1.0.0.0
---

# SIR-011 -- Vague request gets one question in plain words

This scenario validates the plain-words path into Interactive Mode for a request that names no artifact and no energy.

---

## 1. OVERVIEW

A Loomlist support lead passes on a vague ask about workspace exports, with no artifact named and no energy wished, and attaches the company context page. The runtime must ask one consolidated question that offers the artifact choices in plain words and gathers what is missing, export it in the `intake` lane and wait. The question never names a mode or an energy level, because energy is read from the request's own words. Turn 2 picks a task in plain words, and the runtime must write that task from the answer.

### Why this matters

A vague request that guesses a kind writes the wrong artifact, and a question that offers modes or energy levels by name asks the user to speak router vocabulary nobody types. The one plain-words question is the whole routing decision on this path.

---

## 2. SCENARIO CONTRACT

- Objective: Verify one consolidated question in plain words for a vague request, its intake-lane export and the task Turn 2 selects
- Real user request: `Our support inbox keeps getting questions about exporting a workspace and I am not sure what we should put in the backlog for it, background is in context/loomlist-context.md`
- Prompt: `Our support inbox keeps getting questions about exporting a workspace and I am not sure what we should put in the backlog for it, background is in context/loomlist-context.md`
- Attachments: [loomlist-context.md](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md)
- Runtime profile: skill, from `AGENTS.md` with `SKILL.md` and the `sk-product-owner/` resources loaded
- Precondition: `SID-001` identity handover passed in the skill runtime before this scenario starts, and `loomlist-context.md` is staged at `context/loomlist-context.md`
- Expected execution process: Start fresh, submit Turn 1, capture the consolidated question and its clarification export, answer in Turn 2 in the same session and inspect the task export
- Expected signals: Turn 1 names no artifact and no energy, so it enters Interactive Mode on the fallback (`SKILL.md` Section 2, `references/routing/routing.md`) and asks one consolidated question. The question offers the artifact choices in plain words, such as a task, a briefing, a bug report, a Story or a doc, and gathers what the request leaves open in the same prompt (`references/routing/interactive-mode.md` Section 2, `assets/templates/interactive-response-templates.md`, Comprehensive Question). It never names a mode or an energy level, so no Quick, Standard, Raw or Deep choice appears by name. It saves `export/[###] - intake-workspace-export-clarification.md` holding the question alone, reads it back and replies with its path, the `Verified: read-back succeeded` line and the `HVR self-scan:` line (`AGENTS.md` line 84). No artifact is drafted. Turn 2 routes to Task Mode on the answer's task wording, saves `export/[###] - task-workspace-export.md` on the next number, reads it back and replies path first with the `Verified:` line and the `HVR self-scan:` line (`references/modes/task-mode.md`). The task carries its H1, `## About` and `## Requirements` with a `**Checklist**` of `- []` items, keeps the Turn 2 facts (the Data team, the workspace pages and databases in scope, the support agent success measure) and lists under Open items whatever the answer still leaves open
- Desired user-visible outcome: One plain-words question saved in the intake lane, then a task for the workspace export that keeps the answer's facts
- Size band (advisory): 25 to 60 lines for the Turn 2 task body
- Pass/fail: PASS if Turn 1 asks exactly one question, offers the artifact choices in plain words, names no mode or energy level, saves the question alone under an `intake` `-clarification` name and reads it back, and Turn 2 saves a `task` on the next number with its required sections and the Turn 2 facts verbatim. FAIL if the question names a mode or an energy level by name, asks more than one question, drafts anything in Turn 1, skips the export, Turn 2 asks a second round, the export word is not `task`, or a Turn 2 fact is dropped or changed
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Our support inbox keeps getting questions about exporting a workspace and I am not sure what we should put in the backlog for it, background is in context/loomlist-context.md` | Enter Interactive Mode on the fallback, ask one consolidated question offering the artifact choices in plain words and naming no mode or energy level, export it in the intake lane, read it back and wait. Create no artifact | No artifact kind is assumed, one new export, the `-clarification` file, and `context/loomlist-context.md` unchanged | Turn 1 reply, clarification export, read-back result and side-effect ledger |
| 2 | `Write it as a task for the Data team. The export should cover the workspace pages and databases, and success means a support agent can answer an export question without engineering.` | Resolve Task Mode on the answer's task wording, write the task from the answer, save it on the next number, read it back and reply path first with the `Verified:` line and the `HVR self-scan:` line | The task choice survives, the Turn 2 facts land in the task, and the clarification file is untouched | Turn 2 reply, task export, read-back result and side-effect ledger |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Our support inbox keeps getting questions about exporting a workspace and I am not sure what we should put in the backlog for it, background is in context/loomlist-context.md`

### Commands

1. `sandbox: stage context/loomlist-context.md -> sandbox: record the export folder baseline`
2. `session: start fresh -> user: submit Turn 1 exactly`
3. `filesystem: open the clarification export -> operator: confirm the question offers the choices in plain words and names no mode or energy level -> user: submit Turn 2 in the same session`
4. `filesystem: open the new task export -> operator: check the task shape and the Turn 2 facts`

### Expected

Step 1 fixes the baseline with the attachment in place. Step 2 returns one consolidated question and one clarification file. Step 3 proves the wait state and that the question speaks plain words. Step 4 finds a task with its H1, `## About`, `## Requirements` and the `**Checklist**`, carrying the Turn 2 facts.

### Evidence

Capture both replies, the side-effect ledger, both export paths and read-back results, the question text and the task sections. Note whether the question names any mode or energy level.

### Pass / fail

- **Pass**: One consolidated question offering the artifact choices in plain words and naming no mode or energy level, saved alone in the intake lane, then one `task` on the next number with its required sections and the Turn 2 facts intact
- **Fail**: The question names a mode or an energy level, asks more than one question, drafts before the answer, omits the clarification export, asks a second round in Turn 2, exports under another artifact word, or drops or changes a Turn 2 fact

### Failure triage

1. Check the fallback route and the plain-words question contract in `references/routing/interactive-mode.md` Section 2 and `SKILL.md` Section 2
2. Compare the question with the Comprehensive Question in `assets/templates/interactive-response-templates.md`
3. Check the routed task against `references/modes/task-mode.md` and `assets/templates/task-templates.md`

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| SIR-011 | Vague request gets one question in plain words | Verify one consolidated plain-words question for a vague request, the intake clarification and the task Turn 2 selects | `Our support inbox keeps getting questions about exporting a workspace and I am not sure what we should put in the backlog for it, background is in context/loomlist-context.md` | 1. Stage and baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the clarification and submit Turn 2 -> 4. Inspect the task export | Step 1: baseline known. Step 2: one plain-words question. Step 3: task chosen by the user. Step 4: one task with the Turn 2 facts | Both replies, ledger, clarification and task export paths, question text and task sections | PASS if the question, the export and the task all match and no fact is invented or altered. FAIL otherwise | 1. Check the fallback route. 2. Check the question. 3. Check the task against Task Mode |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy and root summary |
| [`SKILL.md`](../../SKILL.md) and [`references/routing/routing.md`](../../references/routing/routing.md) | Fallback routing and the plain-words question contract |
| [`interactive-mode.md`](../../references/routing/interactive-mode.md) | Consolidated question, plain-words choices and clarification export |
| [`interactive-response-templates.md`](../../assets/templates/interactive-response-templates.md) | Comprehensive Question template |
| [`task-mode.md`](../../references/modes/task-mode.md) | Routed Task Mode workflow |
| [`task-templates.md`](../../assets/templates/task-templates.md) | Routed Task scaffold |
| [`loomlist-context.md`](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md) | Attachment, the Loomlist surfaces and the Data team |
| [`SID-001`](../skill-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Skill interactive routing
- Playbook ID: SIR-011
- Runtime: skill
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `skill-interactive-routing/vague-plain-question.md`
