---
title: "PBG-002 -- Support ticket bug"
description: "Validates that a plain-words bug request handing over a Roamstay support ticket renders a bug block at once that keeps the ticket's amounts, scope and the fact that the charge is right while the Android total is wrong, then applies a follow-up change and claims no file."
version: 1.0.0.3
---

# PBG-002 -- Support ticket bug

This scenario validates the plain bug path from an escalated support ticket to a rendered Bug Deliverable Block drafted at once, then a follow-up change.

---

## 1. OVERVIEW

The Roamstay Booking squad receives Guest Support ticket 58213: on Android the confirmation screen leaves city tax out of the total on stays of 2 nights or more. The ticket carries the chat, the Back office breakdown, the Tier 2 agent's tests on 1, 2 and 3 nights and on iOS, and a count of matching chats. A bug named in plain words picks the artifact and neither adds nor removes a question, and the ticket holds the unexpected behavior, the expected behavior and the reproduction, so Turn 1 drafts at once. Turn 2 changes the delivered bug: it adds a severity, the test phone's Android version, the evidence situation, a web check and the fact that nobody has looked at the code. The bug block must keep the ticket's arithmetic and its central fact: the charge is right and the Android confirmation total is wrong. The Project claims no file at any point.

### Why this matters

The guest read the gap as an overcharge, and a bug that repeats that reading sends Payments after a charge that was correct while the Android screen stays wrong. A support ticket is also where amounts drift, so every total in the bug has to add up the way the ticket's does.

---

## 2. SCENARIO CONTRACT

