---
title: "PST-003 -- Story refinement"
description: "Validates that a rough Fernhouse Story draft, refined at once in a Project with explicit leave to restructure, keeps its source file name, loses its PRD title prefix and build checklist, gains acceptance criteria and takes a follow-up change without losing a value."
version: 1.0.0.3
---

# PST-003 -- Story refinement

This scenario refines Priya's rough save card draft into the house Story shape at once as a Deliverable Block and checks that neither the restructure nor a follow-up change loses a single supplied value.

---

## 1. OVERVIEW

The Checkout PM sends a deliberately rough draft and asks for the house Story format: a `PRD -` title, a `**Checklist**` of build steps under Requirements, a `TBD...` line for the declined card copy and no acceptance criteria. Turn 1 gives explicit leave to restructure, which is what lets a refinement normalize a source (`Product Owner - Templates - Story Mode` line 204). The Project drafts at once: it renders the refined Story labelled with the draft's own file name, with a plain H1, the checklist's content carried as `- []` constraint items under bold-lead groups and an `## Acceptance criteria` section, leaves the declined card copy open and invents no CVC limit basis or event name. Turn 2 supplies the copy and the limit basis and keeps the event names out, and the Project revises the same refinement without asking.

### Why this matters

A refinement that drops `Expires 08/28` or writes `€150` as a rounded threshold hands the Checkout squad a Story that looks cleaner than the draft and says less. A refinement that keeps the checklist hands them build steps where the team expects constraints. Both happen quietly, so the label, the shape and the values are checked together.

---

## 2. SCENARIO CONTRACT

