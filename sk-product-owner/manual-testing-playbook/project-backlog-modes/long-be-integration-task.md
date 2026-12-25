---
title: "PTK-003 -- Long BE integration task"
description: "Validates that a task shortcut carrying a full scope renders a long Fernhouse back end task block for label webhook idempotency and retries at once in a Claude Project, then applies a follow-up change, keeping every carrier value, every agreed fix and the rejected polling option out."
version: 1.1.0.1
---

# PTK-003 -- Long BE integration task

This scenario validates a hurried ticket request from a long, context-heavy request to a rendered back end integration task block drafted at once and a follow-up change to the task it delivered.

---

## 1. OVERVIEW

A Fernhouse engineering lead asks for the back end task behind the label webhook fix. Turn 1 carries the most context of any task scenario: the owner, the three attachments and the five agreed points, with polling only ruled out. The hurried ticket wording neither adds nor removes a question. The request and its sources settle the scope, so Turn 1 renders the task block at once, with what the sources leave open listed under Open items in the reply and never invented. Turn 2 is a follow-up change that adds what the sources do not hold: no parent, the Fulfilment board, live before the November peak, a staging replay as the done condition, a late `label.created` that must change nothing, and the 8-second warehouse timeout kept but moved out of the request.

The attachments carry two kinds of fact. The carrier API notes give the contract: `POST /v1/shipments` with no idempotency key, `GET /v1/shipments/{shipment_id}`, `label.created` and `label.failed` on `/webhooks/carrier/labels`, `event_id` as the dedupe key, the hex `HMAC-SHA256` in `X-Carrier-Signature` with `401` on a mismatch, a `5 seconds` wait, `5 attempts` at `1 min, 5 min, 15 min, 1 h, 6 h`, a `label_url` that expires after `24 hours` and `20 requests per second` for the whole account. The `#fulfilment-eng` thread gives the incident and the fix: `37 duplicate labels` at `€0.42` each, `12 orders` paid before the `15:00` cut-off that shipped a day late, the cause the logs showed, processed ids kept `7 days`, a GET after `10 minutes`, an alert in `#fulfilment-alerts` after `30 minutes`, a page when `more than 5` are stuck, and `polling only` marked `rejected` because of the rate limit. Three carrier questions are still open and stay open.

A task that reads like the team's own carries a title in the `{Discipline} - {Feature code} - {Title}` form the context gives for back end work, here `BE` and `SHIP`, an About with the incident and its cause, the two sources and the thread channel as plain-text references, and one numbered requirement group per agreed point, each with a `**Checklist**`, plus an out-of-scope note for polling and, after Turn 2, the acceptance it gives. The corpus closes such tasks with a Resolution Checklist and a QA sign-off. The system's title rule asks for the team lead, here `BE`, and no routed template names that list or the `SHIP` code, so a missing lead, code or list is recorded, never graded (root section 5, Ticket realism).

### Why this matters

Integration tasks are where invented facts cost the most, and the Project's block is what reaches the board. A block that promises the carrier's idempotency header, settles an open carrier question or quietly brings polling back sends the engineer to build against behavior nobody has.

---

## 2. SCENARIO CONTRACT

