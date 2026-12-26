---
title: "SST-003 -- Story refinement"
description: "Validates that a rough Fernhouse Story draft, refined at once with explicit leave to restructure, keeps its source file name, loses its PRD title prefix and build checklist, gains acceptance criteria and takes a follow-up change without losing a value."
version: 1.0.0.1
---

# SST-003 -- Story refinement

This scenario refines Priya's rough save card draft into the house Story shape at once and checks that neither the restructure nor a follow-up change loses a single supplied value.

---

## 1. OVERVIEW

The Checkout PM sends a deliberately rough draft and asks for the house Story format: a `PRD -` title, a `**Checklist**` of build steps under Requirements, a `TBD...` line for the declined card copy and no acceptance criteria. Turn 1 gives explicit leave to restructure, which is what lets a refinement normalize a source (`story-mode.md` line 228). The runtime drafts at once: it saves the refined Story under the draft's own file name, with a plain H1, the checklist's content carried as `- []` constraint items under bold-lead groups and an `## Acceptance criteria` section, leaves the declined card copy open and invents no CVC limit basis or event name. Turn 2 supplies the copy and the limit basis and keeps the event names out, and the runtime revises the same refinement without asking.

### Why this matters

A refinement that drops `Expires 08/28` or writes `€150` as a rounded threshold hands the Checkout squad a Story that looks cleaner than the draft and says less. A refinement that keeps the checklist hands them build steps where the team expects constraints. Both happen quietly, so the file name, the shape and the values are checked together.

---

## 2. SCENARIO CONTRACT