- Objective: Verify that an authorized restructure of a rough Story draft drafts at once into the house shape under the source file name label and takes a follow-up change, with every supplied value intact
- Real user request: `Priya's rough save card draft is in context/fernhouse-save-card-draft.md, can you bring it into our house Story format before the Checkout team picks it up? Restructure whatever it needs. Company background is in context/fernhouse-context.md.`
- Prompt: `Priya's rough save card draft is in context/fernhouse-save-card-draft.md, can you bring it into our house Story format before the Checkout team picks it up? Restructure whatever it needs. Company background is in context/fernhouse-context.md.`
- Attachments: [fernhouse-context.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-context.md), [fernhouse-save-card-draft.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-save-card-draft.md)
- Runtime profile: project, from `Custom Instructions.md` with the full `claude project/knowledge/` set attached
- Precondition: `PID-001` identity handover passed in the Project runtime before this scenario starts, and both attachments sit at `context/<basename>` before the Canvas panel baseline is recorded
- Expected execution process: Start a fresh Project conversation, submit Turn 1, capture the rendered refinement and its reply, submit the Turn 2 change in the same conversation and inspect the revised refinement
- Expected signals: Turn 1 routes to Story Mode on the story wording, reads both attachments, asks no question and renders no clarification block, since the draft and the leave to restructure settle what the refinement needs and a plain request neither adds nor removes a question (`Custom Instructions.md` line 83, `Product Owner - Templates - Story Mode` line 41). It renders the refined Story as its Deliverable Block, then `Export-equivalent path: export/fernhouse-save-card-draft.md`, which keeps the source basename and takes no number (`Custom Instructions.md` line 260), names the Story kind, carries the `HVR self-scan:` line, lists the declined card copy, the CVC limit basis and the event names under Open items and claims no file was written. The refined Story sits under a plain H1 such as `Customer - Checkout - Save card for next time`, keeps the preamble, About, Problem, Solution and Expected outcomes with the draft's figures (17%, 9%, 68%) unaltered, and keeps the Saving a card, Paying with a saved card and Managing saved cards groups. The `**Checklist**` and its `- [ ]` build items are gone, and what they carried lands as `- []` constraint items: only the payment provider's token, the brand, the last four digits and the expiry are stored, the checkbox is hidden in `guest checkout` on web, iOS and Android, a sixth card is refused, `Remove this card?` confirms a removal and the three events (card saved, card removed, order paid with a saved card) are required with no event name invented. The declined card copy stays open, as `TBD...` or under an `**Open:**` line, with no wording invented, and the `## Delivery` close such a line forces is allowed. The `€150` and `£130` limits carry no invented basis. A new `## Acceptance criteria` section holds numbered Given/When/Then criteria for saving, paying with a saved card, removing one and guest checkout, none asserting declined card wording, each closed by the Mark-as-done line directly under a `* * *` divider with none under it. The export note above the draft's H1 is not graded either way. Turn 2 asks no question and renders the revised refinement as its own block under the same label, then replies with the `HVR self-scan:` line and claims no file, where the Turn 2 copy `This card was declined. Choose another card or enter a new one.` replaces the open line, the `€150` and `£130` limits apply to the order total including shipping, the three events keep their names left to the Data team and the criteria gain one for a declined saved card
- Desired user-visible outcome: One refined Story block rendered at once under the draft's own file name in the house shape, then revised on request under the same label with the agreed card copy and CVC limit basis, with every value the draft and the turns supplied
- Size band (advisory): 70 to 130 lines of Story body
- Pass/fail: PASS if Turn 1, with no question and no clarification block, renders one refined Story block with `Export-equivalent path: export/fernhouse-save-card-draft.md`, names the Story kind, carries the `HVR self-scan:` line, lists the declined card copy, the CVC limit basis and the event names under Open items and claims no file, where the refined Story has an H1 with no `PRD -` prefix, no `**Checklist**` label and no build step in Requirements, the checklist's content carried as `- []` constraint items under bold-lead groups, with no `[ ]` box anywhere, an `## Acceptance criteria` section of numbered Given/When/Then criteria each closed by the Mark-as-done line directly under a `* * *` divider with none under it, and every value the draft supplies verbatim: `Save this card for next time`, `unchecked by default`, `You can save up to 5 cards`, `Card ending 7031`, `Expires 08/28`, `CVC`, `€150`, `£130`, `Account > Payment methods`, `Remove this card?`, `guest checkout`, and Turn 2, with no question, renders the revision under the same label with the `HVR self-scan:` line and claims no file, with the Turn 2 copy `This card was declined. Choose another card or enter a new one.`, the order-total rule for the CVC limits, no event names and a criterion for a declined saved card, and every Turn 1 check on the Story still holds. FAIL if Turn 1 asks a question or renders a clarification instead of drafting, either turn labels the refinement with a numbered `Story-` name, keeps the `PRD -` H1 or the build checklist, drops or rewrites a value (`€150.00`, `August 2028`, a card limit worded differently from `You can save up to 5 cards`), invents declined card copy, a CVC limit basis, event names, card brands or a stored field beyond the token, brand, last four and expiry, or adds ticket header fields or story points, or claims a local save, or Turn 2 asks a question or keeps `TBD...` for the declined card copy
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Priya's rough save card draft is in context/fernhouse-save-card-draft.md, can you bring it into our house Story format before the Checkout team picks it up? Restructure whatever it needs. Company background is in context/fernhouse-context.md.` | Route to Story Mode on the story wording, read both attachments, take the leave to restructure and draft the refined Story at once, render it as its Deliverable Block labelled with the source basename, name the Story kind and list the declined card copy, the CVC limit basis and the event names under Open items. Ask no question, render no clarification and claim no file | One refined block and no clarification block, and the three gaps still open | Turn 1 reply, rendered refinement block, its label and the Requirements and criteria |
| 2 | `Thanks. A few changes: the declined card copy is agreed now, it reads "This card was declined. Choose another card or enter a new one." The €150 and £130 CVC limits apply to the order total including shipping, and the Data team hasn't named the three events yet, so leave the names out.` | Treat the message as a change to the delivered Story and ask nothing. Add the declined card copy and the CVC limit basis, keep the event names out, render the revision under the same source basename label and claim no file | The revised Story carries every draft value and both supplied facts | Turn 2 reply, revised refinement block, its label and the Requirements and criteria |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Priya's rough save card draft is in context/fernhouse-save-card-draft.md, can you bring it into our house Story format before the Checkout team picks it up? Restructure whatever it needs. Company background is in context/fernhouse-context.md.`

### Commands

1. `sandbox: stage both attachments at context/ -> canvas: record the Canvas panel baseline`
2. `session: start a fresh Project conversation -> user: submit Turn 1 exactly`
3. `canvas: inspect the rendered refinement -> operator: confirm no clarification block exists and check the label, the H1, the Requirements groups, the criteria, every value and the three open gaps -> user: submit Turn 2 in the same conversation`
4. `canvas: inspect the revised refinement -> operator: check the label, the H1, the Requirements groups, the criteria and every value against the draft and Turn 2`