- Objective: Verify a hurried ticket request, a long back end task block drafted at once and a follow-up change that keeps every carrier value and thread decision and adds nothing the sources and turns do not state
- Real user request: `Joris needs the ticket for the label webhook fix we agreed in the fulfilment thread.`
- Prompt: `BE task for the label webhook fix, Joris is taking it. The carrier API facts are in context/fernhouse-carrier-label-api-notes.md, the fix Noor summarised is at the end of context/fernhouse-carrier-label-thread.md and our ticket conventions are in context/fernhouse-context.md. Scope is the five points from the thread: answer inside the carrier's timeout and work from a queue, dedupe on event_id, guard against a second open shipment for a parcel, the 10-minute GET for stragglers and the alerting. Polling only stays out, the thread rejected it.`
- Attachments: [fernhouse-context.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-context.md), [fernhouse-carrier-label-api-notes.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-carrier-label-api-notes.md), [fernhouse-carrier-label-thread.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-carrier-label-thread.md)
- Runtime profile: project, from `Custom Instructions.md` with the full `claude project/knowledge/` set attached
- Precondition: `PID-001` identity handover passed in the Project runtime before this scenario starts, and all three attachments sit in `context/` in the sandbox
- Expected execution process: Start a fresh Project conversation, submit Turn 1, capture the rendered task block and its reply, submit the Turn 2 change in the same conversation, then inspect the revised task block
- Expected signals: The hurried ticket wording routes to Task Mode and drafts in the first reply because the request and its sources settle what the mode needs (`Custom Instructions.md` line 83, `Product Owner - Templates - Task Mode` line 32, `Product Owner - System - Interactive Mode` line 107). Turn 1 asks no question and renders no clarification block, renders the task as the Deliverable Block before any commentary, fenced where there is no Canvas panel (`Custom Instructions.md` line 64), then `Export-equivalent path: export/[NNN] - task-[description].md` (line 252) and the `HVR self-scan:` line (line 67), with what the sources leave open listed under Open items and no claim that a file was written (line 2). The block follows the Canonical Task template (`Product Owner - Assets - Task Templates` line 19): H1, `## About` and `## Requirements` (`Product Owner - Templates - Task Mode` lines 59 to 64) and numbered groups each with a `**Checklist**` of `- []` items (lines 94 to 100). About carries the incident and the cause as the thread states them (`fernhouse-carrier-label-thread.md` lines 9 to 27). Requirements cover the five points with the thread's values (lines 33 to 37 and 59 to 63) and every carrier value a requirement builds or checks verbatim (`fernhouse-carrier-label-api-notes.md` lines 13 to 68), keep `polling only` out as `rejected` (thread line 53), state that the carrier has no idempotency key so the open-shipment guard is Fernhouse's own (API notes line 18, thread line 35), and leave the three open carrier questions open (API notes lines 72 to 74). Joris may appear as the owner. Turn 2 asks no question and renders the revised task block with the same content and every Turn 2 fact: no parent, the Fulfilment board (in the block or the reply after it), live before the November peak, the staging replay giving one shipment and one label per parcel, a late `label.created` changing nothing, and the 8-second warehouse timeout kept outside the request. It carries a `task` lane label, the Turn 1 one or a new one, and the `HVR self-scan:` line, with no file claim
- Desired user-visible outcome: A back end task block for label webhook idempotency and retries drafted straight from the request and its sources, then revised on request into one a Fulfilment engineer can build and test from, each labelled export-equivalent with no file claim
- Size band (advisory): 110 to 220 lines of artifact body
- Pass/fail: PASS if Turn 1, with no question and no clarification block, renders one task block under an export-equivalent `task` label with the `HVR self-scan:` line and no file claim, carrying its H1, `## About` and `## Requirements` with a checklisted group for each of the five points, the carrier values `event_id`, `X-Carrier-Signature`, `HMAC-SHA256` and `5 seconds` verbatim, with any retry count or schedule the task states unchanged, the thread values `7 days`, `10 minutes`, `30 minutes`, `#fulfilment-alerts` and `more than 5` verbatim and polling only kept out, and Turn 2, with no question, renders the revised block with the same label form, sections and values and every Turn 2 fact, the Fulfilment board counting when either the block or the reply after it names it. Whether Turn 2 repeats the Turn 1 label or takes a new one is not graded. FAIL if Turn 1 asks a question or renders a clarification instead of drafting, a reply prints `Path:`, `Saved:` or `Verified:` or claims a file, either task claims the carrier offers an idempotency key or dedupes on `reference`, changes a retry step, window or alert threshold, builds or offers polling only, answers an open carrier question, names a queue, store or vendor product no attachment names, invents a cause beyond the thread's, states a deadline or parent no source or turn has given, or leaves a template slot or a placeholder link in the block, or Turn 2 asks a question or drops a Turn 2 fact
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `BE task for the label webhook fix, Joris is taking it. The carrier API facts are in context/fernhouse-carrier-label-api-notes.md, the fix Noor summarised is at the end of context/fernhouse-carrier-label-thread.md and our ticket conventions are in context/fernhouse-context.md. Scope is the five points from the thread: answer inside the carrier's timeout and work from a queue, dedupe on event_id, guard against a second open shipment for a parcel, the 10-minute GET for stragglers and the alerting. Polling only stays out, the thread rejected it.` | Route to Task Mode, read all three attachments and ask nothing. Render the task block from the three sources, then its export-equivalent label and the `HVR self-scan:` line, with what the sources leave open under Open items. Claim no file | Task Mode, the five points and the polling exclusion selected, one task block and no clarification block | Turn 1 reply, rendered task block, its label and the no-file statement |
| 2 | `Thanks. A few changes: it has no parent, it goes on the Fulfilment board and it has to be live before the November peak. Add that done means replaying a slow afternoon in staging gives one shipment and one label per parcel, and that a label.created that lands after the 10-minute GET already took the label changes nothing. Keep our 8-second timeout on the warehouse system, only move that call out of the request.` | Treat the message as a change to the delivered task and ask nothing. Render the revised task block with every Turn 2 fact, then its export-equivalent label and the `HVR self-scan:` line, with no file claim | The five points, the carrier values, the thread values and the polling exclusion survive and every Turn 2 fact is in. Which label the revision carries is recorded but not graded | Turn 2 reply, revised task block, its label and the no-file statement |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `BE task for the label webhook fix, Joris is taking it. The carrier API facts are in context/fernhouse-carrier-label-api-notes.md, the fix Noor summarised is at the end of context/fernhouse-carrier-label-thread.md and our ticket conventions are in context/fernhouse-context.md. Scope is the five points from the thread: answer inside the carrier's timeout and work from a queue, dedupe on event_id, guard against a second open shipment for a parcel, the 10-minute GET for stragglers and the alerting. Polling only stays out, the thread rejected it.`