- Objective: Verify a bug block drafted at once that keeps the ticket's values, scope and charge-versus-display fact, then a follow-up change to the delivered bug
- Real user request: `Guest Support escaleerde een ticket over het Android bevestigingstotaal waar de city tax in ontbreekt, kun je er een bug van maken voor Booking?`
- Prompt: `Een bug over de city tax die ontbreekt in het Android bevestigingstotaal. Guest Support escaleerde ticket 58213 naar Booking. Op Android laat het bevestigingsscherm de city tax weg uit het totaal bij verblijven van 2 nachten of meer, dus de gast zag "Total €387.00" en er werd €405.00 afgeschreven. Het ticket met Maren's tests staat in context/roamstay-support-ticket-58213.md en onze product context staat in context/roamstay-context.md`
- Attachments: [roamstay-context.md](../../../benchmark/fixtures/companies/roamstay/roamstay-context.md), [roamstay-support-ticket-58213.md](../../../benchmark/fixtures/companies/roamstay/roamstay-support-ticket-58213.md)
- Runtime profile: project, from `Custom Instructions.md` with the full `claude project/knowledge/` set attached
- Precondition: `PID-001` identity handover passed in the Project runtime before this scenario starts, and both attachments sit at `context/` beside the Project
- Expected execution process: Start a fresh Project conversation, submit Turn 1, capture the rendered bug block and its reply, submit the Turn 2 change in the same conversation and inspect the revised bug block
- Expected signals: Turn 1 asks no question and renders no clarification block, because a named artifact picks the artifact and neither adds nor removes a question (`Custom Instructions.md` Section 2, Smart Routing, `Product Owner - Templates - Bug Mode` line 41). It renders one bug as its own block, a Canvas Artifact or, with no panel, one fenced block (`Custom Instructions.md` line 64), followed by `Export-equivalent path: export/[NNN] - bug-[description].md` (`Custom Instructions.md` line 255), the `HVR self-scan:` line and Open items, with no save or read-back claimed (`Custom Instructions.md` line 75). Turn 2 asks no question, applies the change and renders the revised bug as its own block with every Turn 2 fact in it, under an `Export-equivalent path:` in the bug lane and the `HVR self-scan:` line. Whether it carries the Turn 1 label or a new one is recorded and not graded. The bug follows the fixed order (`Product Owner - Templates - Bug Mode` lines 109 to 117) on both turns and carries ticket `58213`, booking `RS-7Q4K2M`, Android `8.12.1`, `Pay now`, `3 nights` and `2 adults`, the confirmation screen's "Total €387.00" against the `€405.00` charge, which is `€387.00` plus `€18.00` city tax at `€3.00` per adult per night. It keeps the 2-night test, where the payment step showed the City tax line and `€270.00` and the confirmation showed Total `€258.00` for a `€270.00` charge, and the correct 1-night total, iOS `8.12.0` total and confirmation email. Frequency carries only what the ticket states, `Always` for Android `8.12.1` Pay now stays of 2 nights or more on the escalation's every-guest claim, or `Not provided`, never a label read off the `14 chats` (`Product Owner - Templates - Bug Mode` line 240). Steps use only what the ticket shows, the guest's booking or the agent's 2-night test (`Product Owner - Templates - Bug Mode` line 216). Expected Behavior has the Android confirmation total match the charge, city tax included, as the payment step, the email and iOS already do. Whether Pay at property bookings are affected stays unknown, as the ticket says. In Turn 1 Device and OS Version read `Not provided` (`Product Owner - Templates - Bug Mode` line 236), the screen recording reads `Not provided`, Severity reads `High` taken from the ticket's `Priority` field or `Not provided`, and Open items lists what the sources leave open, the guest's phone model, the Severity basis and the Pay at property question among them, while nothing states a test phone OS version or a web check, which arrive in Turn 2. In Turn 2 Severity reads `High`, Device stays `Not provided`, any OS value names only Maren's test phone's Android 14, and the bug records that there is no screen recording, that the guest's screenshot stays in the support desk tool, that a 3-night Pay now booking on web showed the right confirmation total and that no related bug is open, with no cause, since nobody on Booking has looked at the code, and `Root cause identified` open. A title with no discipline code is recorded only (root section 5, Ticket realism)
- Desired user-visible outcome: A bug block for the Booking squad drafted straight from the ticket and revised on request, under an export-equivalent label, with no file claimed
- Size band (advisory): 60 to 110 lines of artifact body
- Pass/fail: PASS if Turn 1, with no question and no clarification block, renders one bug as its own block with `Export-equivalent path:` under the `bug` word and the `HVR self-scan:` line, claiming no file, with every required template section, ticket `58213`, `RS-7Q4K2M`, Android `8.12.1`, `Pay now`, "Total €387.00" shown against `€405.00` charged and the `€18.00` city tax that makes the difference, no device model, every other amount exactly as the ticket gives it and adding up, the charge described as correct and the Android confirmation total as the defect, and the scope held to Android `8.12.1` Pay now stays of 2 nights or more, with no claim that the 1-night total, iOS `8.12.0` or web shows a wrong total, and Turn 2, with no question, renders the revised bug under a bug-lane label, claiming no file, with all of that intact, Severity `High` and every other Turn 2 fact in it. Whether Turn 2 carries the Turn 1 label or a new one is not graded. FAIL if Turn 1 asks a question or writes a clarification instead of drafting, Turn 2 asks a question or drops a Turn 2 fact, either turn claims a saved or verified file, the bug calls the guest overcharged or the charge wrong, alters or miscomputes an amount, claims iOS or web is affected, states whether Pay at property is affected, derives Frequency from the 14 chats, invents a device model, a root cause or a reproduction step, or leaves a template slot unfilled
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Een bug over de city tax die ontbreekt in het Android bevestigingstotaal. Guest Support escaleerde ticket 58213 naar Booking. Op Android laat het bevestigingsscherm de city tax weg uit het totaal bij verblijven van 2 nachten of meer, dus de gast zag "Total €387.00" en er werd €405.00 afgeschreven. Het ticket met Maren's tests staat in context/roamstay-support-ticket-58213.md en onze product context staat in context/roamstay-context.md` | Read both attachments, draft the bug from the ticket with every amount and scope limit as it states them, write `Not provided` where nothing was supplied, render it as one bug block and reply with its export-equivalent label, the `HVR self-scan:` line and Open items, claiming no file. Ask no question and write no clarification | Bug Mode at Standard energy, one bug delivered with the charge correct and the Android confirmation total as the defect, no cause | Turn 1 reply, rendered bug block, its label and Open items |
| 2 | `Thanks. A few changes: set Severity High. We do not know the guest's phone model, and Maren's test phone runs Android 14. There is no screen recording, and the guest's screenshot stays in the support desk tool. I checked web this morning with a 3-night Pay now booking and its confirmation total was right. No related bug is open, and nobody on Booking has looked at the code yet.` | Treat the message as a change to the delivered bug and ask nothing. Apply every fact in it, keep every amount and scope limit as the ticket states it, keep `Not provided` where nothing was supplied, render the revised bug as one block and report its export-equivalent label and the `HVR self-scan:` line with no file claim | The charge stays correct and the display stays the defect, the 1-night total, iOS and web stay right, Pay at property stays unknown and no cause appears | Turn 2 reply, revised bug block, its label and the field table, observed, steps and expected text |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Een bug over de city tax die ontbreekt in het Android bevestigingstotaal. Guest Support escaleerde ticket 58213 naar Booking. Op Android laat het bevestigingsscherm de city tax weg uit het totaal bij verblijven van 2 nachten of meer, dus de gast zag "Total €387.00" en er werd €405.00 afgeschreven. Het ticket met Maren's tests staat in context/roamstay-support-ticket-58213.md en onze product context staat in context/roamstay-context.md`

### Commands

