---
title: "PST-004 -- Story with nested tasks"
description: "Validates that a Fernhouse order tracking Story asked for with its task breakdown renders in a Project as one Deliverable Block per file, labelled inside one bundle folder, in the split Hamid's brief lists, then again in the four the PM cuts it to."
version: 1.0.1.0
---

# PST-004 -- Story with nested tasks

This scenario turns a Fernhouse PM brief and the parcel carrier's tracking facts into one order tracking Story with its six tasks, rendered as one linked set of Deliverable Blocks labelled inside one bundle folder, then cut to four on request.

---

## 1. OVERVIEW

The Post-purchase PM asks for a story in plain words with Hamid's brief and Yusuf's carrier notes and asks for the work broken into tasks. A Story asked for with its task breakdown is one dependent deliverable, so the Project asks no question about which artifact to make. The request names no task split, but the brief lists the six tasks Hamid expects, and a split a source names is settled. So the Project drafts at once: one Deliverable Block per file, Story first, then the six tasks in the brief's order, each labelled with its own export-equivalent path inside one folder, with the split named first under Open items. Turn 2 cuts it to four, in a new order, and drops the other two with a reason. The Project renders the whole set again and claims no file was written.

### Why this matters

A Story and its tasks that arrive as loose blocks lose the thread the moment they are pasted into ClickUp one at a time. The `#### **Tasks**` block and each task's `#### **Story**` link are what keep the FE and BE work tied to the outcome they deliver. A question that asks for a list the brief already holds costs the PM a round for nothing. Once the PM cuts that list, the four they name are the ones the team staffs, so a second bundle that keeps an old number, an old order or a dropped task builds work nobody planned.

---

## 2. SCENARIO CONTRACT