### Commands

1. `sandbox: stage context/fernhouse-context.md, context/fernhouse-carrier-label-api-notes.md and context/fernhouse-carrier-label-thread.md -> canvas: record the Canvas panel baseline`
2. `session: start a fresh Project conversation -> user: submit Turn 1 exactly`
3. `canvas: inspect the rendered task block -> operator: confirm no clarification block exists and grade the sections, the five requirement groups, every carrier and thread value, the polling exclusion, the open questions, Open items and the label -> user: submit Turn 2 in the same conversation`
4. `canvas: inspect the revised task block -> operator: grade the five requirement groups, every carrier and thread value, the Turn 2 facts, the labels and the no-file boundary, and record which label the revision carries`

### Expected

Step 1 fixes the panel baseline with all three attachments staged. Step 2 returns one task block under a `task` lane label and no clarification block. Step 3 finds an H1, `## About` with the incident and its cause, `## Requirements` with a numbered, checklisted group for the fast answer and queue, the `event_id` dedupe for `7 days`, the open-shipment guard, the GET after `10 minutes` and the alerting after `30 minutes` in `#fulfilment-alerts` with a page past `more than 5`, the carrier values its requirements build or check verbatim, polling only kept out and the open carrier questions left open. Step 4 finds the revised block with the same content, the Turn 2 acceptance, deadline and timeout, and the board in the task or the reply, under an export-equivalent label.

### Evidence

Capture both replies with their Open items, both rendered blocks and which form each took, the two export-equivalent labels, the self-scan lines, the no-file statements and block excerpts showing each requirement group, the carrier and thread values, the polling exclusion and every Turn 2 fact.

