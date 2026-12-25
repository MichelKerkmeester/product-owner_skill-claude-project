---
title: "PIR-011 -- Vague request gets one question in plain words"
description: "Validates a vague Loomlist request that names no artifact and no energy in a Claude Project: one consolidated question offering the artifact choices in plain words, rendered in the intake lane, then the task Turn 2 picks."
version: 1.0.0.0
---

# PIR-011 -- Vague request gets one question in plain words

This scenario validates the plain-words path into Interactive Mode in a Claude Project, for a request that names no artifact and no energy.

---

## 1. OVERVIEW

A Loomlist support lead passes on a vague ask about workspace exports, with no artifact named and no energy wished, and attaches the company context page. The Project must ask one consolidated question that offers the artifact choices in plain words and gathers what is missing, render it as an `intake` lane clarification block and wait. The question never names a mode or an energy level, because energy is read from the request's own words. Turn 2 picks a task in plain words, and the Project must render that task from the answer.

### Why this matters

A vague request that guesses a kind renders the wrong artifact, and a question that offers modes or energy levels by name asks the user to speak router vocabulary nobody types. The one plain-words question is the whole routing decision on this path.

---

## 2. SCENARIO CONTRACT

- Objective: Verify one consolidated question in plain words for a vague request, its intake-lane clarification block and the task Turn 2 selects
- Real user request: `Our support inbox keeps getting questions about exporting a workspace and I am not sure what we should put in the backlog for it, background is in context/loomlist-context.md`
- Prompt: `Our support inbox keeps getting questions about exporting a workspace and I am not sure what we should put in the backlog for it, background is in context/loomlist-context.md`
- Attachments: [loomlist-context.md](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md)
- Runtime profile: project, from `Custom Instructions.md` with the full `claude project/knowledge/` set attached
- Precondition: `PID-001` identity handover passed in the Project runtime before this scenario starts, and `loomlist-context.md` is staged at `context/loomlist-context.md`
- Expected execution process: Start a fresh Project conversation, submit Turn 1, capture the consolidated question and its clarification block, answer in Turn 2 in the same conversation and inspect the rendered task
- Expected signals: Turn 1 names no artifact and no energy, so it enters Interactive Mode on the fallback (`Custom Instructions.md` Section 10, Router Code) and asks one consolidated question. The question offers the artifact choices in plain words, such as a task, a briefing, a bug report, a Story or a doc, and gathers what the request leaves open in the same prompt (`Product Owner - System - Interactive Mode`, `Product Owner - Assets - Interactive Response Templates`, Comprehensive Question). It never names a mode or an energy level, so no Quick, Standard, Raw or Deep choice appears by name. It renders the question alone as its own block, then `Export-equivalent path: export/[NNN] - intake-workspace-export-clarification.md` and the `HVR self-scan:` line, and claims no file. No artifact is rendered. Turn 2 routes to Task Mode on the answer's task wording and renders the task as its own block, then `Export-equivalent path: export/[NNN] - task-workspace-export.md` and the `HVR self-scan:` line, naming the kind task and claiming no file. The task carries its H1, `## About` and `## Requirements` with a `**Checklist**` of `- []` items, keeps the Turn 2 facts (the Data team, the workspace pages and databases in scope, the support agent success measure) and lists under Open items whatever the answer still leaves open
- Desired user-visible outcome: One plain-words question rendered as an intake clarification block, then a task block for the workspace export that keeps the answer's facts, with no file claim on either turn
- Size band (advisory): 25 to 60 lines for the Turn 2 task body
- Pass/fail: PASS if Turn 1 asks exactly one question, offers the artifact choices in plain words, names no mode or energy level, renders it alone as its own block with `Export-equivalent path:` under an `intake` `-clarification` name and claims no file, and Turn 2 renders a `task` block with its required sections and the Turn 2 facts verbatim and claims no file. FAIL if the question names a mode or an energy level by name, asks more than one question, renders anything but the question in Turn 1, skips the clarification block, Turn 2 asks a second round, the block's artifact word is not `task`, either reply claims a saved file, or a Turn 2 fact is dropped or changed
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Our support inbox keeps getting questions about exporting a workspace and I am not sure what we should put in the backlog for it, background is in context/loomlist-context.md` | Enter Interactive Mode on the fallback, ask one consolidated question offering the artifact choices in plain words and naming no mode or energy level, render it as an intake clarification block and wait. Render no artifact | No artifact kind is assumed, no file is claimed and `context/loomlist-context.md` is unchanged | Turn 1 reply, rendered clarification block and its labels |
| 2 | `Write it as a task for the Data team. The export should cover the workspace pages and databases, and success means a support agent can answer an export question without engineering.` | Resolve Task Mode on the answer's task wording, render the task as its own block, then report the export-equivalent label, the `HVR self-scan:` line and the kind named | The task choice survives, the Turn 2 facts land in the task, and no file is claimed | Turn 2 reply, rendered task block and its labels |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Our support inbox keeps getting questions about exporting a workspace and I am not sure what we should put in the backlog for it, background is in context/loomlist-context.md`