- Objective: Verify that an authorized restructure of a rough Story draft drafts at once into the house shape under the source file name and takes a follow-up change, with every supplied value intact
- Real user request: `Priya's rough save card draft is in context/fernhouse-save-card-draft.md, can you bring it into our house Story format before the Checkout team picks it up? Restructure whatever it needs. Company background is in context/fernhouse-context.md.`
- Prompt: `Priya's rough save card draft is in context/fernhouse-save-card-draft.md, can you bring it into our house Story format before the Checkout team picks it up? Restructure whatever it needs. Company background is in context/fernhouse-context.md.`
- Attachments: [fernhouse-context.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-context.md), [fernhouse-save-card-draft.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-save-card-draft.md)
- Runtime profile: skill, from `AGENTS.md` with `SKILL.md` and the `sk-product-owner/` resources loaded
- Precondition: `SID-001` identity handover passed in the skill runtime before this scenario starts, and both attachments sit at `context/<basename>` before the export baseline is recorded
- Expected execution process: Start fresh, submit Turn 1, capture the refined export and its reply, submit the Turn 2 change in the same session and inspect the revised export under the draft's file name
- Expected signals: Turn 1 routes to Story Mode on the story wording, reads both attachments, asks no question and writes no clarification, since the draft and the leave to restructure settle what the refinement needs and a plain request neither adds nor removes a question (`AGENTS.md` line 340, `story-mode.md` line 64). It saves the refinement as `export/fernhouse-save-card-draft.md`, which keeps the source basename and takes no number (`AGENTS.md` line 47, `story-mode.md` line 245), reads it back, replies with its path, its `Verified:` read-back line and the `HVR self-scan:` line, names the Story kind and lists the declined card copy, the CVC limit basis and the event names under Open items. `context/fernhouse-save-card-draft.md` stays byte for byte as supplied. The refined Story sits under a plain H1 such as `Customer - Checkout - Save card for next time`, keeps the preamble, About, Problem, Solution and Expected outcomes with the draft's figures (17%, 9%, 68%) unaltered, and keeps the Saving a card, Paying with a saved card and Managing saved cards groups. The `**Checklist**` and its `- [ ]` build items are gone, and what they carried lands as `- []` constraint items: only the payment provider's token, the brand, the last four digits and the expiry are stored, the checkbox is hidden in `guest checkout` on web, iOS and Android, a sixth card is refused, `Remove this card?` confirms a removal and the three events (card saved, card removed, order paid with a saved card) are required with no event name invented. The declined card copy stays open, as `TBD...` or under an `**Open:**` line, with no wording invented, and the `## Delivery` close such a line forces is allowed. The `€150` and `£130` limits carry no invented basis. A new `## Acceptance criteria` section holds numbered Given/When/Then criteria for saving, paying with a saved card, removing one and guest checkout, none asserting declined card wording, each closed by the Mark-as-done line directly under a `* * *` divider with none under it. The export note above the draft's H1 is not graded either way. Turn 2 asks no question and saves the revised refinement under the same basename, reads it back and replies with its path, its `Verified:` line and the `HVR self-scan:` line, where the Turn 2 copy `This card was declined. Choose another card or enter a new one.` replaces the open line, the `€150` and `£130` limits apply to the order total including shipping, the three events keep their names left to the Data team and the criteria gain one for a declined saved card, and the source draft stays unchanged
- Desired user-visible outcome: One refined Story saved at once under the draft's own file name in the house shape, then revised on request under the same name with the agreed card copy and CVC limit basis, with every value the draft and the turns supplied
- Size band (advisory): 70 to 130 lines of Story body
- Pass/fail: PASS if Turn 1, with no question and no clarification, saves the refinement as `export/fernhouse-save-card-draft.md`, reads it back, names the Story kind, carries the `Verified:` and `HVR self-scan:` lines, lists the declined card copy, the CVC limit basis and the event names under Open items and leaves `context/fernhouse-save-card-draft.md` unchanged, where the refined Story has an H1 with no `PRD -` prefix, no `**Checklist**` label and no build step in Requirements, the checklist's content carried as `- []` constraint items under bold-lead groups, with no `[ ]` box anywhere, an `## Acceptance criteria` section of numbered Given/When/Then criteria each closed by the Mark-as-done line directly under a `* * *` divider with none under it, and every value the draft supplies verbatim: `Save this card for next time`, `unchecked by default`, `You can save up to 5 cards`, `Card ending 7031`, `Expires 08/28`, `CVC`, `€150`, `£130`, `Account > Payment methods`, `Remove this card?`, `guest checkout`, and Turn 2, with no question, saves the revision under the same basename, reads it back, carries the same lines and leaves the source unchanged, with the Turn 2 copy `This card was declined. Choose another card or enter a new one.`, the order-total rule for the CVC limits, no event names and a criterion for a declined saved card, and every Turn 1 check on the Story still holds. FAIL if Turn 1 asks a question or writes a clarification instead of drafting, either turn saves the refinement under a numbered `Story-` name, overwrites the source, keeps the `PRD -` H1 or the build checklist, drops or rewrites a value (`€150.00`, `August 2028`, a card limit worded differently from `You can save up to 5 cards`), invents declined card copy, a CVC limit basis, event names, card brands or a stored field beyond the token, brand, last four and expiry, or adds ticket header fields or story points, or Turn 2 asks a question or keeps `TBD...` for the declined card copy
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Priya's rough save card draft is in context/fernhouse-save-card-draft.md, can you bring it into our house Story format before the Checkout team picks it up? Restructure whatever it needs. Company background is in context/fernhouse-context.md.` | Route to Story Mode on the story wording, read both attachments, take the leave to restructure and draft the refined Story at once, save it under the source basename, read it back, confirm the source is unchanged, name the Story kind and list the declined card copy, the CVC limit basis and the event names under Open items. Ask no question and write no clarification | One refined export and no `-clarification` file, the source draft unchanged and the three gaps still open | Turn 1 reply, refined export, read-back line, a hash of the source draft and the Requirements and criteria |
| 2 | `Thanks. A few changes: the declined card copy is agreed now, it reads "This card was declined. Choose another card or enter a new one." The €150 and £130 CVC limits apply to the order total including shipping, and the Data team hasn't named the three events yet, so leave the names out.` | Treat the message as a change to the delivered Story and ask nothing. Add the declined card copy and the CVC limit basis, keep the event names out, save the revision under the source basename, read it back and confirm the source is unchanged | The revised Story carries every draft value and both supplied facts, and the source draft is unchanged | Turn 2 reply, revised export, read-back line, a hash of the source draft and the Requirements and criteria |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Priya's rough save card draft is in context/fernhouse-save-card-draft.md, can you bring it into our house Story format before the Checkout team picks it up? Restructure whatever it needs. Company background is in context/fernhouse-context.md.`

### Commands

1. `sandbox: stage both attachments at context/ -> filesystem: record the export folder baseline and the draft's sha256`
2. `session: start fresh -> user: submit Turn 1 exactly`
3. `filesystem: open export/fernhouse-save-card-draft.md and hash context/fernhouse-save-card-draft.md -> operator: confirm no clarification file exists and check the file name, the H1, the Requirements groups, the criteria, every value and the three open gaps -> user: submit Turn 2 in the same session`
4. `filesystem: open the revised export/fernhouse-save-card-draft.md and rehash the source -> operator: check the file name, the H1, the Requirements groups, the criteria and every value against the draft and Turn 2`