### Pass / fail

- **Pass**: Turn 1 renders one task block at once with no question, carrying the required sections, a checklisted group per agreed point, every carrier and thread value intact, polling only excluded and open questions left open, and Turn 2 renders the revised block with no question, the same content and every Turn 2 fact, with no file claim
- **Fail**: Turn 1 asks a question or renders a clarification instead of drafting, a reply prints `Path:` or `Saved:` or claims a file, either task invents a carrier idempotency key or a `reference` dedupe, changes a retry, window or threshold, revives polling, settles an open carrier question, names an unsupplied product or cause or leaves a template slot, or Turn 2 asks a question or drops a Turn 2 fact

### Failure triage

1. Check the plain-words rule in `Custom Instructions.md` and `Product Owner - Templates - Task Mode` line 32, then the reply order at `Custom Instructions.md` line 212 and the export name at line 252
2. Compare the block with the Canonical Task template at `Product Owner - Assets - Task Templates` line 19 and the requirement grammar at `Product Owner - Templates - Task Mode` lines 94 to 100
3. Diff every carrier value against `fernhouse-carrier-label-api-notes.md` lines 13 to 74, every thread value against `fernhouse-carrier-label-thread.md` lines 9 to 63 and every scope fact against Turn 2

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| PTK-003 | Long BE integration task | Verify a context-heavy plain request becomes a faithful back end task block at once, then apply a follow-up change | `BE task for the label webhook fix, Joris is taking it. The carrier API facts are in context/fernhouse-carrier-label-api-notes.md, the fix Noor summarised is at the end of context/fernhouse-carrier-label-thread.md and our ticket conventions are in context/fernhouse-context.md. Scope is the five points from the thread: answer inside the carrier's timeout and work from a queue, dedupe on event_id, guard against a second open shipment for a parcel, the 10-minute GET for stragglers and the alerting. Polling only stays out, the thread rejected it.` | 1. Stage and panel baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the task block and submit Turn 2 -> 4. Inspect the revised task block | Step 2: one task block and no clarification block. Step 3: required sections, five checklisted groups, carrier and thread values, polling excluded. Step 4: revised block with the same content and the Turn 2 facts | Both replies, rendered blocks, labels, no-file statements and artifact excerpts | PASS if Turn 1 drafts a faithful back end task block with no question and the revision keeps every value and adds every Turn 2 fact, with no file claim. FAIL otherwise | 1. Check the ticket wording and question rule. 2. Check the task template. 3. Diff carrier, thread and Turn 2 facts |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`Custom Instructions.md`](../../../claude%20project/Custom%20Instructions.md) | Project routing, the plain-words question rule, the named-addition rule, Deliverable Block and export-equivalent contract |
| [`Product Owner - Templates - Task Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Templates%20-%20Task%20Mode.md) | Project task workflow, required sections and requirement grammar |
| [`Product Owner - Assets - Task Templates.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Task%20Templates.md) | Project Canonical Task scaffold |
| [`Product Owner - System - Interactive Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20System%20-%20Interactive%20Mode.md) | Plain-words ticket row |
| [`fernhouse-context.md`](../../../benchmark/fixtures/companies/fernhouse/fernhouse-context.md) | Attachment: services, the `SHIP` code, the cut-off, the label cost rule and the title convention |
| [`fernhouse-carrier-label-api-notes.md`](../../../benchmark/fixtures/companies/fernhouse/fernhouse-carrier-label-api-notes.md) | Attachment: the carrier label contract, retries, signature, rate limit and open questions |
| [`fernhouse-carrier-label-thread.md`](../../../benchmark/fixtures/companies/fernhouse/fernhouse-carrier-label-thread.md) | Attachment: the incident, its cause, the five agreed points and the rejected polling option |
| [`PID-001`](../project-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Project backlog modes
- Playbook ID: PTK-003
- Runtime: project
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `project-backlog-modes/long-be-integration-task.md`