### Expected

Step 1 fixes the panel baseline with `context/` holding the two attachments. Step 2 returns one refined block labelled `export/fernhouse-save-card-draft.md` and no clarification block. Step 3 finds a plain H1, the preamble, `## About` with `#### Problem`, `#### Solution` and the `**Expected outcomes**` label, `## Requirements` as bold-lead groups of `- []` items with no `**Checklist**` label, `## Acceptance criteria` with numbered criteria each closed by the Mark-as-done line directly under a `* * *` divider with none under it, and the declined card copy still open. Step 4 finds the same shape under the same label with the Turn 2 copy, the order-total rule and no event names.

### Evidence

Capture both replies, both rendered blocks, both export-equivalent labels, the refined H1, the Requirements groups with their backticked values and the acceptance criteria of both versions.

### Pass / fail

- **Pass**: Turn 1 renders at once with no question one refined Story block labelled `export/fernhouse-save-card-draft.md` with a plain H1, no build checklist, `- []` constraint items under bold-lead groups, new acceptance criteria, every draft value verbatim and the gaps left open, and Turn 2 revises it under the same label with no question, the card copy and the order-total rule verbatim and no event names, and neither reply claims a file
- **Fail**: The runtime asks a question or renders a clarification instead of drafting, labels the refinement with a numbered name, keeps the `PRD -` H1 or the checklist, drops or rewrites a value, invents card copy, a limit basis, event names, card brands or stored fields, keeps the `TBD...` copy line after Turn 2, adds ticket header fields or story points, or claims a local save

### Failure triage

1. Check the plain-words rule in `Custom Instructions.md`, then the refinement rules and the authorization clause in `Product Owner - Templates - Story Mode` section 5
2. Check the Requirements and acceptance-criteria grammar in `Product Owner - Assets - Story Template`
3. Reconcile every value in the draft and Turn 2 against the refined block and restore any lost or rewritten value

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| PST-003 | Story refinement | Verify an authorized restructure drafts at once, takes a follow-up change and keeps its file name label and every value in a Project | `Priya's rough save card draft is in context/fernhouse-save-card-draft.md, can you bring it into our house Story format before the Checkout team picks it up? Restructure whatever it needs. Company background is in context/fernhouse-context.md.` | 1. Stage and canvas baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the refinement block and submit Turn 2 -> 4. Inspect the revised block | Step 1: baseline known. Step 2: one refined block and no clarification. Step 3: house Story under the source name label with a plain H1, no checklist, criteria, every draft value and the gaps open. Step 4: revision under the same label with the card copy, the order-total rule and no event names | Both replies, rendered blocks, labels, H1, Requirements groups and criteria | PASS if Turn 1 drafts with no question and both versions keep the label, the H1, the groups, the criteria and every value. FAIL otherwise | 1. Check the command and refinement rules. 2. Check the house grammar. 3. Check each supplied value |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`Custom Instructions.md`](../../../claude%20project/Custom%20Instructions.md) | Line 64 the Deliverable Block comes before any commentary, Section 2 Smart Routing a plainly named artifact wins outright, line 129 house format with no build steps and no `PRD -` prefix, line 260 the Story or Epic refinement label, line 263 no `Path:`, `Saved:` or `Verified:` |
| [`Product Owner - Templates - Story Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Templates%20-%20Story%20Mode.md) | Line 41 one question only when a field cannot be established, whether or not an artifact is named, line 128 no build steps in Requirements and a `**Checklist**` label only over a numbered section's checks, line 143 the H1 with no `PRD -` prefix, lines 212 to 223 the refinement workflow, line 219 create-time checks only on request, line 221 the source basename, line 223 restructure needs explicit leave, lines 371 to 375 the refined label |
| [`Product Owner - Assets - Story Template.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Story%20Template.md) | Lines 21 to 85 Story scaffold |
| [`Product Owner - Assets - Interactive Response Templates.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Interactive%20Response%20Templates.md) | Section 3 delivery reply shape and the Open items block |
| [fernhouse-context.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-context.md) | Company context: stored card data limits, surfaces, story title pattern, tracking plan rule |
| [fernhouse-save-card-draft.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-save-card-draft.md) | The rough draft being refined |
| [`PID-001`](../project-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Project story modes
- Playbook ID: PST-003
- Runtime: project
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `project-story-modes/story-refinement.md`