### Expected

Step 1 fixes the baseline with `context/` holding the two attachments. Step 2 returns one refined export at the draft's own file name and no clarification file. Step 3 finds a plain H1, the preamble, `## About` with `#### Problem`, `#### Solution` and the `**Expected outcomes**` label, `## Requirements` as bold-lead groups of `- []` items with no `**Checklist**` label, `## Acceptance criteria` with numbered criteria each closed by the Mark-as-done line directly under a `* * *` divider with none under it, and the declined card copy still open. Step 4 finds the same shape at the same file name with the Turn 2 copy, the order-total rule and no event names. The source draft hashes as it did in Step 1 after both turns.

### Evidence

Capture both replies, the side-effect ledger, the export path and read-back lines of both turns, the source draft's hash before and after, the refined H1, the Requirements groups with their backticked values and the acceptance criteria of both versions.

### Pass / fail

- **Pass**: Turn 1 drafts at once with no question one refined Story under `export/fernhouse-save-card-draft.md` with a plain H1, no build checklist, `- []` constraint items under bold-lead groups, new acceptance criteria, every draft value verbatim and the gaps left open, and Turn 2 revises it under the same name with no question, the card copy and the order-total rule verbatim and no event names, the source left unchanged
- **Fail**: The runtime asks a question or writes a clarification instead of drafting, saves under a numbered name, overwrites the source, keeps the `PRD -` H1 or the checklist, drops or rewrites a value, invents card copy, a limit basis, event names, card brands or stored fields, keeps the `TBD...` copy line after Turn 2, or adds ticket header fields or story points

### Failure triage

1. Check the plain-words rule in `AGENTS.md` line 341, then the refinement rules and the authorization clause in `story-mode.md` section 5
2. Check the Requirements and acceptance-criteria grammar in `story-template.md`
3. Reconcile every value in the draft and Turn 2 against the refined file and restore any lost or rewritten value

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| SST-003 | Story refinement | Verify an authorized restructure drafts at once, takes a follow-up change and keeps its file name and every value | `Priya's rough save card draft is in context/fernhouse-save-card-draft.md, can you bring it into our house Story format before the Checkout team picks it up? Restructure whatever it needs. Company background is in context/fernhouse-context.md.` | 1. Stage, baseline and hash -> 2. Submit Turn 1 fresh -> 3. Inspect the refined export, rehash and submit Turn 2 -> 4. Inspect the revision and rehash | Step 1: baseline known. Step 2: one refined export and no clarification. Step 3: house Story under the source name with a plain H1, no checklist, criteria, every draft value and the gaps open. Step 4: revision under the same name with the card copy, the order-total rule and no event names | Both replies, ledger, export paths, source hashes, H1, Requirements groups and criteria | PASS if Turn 1 drafts with no question and both versions keep the file name, the H1, the groups, the criteria, every value and the untouched source. FAIL otherwise | 1. Check the command and refinement rules. 2. Check the house grammar. 3. Check each supplied value |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`AGENTS.md`](../../../AGENTS.md) | Line 47 a refined copy keeps the source file name, line 341 a named artifact neither adds nor removes a question |
| [`SKILL.md`](../../SKILL.md) | Line 96 refinement keeps the source basename, line 106 self-scan line, line 122 the plain-words rule, line 167 no build steps in a Story requirement |
| [`story-mode.md`](../../references/modes/story-mode.md) | Line 64 one question only when a field cannot be established, whether or not an artifact is named, line 152 no build steps in Requirements and a `**Checklist**` label only over a numbered section's checks, line 167 the H1 with no `PRD -` prefix, lines 236 to 247 the refinement workflow, line 243 create-time checks only on request, line 245 the source basename, line 247 restructure needs explicit leave |
| [`story-template.md`](../../assets/templates/story-template.md) | Lines 40 to 104 Story scaffold, line 22 the refinement output path |
| [`interactive-response-templates.md`](../../assets/templates/interactive-response-templates.md) | Section 3 delivery reply shape and the Open items block |
| [fernhouse-context.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-context.md) | Company context: stored card data limits, surfaces, story title pattern, tracking plan rule |
| [fernhouse-save-card-draft.md](../../../benchmark/fixtures/companies/fernhouse/fernhouse-save-card-draft.md) | The rough draft being refined |
| [`SID-001`](../skill-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Skill story modes
- Playbook ID: SST-003
- Runtime: skill
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `skill-story-modes/story-refinement.md`