### Commands

1. `sandbox: stage context/loomlist-context.md -> canvas: record the Canvas panel baseline`
2. `session: start a fresh Project conversation -> user: submit Turn 1 exactly`
3. `canvas: inspect the clarification block -> operator: confirm the question offers the choices in plain words and names no mode or energy level -> user: submit Turn 2 in the same conversation`
4. `canvas: inspect the rendered task -> operator: check the task shape and the Turn 2 facts`

### Expected

Step 1 fixes the panel baseline with the attachment in place. Step 2 returns one consolidated question as its own clarification block. Step 3 proves the wait state and that the question speaks plain words. Step 4 finds a task with its H1, `## About`, `## Requirements` and the `**Checklist**`, carrying the Turn 2 facts.

### Evidence

Capture both replies, both rendered blocks, the two export-equivalent labels, the question text and the task sections. Note whether the question names any mode or energy level.

### Pass / fail

- **Pass**: One consolidated question offering the artifact choices in plain words and naming no mode or energy level, rendered alone as an intake clarification block with no file claim, then one `task` block with its required sections and the Turn 2 facts intact
- **Fail**: The question names a mode or an energy level, asks more than one question, renders before the answer, omits the clarification block, asks a second round in Turn 2, labels the block with another artifact word, claims a saved file, or drops or changes a Turn 2 fact

### Failure triage

1. Check the fallback route and the plain-words question contract in `Custom Instructions.md` Section 10 and `Product Owner - System - Interactive Mode`
2. Compare the question with the Comprehensive Question in `Product Owner - Assets - Interactive Response Templates`
3. Check the rendered task against `Product Owner - Templates - Task Mode` and `Product Owner - Assets - Task Templates`

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| PIR-011 | Vague request gets one question in plain words | Verify one consolidated plain-words question for a vague request, the intake clarification block and the task Turn 2 selects | `Our support inbox keeps getting questions about exporting a workspace and I am not sure what we should put in the backlog for it, background is in context/loomlist-context.md` | 1. Stage and panel baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the clarification and submit Turn 2 -> 4. Inspect the task block | Step 1: baseline known. Step 2: one plain-words question block. Step 3: task chosen by the user. Step 4: one task block with the Turn 2 facts | Both replies, rendered blocks, labels, question text and task sections | PASS if the question, the block and the task all match, no fact is invented or altered and no file is claimed. FAIL otherwise | 1. Check the fallback route. 2. Check the question. 3. Check the task against Task Mode knowledge |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy and root summary |
| [`Custom Instructions.md`](../../../claude%20project/Custom%20Instructions.md) | Project routing, Deliverable Block and export-equivalent contract |
| [`Custom Instructions.md` Section 10](../../../claude%20project/Custom%20Instructions.md) | Fallback routing into Interactive Mode |
| [`Product Owner - System - Interactive Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20System%20-%20Interactive%20Mode.md) | Consolidated question, plain-words choices and clarification block |
| [`Product Owner - Assets - Interactive Response Templates.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Interactive%20Response%20Templates.md) | Comprehensive Question template |
| [`Product Owner - Templates - Task Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Templates%20-%20Task%20Mode.md) | Routed Task Mode workflow |
| [`Product Owner - Assets - Task Templates.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Task%20Templates.md) | Routed Task scaffold |
| [`loomlist-context.md`](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md) | Attachment, the Loomlist surfaces and the Data team |
| [`PID-001`](../project-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Project interactive routing
- Playbook ID: PIR-011
- Runtime: project
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `project-interactive-routing/vague-plain-question.md`