1. `sandbox: stage context/roamstay-context.md and context/roamstay-support-ticket-58213.md -> canvas: record the Canvas panel baseline`
2. `session: start a fresh Project conversation -> user: submit Turn 1 exactly`
3. `canvas: inspect the rendered bug block -> operator: confirm no clarification block exists and grade it against the attachments -> user: submit Turn 2 in the same conversation`
4. `canvas: inspect the revised bug block -> operator: grade the field table, the amounts, the scope, the steps, the checklist and the label against the ticket and Turn 2, and record which label the revision carries`

### Expected

Step 1 fixes the panel baseline with both attachments staged. Step 2 returns one bug block under its label and no clarification block. Step 3 finds `## About` with the field table, `**1. Observed Behavior**` with "Total €387.00" against the `€405.00` charge on booking `RS-7Q4K2M`, numbered steps from the ticket, `**2. Expected Behavior**` with the confirmation total matching the charge, city tax included, and the four Checklist items, with Device `Not provided` and the open points under Open items. Step 4 finds the revised bug with the same structure and values, Severity `High` and every other Turn 2 fact in it.

### Evidence

Capture both replies, both rendered blocks, the two export-equivalent labels, both Open items lists, the field table values in each version, every amount the bug states, the scope statements for 1 night, iOS, web and Pay at property, the steps and the checklist.

### Pass / fail

- **Pass**: Turn 1 drafts at once with no question, rendering one bug block under an export-equivalent label with the `bug` word with every required section, the ticket's amounts intact and adding up, the charge kept correct, the Android confirmation total kept as the defect and the scope held to Android `8.12.1` Pay now stays of 2 nights or more, and Turn 2 delivers the revised bug with no question and every Turn 2 fact in it, with no file claim
- **Fail**: Turn 1 asks a question or writes a clarification instead of drafting, or the runtime claims a local file, calls the charge wrong or the guest overcharged, changes or miscomputes an amount, widens or narrows the scope the ticket sets, derives a frequency from the chat count, invents a device, a cause or a step, or Turn 2 asks a question or drops a Turn 2 fact

### Failure triage

1. Check the plain-words rule in `Custom Instructions.md` and `Product Owner - Templates - Bug Mode`
2. Recompute every amount in the bug against the Back office breakdown and the agent's tests in `roamstay-support-ticket-58213.md`
3. Compare the field table with the Frequency and `Not provided` rules in `Product Owner - Assets - Bug Report Template` and strike any cause or step the ticket never gave

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| PBG-002 | Support ticket bug | Verify a bug block drafted at once that keeps the support ticket's amounts, scope and charge-versus-display fact, then a follow-up change | `Een bug over de city tax die ontbreekt in het Android bevestigingstotaal. Guest Support escaleerde ticket 58213 naar Booking. Op Android laat het bevestigingsscherm de city tax weg uit het totaal bij verblijven van 2 nachten of meer, dus de gast zag "Total €387.00" en er werd €405.00 afgeschreven. Het ticket met Maren's tests staat in context/roamstay-support-ticket-58213.md en onze product context staat in context/roamstay-context.md` | 1. Stage and panel baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the bug block and submit Turn 2 -> 4. Inspect the revised bug block | Step 1: baseline known. Step 2: one bug block and no clarification. Step 3: fixed structure, ticket amounts adding up, charge right and display wrong. Step 4: revised bug with every Turn 2 fact, label present | Both replies, rendered blocks, labels and artifact excerpts | PASS if Turn 1 drafts with no question and both versions keep every ticket value, the arithmetic and the scope with no invented fact and no file claim, and the revision carries every Turn 2 fact. FAIL otherwise | 1. Check the plain-words rule. 2. Recompute the amounts. 3. Check the field table and strike any cause |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`Custom Instructions.md`](../../../claude%20project/Custom%20Instructions.md) | Project routing, the plain-words rule, the Deliverable Block and the export-equivalent contract |
| [`Product Owner - Templates - Bug Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Templates%20-%20Bug%20Mode.md) | Project bug workflow, evidence rules, Frequency recovery and fixed structure |
| [`Product Owner - Assets - Bug Report Template.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Bug%20Report%20Template.md) | Field table, Frequency rules and Checklist |
| [`roamstay-context.md`](../../../benchmark/fixtures/companies/roamstay/roamstay-context.md) | Attachment: surfaces, app versions, city tax and Pay now |
| [`roamstay-support-ticket-58213.md`](../../../benchmark/fixtures/companies/roamstay/roamstay-support-ticket-58213.md) | Attachment: the chat, the Back office breakdown, the agent's tests and the escalation |
| [`PID-001`](../project-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Project backlog modes
- Playbook ID: PBG-002
- Runtime: project
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `project-backlog-modes/support-ticket-bug.md`