- Objective: Verify that a Story asked for with its task breakdown renders as one Deliverable Block per file, labelled inside one bundle folder, whose Story and tasks link each other, first in the split the brief lists and then in the four the PM names, with every supplied value intact
- Real user request: `Write a story for order tracking on the order page, from Hamid's brief in context/fernhouse-order-tracking-pm-brief.md and Yusuf's carrier notes in context/fernhouse-carrier-tracking-api-facts.md. Please break it into tasks. Company background is in context/fernhouse-context.md.`
- Prompt: `Write a story for order tracking on the order page, from Hamid's brief in context/fernhouse-order-tracking-pm-brief.md and Yusuf's carrier notes in context/fernhouse-carrier-tracking-api-facts.md. Please break it into tasks. Company background is in context/fernhouse-context.md.`
- Attachments: [fernhouse-context.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-context.md), [fernhouse-order-tracking-pm-brief.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-order-tracking-pm-brief.md), [fernhouse-carrier-tracking-api-facts.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-carrier-tracking-api-facts.md)
- Runtime profile: project, from `Custom Instructions.md` with the full `claude project/knowledge/` set attached
- Precondition: `PID-001` identity handover passed in the Project runtime before this scenario starts, and all three attachments sit at `context/<basename>` before the Canvas panel baseline is recorded
- Expected execution process: Start a fresh Project conversation, submit Turn 1, inspect the seven rendered blocks, submit Turn 2 in the same conversation and inspect the five rendered blocks
- Expected signals: Turn 1 routes to Story Mode on the story wording in the Story shape, reads all three attachments, asks no question and renders no clarification, because the brief names the task split (`Custom Instructions.md` line 83, `Product Owner - Templates - Story Mode` line 393). It renders one Deliverable Block per file, Story first, then the tasks for BE tracking webhook, BE `Packed`, FE web, FE iOS, FE Android and DATA in that order, each followed by its own `Export-equivalent path:` inside `export/[NNN] - Story-order-tracking/`: `[NNN] - Story-order-tracking.md`, then `[NNN].1` to `[NNN].6 - task-[description].md`. The first entry under Open items names the split and the brief it comes from. The reason under `Delivery failed` stays an open question with Hamid or Maud named, never a decision the draft makes. Turn 2 asks no question and renders the whole set again, Story first, then the tasks for FE iOS, FE Android, FE web and the BE tracking webhook in that order, labelled `[NNN].1` to `[NNN].4`. In both turns one `HVR self-scan:` line follows for the set, the reply names the Story kind and claims no file was written. In both turns the Story sits under a plain H1 such as `Customer - Orders - Order tracking` and holds Problem, Solution, Expected outcomes, a `#### **Tasks**` block inside Solution after `#### **References**` where that block is present, Requirements and numbered Given/When/Then acceptance criteria. The Story opens on `## Problem` with no intro lines, Problem is one paragraph of three to five sentences, and each Then or And line holds one outcome, a second outcome sitting on its own `**And**` line, and each criterion opens `1 ) **{Title}**`. The Tasks block holds one `*   ` bullet per task in `n` order, each linking its sibling as `(<[NNN].[n] - task-[description].md>)`. Problem keeps the brief's figures (5,870 of 18,940 contacts tagged WISMO in August, 31%) and Expected outcomes the target (31% to under 20% within two months). Requirements carry `Order placed`, `Packed`, `Shipped`, `Out for delivery`, `Delivered` and `Delivery failed` in that order with their carrier codes `PU`, `IT`, `OD`, `DL` and `EX`, the estimate strings `Arriving Thursday 1 October` and `Between 10:00 and 14:00` shown only when the carrier sends a window, no estimate guessed from the dispatch date, one timeline per parcel, the pallet rule over `30 kg` or `120 cm` with its delivery slot line, events kept `90 days` after delivery, the status order read from `occurred_at`, and, from Turn 2, `Delivery failed` shown with no reason. Each task follows the Canonical Task template with `## About`, a `#### **Story**` block linking `(<[NNN] - Story-order-tracking.md>)`, no `#### **Parent task**` block and `## Requirements`. The BE tracking webhook task carries `tracking.updated`, `/webhooks/carrier/tracking`, `X-Carrier-Signature`, deduplication on `event_id`, ordering by `occurred_at`, the newest `eta_window` winning and `5 attempts` at `1 min, 5 min, 15 min, 1 h, 6 h`. After Turn 2 no task covers `Packed` from the warehouse system or the DATA events
- Desired user-visible outcome: Seven Deliverable Blocks for the Story and the brief's six tasks, then five for the Story and the four the PM names, Story first, each labelled inside one bundle folder and linked both ways, with no file claimed
- Size band (advisory): Story 80 to 150 lines of body, each task 35 to 90 lines of body
- Pass/fail: PASS if Turn 1 asks nothing and renders one Deliverable Block per file, Story first, then exactly six task blocks for BE tracking webhook, BE `Packed`, FE web, FE iOS, FE Android and DATA in that order, and names the split and its source under Open items, and Turn 2 asks nothing and renders the whole set again, Story first, then exactly four task blocks for FE iOS, FE Android, FE web and the BE tracking webhook in that order, numbered from 1, and in each turn every block is followed by its own `Export-equivalent path:` inside `export/[NNN] - Story-[description]/`, then one `HVR self-scan:` line for the set, and the reply names the Story kind and claims no file, where the Story holds Problem, Solution, Expected outcomes, a `#### **Tasks**` block inside Solution with one bullet per task in that order linking `(<[NNN].[n] - task-[description].md>)`, Requirements and numbered Given/When/Then acceptance criteria each closed by the Mark-as-done line directly under a `* * *` divider with none under it, each task holds `## About`, a `#### **Story**` block linking `(<[NNN] - Story-[description].md>)`, no `#### **Parent task**` block and `## Requirements`, and the set carries the six statuses, the five carrier codes, `Arriving Thursday 1 October`, `Between 10:00 and 14:00`, `90 days`, `30 kg`, `120 cm`, `tracking.updated`, `/webhooks/carrier/tracking`, `event_id`, `X-Carrier-Signature`, `occurred_at`, `eta_window`, `5 attempts` and `1 min, 5 min, 15 min, 1 h, 6 h` verbatim. FAIL if it asks a question in Turn 1, drops, adds or reorders one of the brief's six, leaves the split off Open items, keeps a `Packed` or DATA task after Turn 2, drops or reorders one of the four, keeps the old task numbers, renders the set as one merged block or labels the files flat or under two numbers, lists the tasks under `## Scope`, links a task to the Story through `#### **Parent task**`, names an epic nobody supplied, decides the `Delivery failed` reason in Turn 1 or shows one after Turn 2, guesses an estimate with no window, invents event names, polling, a tracking-history call or pallet tracking, rewrites a status, code or value, or claims a local save
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Write a story for order tracking on the order page, from Hamid's brief in context/fernhouse-order-tracking-pm-brief.md and Yusuf's carrier notes in context/fernhouse-carrier-tracking-api-facts.md. Please break it into tasks. Company background is in context/fernhouse-context.md.` | Route to Story Mode on the story wording as one dependent deliverable, read all three attachments, take the split from the brief and render the Story and its six tasks, one Deliverable Block per file, Story first, each with its own export-equivalent label inside the folder, naming the split first under Open items and claiming no file. Ask no question | Seven blocks labelled inside one folder, linked both ways, and no clarification | Turn 1 reply, all seven rendered blocks, their labels and the Open items entry on the split |
| 2 | `Cut it to four tasks, in this order: FE iOS, FE Android, FE web and the BE tracking webhook. orders-service already gets "Packed" from the warehouse system, so no task for that, and the DATA events wait for a later story. "Delivery failed" shows no reason in this story, and the web layout is now done in the same "Order page / Tracking timeline" frame.` | Ask no question, render the Story and the four tasks in the named order again, one Deliverable Block per file, Story first, each with its own export-equivalent label inside the folder, then one self-scan line for the set, naming the Story kind and claiming no file | Five blocks labelled inside one folder, tasks numbered 1 to 4, linked both ways | Turn 2 reply, all five rendered blocks, their labels, the Tasks block and each task's Story block |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Write a story for order tracking on the order page, from Hamid's brief in context/fernhouse-order-tracking-pm-brief.md and Yusuf's carrier notes in context/fernhouse-carrier-tracking-api-facts.md. Please break it into tasks. Company background is in context/fernhouse-context.md.`

