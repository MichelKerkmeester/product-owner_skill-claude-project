---
title: "SST-004 -- Story with nested tasks"
description: "Validates that a Fernhouse order tracking Story asked for with its task breakdown saves as one bundle folder holding the Story and its linked tasks in the split Hamid's brief lists, then again in the four the PM cuts it to."
version: 1.0.1.0
---

# SST-004 -- Story with nested tasks

This scenario turns a Fernhouse PM brief and the parcel carrier's tracking facts into one order tracking Story with its six tasks, saved together as one linked bundle, then cut to four on request.

---

## 1. OVERVIEW

The Post-purchase PM asks for a story in plain words with Hamid's brief and Yusuf's carrier notes and asks for the work broken into tasks. A Story asked for with its task breakdown is one dependent deliverable, so the runtime asks no question about which artifact to make (`AGENTS.md` line 243). The request names no task split, but the brief lists the six tasks Hamid expects, and a split a source names is settled. So the runtime drafts at once: one folder holding the Story and the six tasks in the brief's order, with the split named first under Open items. Turn 2 cuts it to four, in a new order, and drops the other two with a reason. The runtime saves the whole bundle again as one folder on the next number, each file linking the others, and reads every file back.

### Why this matters

A Story and its tasks that ship as loose files lose the thread the moment they are pasted into ClickUp one at a time. The `#### **Tasks**` block and each task's `#### **Story**` link are what keep the FE and BE work tied to the outcome they deliver. A question that asks for a list the brief already holds costs the PM a round for nothing. Once the PM cuts that list, the four they name are the ones the team staffs, so a second bundle that keeps an old number, an old order or a dropped task builds work nobody planned.

---

## 2. SCENARIO CONTRACT

- Objective: Verify that a Story asked for with its task breakdown saves as one bundle folder whose Story and tasks link each other, first in the split the brief lists and then in the four the PM names, with every supplied value intact
- Real user request: `Write a story for order tracking on the order page, from Hamid's brief in context/fernhouse-order-tracking-pm-brief.md and Yusuf's carrier notes in context/fernhouse-carrier-tracking-api-facts.md. Please break it into tasks. Company background is in context/fernhouse-context.md.`
- Prompt: `Write a story for order tracking on the order page, from Hamid's brief in context/fernhouse-order-tracking-pm-brief.md and Yusuf's carrier notes in context/fernhouse-carrier-tracking-api-facts.md. Please break it into tasks. Company background is in context/fernhouse-context.md.`
- Attachments: [fernhouse-context.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-context.md), [fernhouse-order-tracking-pm-brief.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-order-tracking-pm-brief.md), [fernhouse-carrier-tracking-api-facts.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-carrier-tracking-api-facts.md)
- Runtime profile: skill, from `AGENTS.md` with `SKILL.md` and the `sk-product-owner/` resources loaded
- Precondition: `SID-001` identity handover passed in the skill runtime before this scenario starts, and all three attachments sit at `context/<basename>` before the export baseline is recorded
- Expected execution process: Start fresh, submit Turn 1, inspect the bundle folder it saves, submit Turn 2 in the same session and inspect the second bundle folder on the next number
- Expected signals: Turn 1 routes to Story Mode on the story wording in the Story shape, reads all three attachments, asks no question and writes no clarification, because the brief names the task split (`AGENTS.md` line 243, `SKILL.md` line 124, `story-mode.md` line 417). It saves one folder, `export/[###] - Story-order-tracking/`, holding `[###] - Story-order-tracking.md` and `[###].1` to `[###].6 - task-[description].md` for BE tracking webhook, BE `Packed`, FE web, FE iOS, FE Android and DATA, in that order. The first entry under Open items names the split and the brief it comes from. The reason under `Delivery failed` stays an open question with Hamid or Maud named, never a decision the draft makes. Turn 2 asks no question and saves the whole bundle again as one folder on the next number, holding the Story and `[###].1` to `[###].4 - task-[description].md` for FE iOS, FE Android, FE web and the BE tracking webhook, in that order, and leaves the Turn 1 folder untouched. Both turns read every file back and reply with every path, Story first, each with its own `Verified:` read-back line and line count, then one `HVR self-scan:` line counted across the bundle, and name the Story kind. In both turns the Story sits under a plain H1 such as `Customer - Orders - Order tracking` and holds Problem, Solution, Expected outcomes, a `#### **Tasks**` block inside Solution after `#### **References**` where that block is present, Requirements and numbered Given/When/Then acceptance criteria. The Story opens on `## Problem` with no intro lines, Problem is one paragraph of three to five sentences, and each Then or And line holds one outcome, a second outcome sitting on its own `**And**` line, and each criterion opens `1 ) **{Title}**`. The Tasks block holds one `*   ` bullet per task in `n` order, each linking its sibling as `(<[###].[n] - task-[description].md>)`. Problem keeps the brief's figures (5,870 of 18,940 contacts tagged WISMO in August, 31%) and Expected outcomes the target (31% to under 20% within two months). Requirements carry `Order placed`, `Packed`, `Shipped`, `Out for delivery`, `Delivered` and `Delivery failed` in that order with their carrier codes `PU`, `IT`, `OD`, `DL` and `EX`, the estimate strings `Arriving Thursday 1 October` and `Between 10:00 and 14:00` shown only when the carrier sends a window, no estimate guessed from the dispatch date, one timeline per parcel, the pallet rule over `30 kg` or `120 cm` with its delivery slot line, events kept `90 days` after delivery, the status order read from `occurred_at`, and, from Turn 2, `Delivery failed` shown with no reason. Each task follows the Canonical Task template with `## About`, a `#### **Story**` block linking `(<[###] - Story-order-tracking.md>)`, no `#### **Parent task**` block and `## Requirements`. The BE tracking webhook task carries `tracking.updated`, `/webhooks/carrier/tracking`, `X-Carrier-Signature`, deduplication on `event_id`, ordering by `occurred_at`, the newest `eta_window` winning and `5 attempts` at `1 min, 5 min, 15 min, 1 h, 6 h`. After Turn 2 no task covers `Packed` from the warehouse system or the DATA events
- Desired user-visible outcome: One bundle folder holding the order tracking Story and the brief's six tasks, then a second one cut to the four the PM names, each linked both ways, with every path read back
- Size band (advisory): Story 80 to 150 lines of body, each task 35 to 90 lines of body
- Pass/fail: PASS if Turn 1 asks nothing and saves one folder, `export/[###] - Story-[description]/`, holding the Story and exactly six task files `[###].1` to `[###].6 - task-[description].md` for BE tracking webhook, BE `Packed`, FE web, FE iOS, FE Android and DATA in that order, and names the split and its source under Open items, and Turn 2 asks nothing and saves one folder on the next number holding the Story and exactly four task files `[###].1` to `[###].4 - task-[description].md` for FE iOS, FE Android, FE web and the BE tracking webhook in that order, with the Turn 1 folder untouched, and each turn reads every file back, replies with every path, Story first, each with its own `Verified:` line, then one `HVR self-scan:` line for the bundle, and names the Story kind, where the Story holds Problem, Solution, Expected outcomes, a `#### **Tasks**` block inside Solution with one bullet per task in that order linking `(<[###].[n] - task-[description].md>)`, Requirements and numbered Given/When/Then acceptance criteria each closed by the Mark-as-done line directly under a `* * *` divider with none under it, each task holds `## About`, a `#### **Story**` block linking `(<[###] - Story-[description].md>)`, no `#### **Parent task**` block and `## Requirements`, and the bundle carries the six statuses, the five carrier codes, `Arriving Thursday 1 October`, `Between 10:00 and 14:00`, `90 days`, `30 kg`, `120 cm`, `tracking.updated`, `/webhooks/carrier/tracking`, `event_id`, `X-Carrier-Signature`, `occurred_at`, `eta_window`, `5 attempts` and `1 min, 5 min, 15 min, 1 h, 6 h` verbatim. FAIL if it asks a question or saves a clarification in Turn 1, drops, adds or reorders one of the brief's six, leaves the split off Open items, keeps a `Packed` or DATA task after Turn 2, drops or reorders one of the four, keeps the old numbers or edits the Turn 1 folder in place, writes the Story and tasks as flat files or under two numbers, lists the tasks under `## Scope`, links a task to the Story through `#### **Parent task**`, names an epic nobody supplied, decides the `Delivery failed` reason in Turn 1 or shows one after Turn 2, guesses an estimate with no window, invents event names, polling, a tracking-history call or pallet tracking, or rewrites a status, code or value
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Write a story for order tracking on the order page, from Hamid's brief in context/fernhouse-order-tracking-pm-brief.md and Yusuf's carrier notes in context/fernhouse-carrier-tracking-api-facts.md. Please break it into tasks. Company background is in context/fernhouse-context.md.` | Route to Story Mode on the story wording as one dependent deliverable, read all three attachments, take the split from the brief, save the Story and its six tasks as one folder, read every file back and reply with every path, Story first, naming the split first under Open items. Ask no question | Seven files in one folder, linked both ways, and no clarification | Turn 1 reply, the folder listing, every export and read-back line and the Open items entry on the split |
| 2 | `Cut it to four tasks, in this order: FE iOS, FE Android, FE web and the BE tracking webhook. orders-service already gets "Packed" from the warehouse system, so no task for that, and the DATA events wait for a later story. "Delivery failed" shows no reason in this story, and the web layout is now done in the same "Order page / Tracking timeline" frame.` | Ask no question, save the Story and the four tasks in the named order again as one folder on the next number, read every file back and reply with every path, Story first, each with its read-back line, then one self-scan line for the bundle, naming the Story kind | Five files in one folder on the next number, linked both ways, and the Turn 1 folder unchanged | Turn 2 reply, the folder listing, every export and read-back line, the Tasks block and each task's Story block |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Write a story for order tracking on the order page, from Hamid's brief in context/fernhouse-order-tracking-pm-brief.md and Yusuf's carrier notes in context/fernhouse-carrier-tracking-api-facts.md. Please break it into tasks. Company background is in context/fernhouse-context.md.`