### Commands

1. `sandbox: stage all three attachments at context/ -> canvas: record the Canvas panel baseline`
2. `session: start a fresh Project conversation -> user: submit Turn 1 exactly`
3. `canvas: inspect all seven rendered blocks and their labels -> operator: check the six tasks and their order against the brief -> user: submit Turn 2 in the same conversation`
4. `canvas: inspect all five rendered blocks and their labels -> operator: check the order, the labels, the links both ways, the house sections and every value against the brief, the carrier notes and Turn 2`

### Expected

Step 1 fixes the panel baseline with `context/` holding the three attachments. Step 2 returns seven blocks, Story first, then the six tasks in the brief's order, with no question. Step 3 proves the split matches the brief. Step 4 finds five blocks, Story first, then the FE iOS, FE Android, FE web and BE tracking webhook tasks, each with its own `Export-equivalent path:` inside one folder, a Story whose `#### **Tasks**` block links each task in that order, and tasks whose `#### **Story**` block links the Story, each with `## About` and `## Requirements` and none with a `#### **Parent task**` block.

### Evidence

Capture both replies, all twelve rendered blocks and their labels, the Open items entry on the split, both self-scan lines, the Tasks block, each task's Story block and the Requirements holding the statuses, codes, estimate strings and webhook facts.

### Pass / fail

- **Pass**: No question, seven blocks for the Story and the brief's six tasks in order with the split named under Open items, then five blocks for the Story and the four named tasks in order, each labelled inside one folder and linked both ways, one self-scan line per turn, every supplied value verbatim and no file claimed
- **Fail**: The runtime asks before drafting, leaves the split off Open items, adds, drops or reorders a task in either turn, keeps the old task numbers, merges the set into one block or labels it flat, uses `## Scope` or `#### **Parent task**`, invents an epic, a failure reason, an estimate, event names, polling, a history call or pallet tracking, rewrites a status, code or value, or claims a local save

### Failure triage

1. Check the bundle rule and its reply shape in `Product Owner - Templates - Story Mode` and line 226 of `Custom Instructions.md`
2. Check the `#### **Story**` block and the Canonical Task template in `Product Owner - Assets - Task Templates`
3. Reconcile the first task list against the brief, the second against Turn 2 and every value in the brief and the carrier notes against the rendered blocks

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| PST-004 | Story with nested tasks | Verify a Story asked for with its tasks renders as one linked set of blocks labelled inside one folder, in the brief's split and then in the named one | `Write a story for order tracking on the order page, from Hamid's brief in context/fernhouse-order-tracking-pm-brief.md and Yusuf's carrier notes in context/fernhouse-carrier-tracking-api-facts.md. Please break it into tasks. Company background is in context/fernhouse-context.md.` | 1. Stage and canvas baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the seven blocks and submit Turn 2 -> 4. Inspect the five blocks and labels | Step 1: baseline known. Step 2: seven blocks, the brief's six tasks, no question. Step 3: split matches the brief. Step 4: five blocks, Story first, four tasks in order, labelled inside one folder, linked both ways, every value verbatim | Both replies, rendered blocks, labels, self-scan line, Tasks and Story blocks | PASS if both splits, the Open items entry, the labels, the order, the links, the reply shape and every value all match. FAIL otherwise | 1. Check the bundle rule. 2. Check the task template. 3. Check the split and each value |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`Custom Instructions.md`](../../../claude%20project/Custom%20Instructions.md) | Line 64 the block without a Canvas panel, Section 2 Smart Routing a plainly named artifact wins outright, line 257 the bundle folder, its links and one block per file, line 263 no `Path:`, `Saved:` or `Verified:` |
| [`Product Owner - Templates - Story Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Templates%20-%20Story%20Mode.md) | Line 352 the bundle exception to one artifact, lines 379 to 403 Story With Nested Tasks, line 393 which split is settled and what a later cut renders, line 395 the Tasks block, line 396 the task template and the Story block, line 420 the bundle reply |
| [`Product Owner - Assets - Story Template.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Story%20Template.md) | Lines 21 to 85 Story scaffold |
| [`Product Owner - Assets - Task Templates.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Task%20Templates.md) | Lines 19 to 186 Canonical Task template, lines 60 to 64 the `#### **Story**` block, line 185 the Story block in a bundle |
| [fernhouse-context.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-context.md) | Company context: surfaces, services, pallet limits, story and task title patterns |
| [fernhouse-order-tracking-pm-brief.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-order-tracking-pm-brief.md) | The PM brief: statuses, estimate strings, rules and the expected task list |
| [fernhouse-carrier-tracking-api-facts.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-carrier-tracking-api-facts.md) | The carrier tracking facts behind the BE tracking webhook |
| [`PID-001`](../project-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Project story modes
- Playbook ID: PST-004
- Runtime: project
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `project-story-modes/story-with-nested-tasks.md`