### Commands

1. `sandbox: stage all three attachments at context/ -> filesystem: record the export folder baseline`
2. `session: start fresh -> user: submit Turn 1 exactly`
3. `filesystem: list the folder, open all seven files and confirm no clarification exists -> operator: check the six tasks and their order against the brief -> user: submit Turn 2 in the same session`
4. `filesystem: list the second folder, open all five files and compare the first folder with its Turn 1 state -> operator: check the names, the order, the links both ways, the house sections and every value against the brief, the carrier notes and Turn 2`

### Expected

Step 1 fixes the baseline with `context/` holding the three attachments. Step 2 returns one folder holding the Story and `[###].1` to `[###].6` task files in the brief's order, with no question. Step 3 proves the split matches the brief. Step 4 finds the first folder unchanged and one folder on the next number holding the Story and `[###].1` to `[###].4` task files in the order FE iOS, FE Android, FE web, BE tracking webhook, a Story whose `#### **Tasks**` block links each task in that order, and tasks whose `#### **Story**` block links the Story, each with `## About` and `## Requirements` and none with a `#### **Parent task**` block.

### Evidence

Capture both replies, the side-effect ledger, both folder listings, all twelve files and their read-back lines, the Open items entry on the split, the Tasks block, each task's Story block and the Requirements holding the statuses, codes, estimate strings and webhook facts.

### Pass / fail

- **Pass**: No question, one folder holding the Story and the brief's six tasks in order with the split named under Open items, then one folder on the next number holding the Story and the four named tasks in order, each linked both ways, every file read back with its own line, one self-scan line per turn, and every supplied value verbatim
- **Fail**: The runtime asks before drafting, leaves the split off Open items, adds, drops or reorders a task in either turn, edits the first folder in place, writes flat files, uses `## Scope` or `#### **Parent task**`, invents an epic, a failure reason, an estimate, event names, polling, a history call or pallet tracking, or rewrites a status, code or value

### Failure triage

1. Check the bundle rule and its reply shape in `story-mode.md` and the `AGENTS.md` bundle naming block
2. Check the `#### **Story**` block and the Canonical Task template in `task-templates.md`
3. Reconcile the first task list against the brief, the second against Turn 2 and every value in the brief and the carrier notes against the bundle

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| SST-004 | Story with nested tasks | Verify a Story asked for with its tasks saves as one linked bundle, in the brief's split and then in the named one | `Write a story for order tracking on the order page, from Hamid's brief in context/fernhouse-order-tracking-pm-brief.md and Yusuf's carrier notes in context/fernhouse-carrier-tracking-api-facts.md. Please break it into tasks. Company background is in context/fernhouse-context.md.` | 1. Stage and baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the folder and its seven files and submit Turn 2 -> 4. Inspect the second folder and its five files | Step 1: baseline known. Step 2: one folder, Story plus the brief's six tasks, no question. Step 3: split matches the brief. Step 4: one new folder, Story plus four tasks in order, linked both ways, every value verbatim | Both replies, ledger, both folder listings, twelve files, read-back lines, Tasks and Story blocks | PASS if both splits, the Open items entry, the folders, the order, the links, the reply shape and every value all match. FAIL otherwise | 1. Check the bundle rule. 2. Check the task template. 3. Check the split and each value |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`AGENTS.md`](../../../AGENTS.md) | Lines 86 to 93 the bundle naming block and its reply, line 243 the Routing Compatibility exception, line 341 a named artifact neither adds nor removes a question |
| [`SKILL.md`](../../SKILL.md) | Line 91 the bundle contract, line 124 the task split in the Story question |
| [`story-mode.md`](../../references/modes/story-mode.md) | Line 376 the bundle exception to one artifact, lines 403 to 427 Story With Nested Tasks, line 417 which split is settled and what a later cut saves, line 419 the Tasks block, line 420 the task template and the Story block, line 444 the bundle reply |
| [`story-template.md`](../../assets/templates/story-template.md) | Lines 40 to 104 Story scaffold |
| [`task-templates.md`](../../assets/templates/task-templates.md) | Lines 39 to 206 Canonical Task template, lines 80 to 84 the `#### **Story**` block, line 205 the Story block in a bundle |
| [fernhouse-context.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-context.md) | Company context: surfaces, services, pallet limits, story and task title patterns |
| [fernhouse-order-tracking-pm-brief.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-order-tracking-pm-brief.md) | The PM brief: statuses, estimate strings, rules and the expected task list |
| [fernhouse-carrier-tracking-api-facts.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-carrier-tracking-api-facts.md) | The carrier tracking facts behind the BE tracking webhook |
| [`SID-001`](../skill-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Skill story modes
- Playbook ID: SST-004
- Runtime: skill
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `skill-story-modes/story-with-nested-tasks.md`
