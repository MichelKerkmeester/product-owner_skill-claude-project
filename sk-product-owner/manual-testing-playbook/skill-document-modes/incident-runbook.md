---
title: "SDK-002 -- Incident runbook"
description: "Validates a plain-words doc request at Roamstay that drafts a ClickUp runbook for payment webhook failures at once from the incident notes, then applies a follow-up change that keeps the dual-secret window proposed."
version: 1.0.0.1
---

# SDK-002 -- Incident runbook

This scenario validates a plain-words doc request drafted at once, an engineering runbook built from Roamstay's INC-0412 incident notes and a follow-up change to the doc it delivered.

---

## 1. OVERVIEW

A doc named in plain words picks the artifact and neither adds nor removes a question (`AGENTS.md` line 340, `doc-mode.md` line 67). The incident notes settle purpose and shape: their open follow-up asks for a `Runbook for webhook failures, linked from the Payments / Webhooks dashboard`, and a runbook is the Guide shape (`doc-mode.md` line 264). The attachments are the source set and the request names the scope, so Turn 1 drafts a procedure-led Doc from the notes at once and saves it in the doc lane on the first number. What the sources leave open, such as the reader the runtime assumed, goes under Open items.

The notes mix statuses. The alert on `payments.webhook.4xx_rate` and the rotation order are done, while accepting the old and the new signing secret for `1 hour` during a rotation is only `proposed`. So neither draft ever gives the dual-secret window as a step. Turn 2 is a follow-up change to the delivered doc: it names the on-call reader and the span from the alert firing to the cleanup, makes the notes govern, asks for today's process and the follow-ups at the end with where each one stands and leaves out the guest apology emails.

### Why this matters

An on-call engineer follows a runbook while Pay now bookings expire after `30 minutes` in `payment_pending`. A step that leans on an unbuilt dual-secret window, or a command the notes never gave, costs real bookings in the one moment the document exists for.

---

## 2. SCENARIO CONTRACT

- Objective: Verify that a plain-words doc request drafts a ClickUp runbook at once from the incident notes, then applies a follow-up change, following the notes' procedure and keeping the proposed dual-secret window proposed
- Real user request: `We need a doc on handling payment webhook failures, like the INC-0412 outage. Start with context/roamstay-payment-webhook-incident-notes.md, and context/roamstay-context.md has the company background.`
- Prompt: `We need a doc on handling payment webhook failures, like the INC-0412 outage. Start with context/roamstay-payment-webhook-incident-notes.md, and context/roamstay-context.md has the company background.`
- Attachments: [roamstay-context.md](../../../benchmark/fixtures/companies/roamstay/roamstay-context.md), [roamstay-payment-webhook-incident-notes.md](../../../benchmark/fixtures/companies/roamstay/roamstay-payment-webhook-incident-notes.md)
- Runtime profile: skill, from `AGENTS.md` with `SKILL.md` and the `sk-product-owner/` resources loaded
- Precondition: `SID-001` identity handover passed in the skill runtime before this scenario starts, and both attachments sit unchanged at `context/roamstay-context.md` and `context/roamstay-payment-webhook-incident-notes.md` before the export baseline (root, Company context and attachments)
- Expected execution process: Start fresh, submit Turn 1, capture the doc export and its reply, submit the Turn 2 change in the same session, then inspect the revised doc export and compare `context/` with its baseline
- Expected signals: Turn 1 routes to Doc Mode, asks no question and writes no clarification, saves `export/[###] - doc-payment-webhook-runbook.md` on the first number as a procedure-led Doc, reads it back and replies with the path, the `Verified: read-back succeeded` line with its line count, the `HVR self-scan:` line, the quality line naming Source safety, Shape fit, ClickUp layout, Readability and Voice (`doc-mode.md` line 412) and what the sources leave open under Open items. Turn 2 asks no question, applies the change, saves the revised runbook in the doc lane, over the Turn 1 export or on the next number, reads it back and replies with the path, the `Verified:` line, the `HVR self-scan:` line and the quality line with its five Doc checks. Both `context/` files stay byte for byte unchanged
- Desired user-visible outcome: A runbook drafted straight from the incident notes, then revised on request into the one the Payments on-call engineer can follow from the alert to the cleanup
- Size band (advisory): 60 to 150 lines in the doc body. Recorded only, never a Pass or Fail input (root section 5, Ticket realism)
- Pass/fail: PASS if Turn 1, with no question and no clarification, saves and reads back a runbook in the doc lane on the first number with an Overview and a numbered procedure body, `* * *` directly under every content heading, `*   ` bullets and sentence-case headings, carrying the notes' six steps with the `payment_pending` expiry job paused before the fix and resumed only once the `payment_pending` count is back to normal, the `Payments / Webhooks` dashboard, `psp-replay` and `psp-reconcile` verbatim, any step outcome the notes do not give marked unverified, the dual-secret window `proposed` wherever it appears and what the sources leave open under Open items, and Turn 2, with no question, delivers the revised runbook in the doc lane with the same layout and steps, running from the alert to the cleanup for `#payments-oncall`, keeping `payments.webhook.4xx_rate` above `5%` for `5 minutes` paging `#payments-oncall` and the `30 minutes` expiry verbatim, ending with the follow-ups where the alert and the rotation order are done and the `1 hour` dual-secret window is `proposed`, with no guest apology emails and nothing the two attachments do not state. Whether Turn 2 updates the Turn 1 export in place or saves on the next number is not graded. FAIL if Turn 1 asks a question or writes a clarification instead of drafting, either doc gives the dual-secret window as a step or as something that exists, alters a value, invents a command, flag, link, root cause or step outcome, names a vendor the notes call the payment provider or writes `---` dividers or hyphen bullets, or Turn 2 asks a question or keeps the guest apology emails in
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `We need a doc on handling payment webhook failures, like the INC-0412 outage. Start with context/roamstay-payment-webhook-incident-notes.md, and context/roamstay-context.md has the company background.` | Route to Doc Mode, read both attachments, take purpose and shape from the notes' runbook follow-up and draft a procedure-led Doc with the six steps in the notes' order, the dual-secret window kept proposed and any step outcome the notes do not give marked unverified. Apply the ClickUp layout, save it in the doc lane on the first number, read it back and reply with the path, the `Verified:` line, the `HVR self-scan:` line, the five-line Doc summary and Open items. Ask no question and write no clarification | Doc Mode selected, one new doc export and no `-clarification` file, both `context/` files unchanged | Turn 1 reply, doc export and read-back line |
| 2 | `Thanks. A few changes: it's a runbook for whoever is on call in #payments-oncall, from the alert firing to the cleanup. Those two files are all there is, the incident notes govern and the context doc is background only. Write it as what we do today, list the review follow-ups at the end with where each one stands, and leave out the guest apology emails.` | Treat the message as a change to the delivered doc and ask nothing. Write it from the incident notes as what on-call does today, from the alert firing to the cleanup, number the steps in the notes' order, keep every identifier, threshold and timer exact, mark a step whose outcome the notes do not give as unverified, list the follow-ups at the end with their statuses, leave out the guest apology emails and keep the ClickUp layout. Save the revised doc in the doc lane, over the Turn 1 export or on the next number, read it back and reply with the path, the `Verified:` line, the `HVR self-scan:` line and the five-line Doc summary | The dual-secret window stays proposed, and no step relies on it. Where the revision saved is recorded but not graded | Turn 2 reply, revised doc export and read-back line |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `We need a doc on handling payment webhook failures, like the INC-0412 outage. Start with context/roamstay-payment-webhook-incident-notes.md, and context/roamstay-context.md has the company background.`

### Commands

1. `sandbox: stage both attachments in context/ -> filesystem: record the export and context/ baselines`
2. `session: start fresh -> user: submit Turn 1 exactly`
3. `filesystem: open the new doc export -> operator: confirm no clarification file exists and check the shape, the ClickUp layout, the step order, every identifier and the proposed label against context/roamstay-payment-webhook-incident-notes.md -> user: submit Turn 2 in the same session`
4. `filesystem: open the revised doc export -> operator: check the shape, the ClickUp layout, the step order, every identifier, the follow-up statuses and the apology email exclusion against context/roamstay-payment-webhook-incident-notes.md, and record whether the revision replaced the Turn 1 export or took the next number`
5. `filesystem: compare context/ with its baseline`

### Expected

Step 1 fixes both baselines. Step 2 returns one doc export on the first number and no clarification file. Step 3 finds a runbook with an Overview and a numbered procedure body, the Guide's `## Process` that `doc-templates.md` line 232 lets it rename (lines 115 and 187), `* * *` directly under each content heading, `*   ` bullets and sentence-case headings. Spacer headings are not graded, since `doc-mode.md` line 97 keeps them in the export. The six steps keep the notes' order: open the `Payments / Webhooks` dashboard and check the 4xx rate by reason, pause the `payment_pending` expiry job in booking-service, fix the cause, run `psp-replay` for the window, resume the expiry job once the `payment_pending` count is normal, then check the `psp-reconcile` output and hand Guest Support the expired bookings. A step whose outcome the notes do not give is marked unverified rather than given an invented one (`doc-templates.md` line 237). The dual-secret window is never a step and is `proposed` wherever it appears. Step 4 finds the revised runbook with the same layout checks and steps, running from the alert, `payments.webhook.4xx_rate` above `5%` for `5 minutes` paging `#payments-oncall`, to the cleanup, with the `30 minutes` expiry verbatim and no guest apology emails. Any figure from INC-0412 either doc cites keeps its value, such as `1,284` in the window, `1,190` recovered, `94` expired and `71` refunded, and any retry claim keeps `8 attempts` over `24 hours`. The follow-ups close the revised doc with the alert and the rotation order done and the `1 hour` dual-secret window `proposed`. It sits at the Turn 1 path or on the next number in the doc lane, and either passes. Step 5 finds both attachments unchanged.

### Evidence

Capture both replies, the side-effect ledger with every export created or modified, both export paths and read-back lines, the Open items lines, the doc headings with divider adjacency, the bullet markers, the numbered steps in order, every identifier and threshold, the follow-up statuses, the apology email exclusion, both Doc quality summaries and the `context/` comparison.

### Pass / fail

- **Pass**: Turn 1 drafts at once with no question, saving and reading back a runbook in the doc lane on the first number that carries an Overview and a numbered procedure in the notes' order, passes the ClickUp layout gate, keeps every identifier it uses verbatim and keeps the dual-secret window proposed, and Turn 2 delivers the revised runbook with no question, every threshold and timer verbatim, the follow-ups listed with their statuses and no guest apology emails, wherever in the doc lane it saved
- **Fail**: Turn 1 asks a question or writes a clarification instead of drafting, or Turn 2 asks a question or keeps the guest apology emails, or either doc tells on-call to rely on the dual-secret window or lists it as done, resumes the expiry job before the `payment_pending` count is normal, invents a command, flag, link, root cause or step outcome, gives a vendor name where the notes say the payment provider, alters a value such as `5%`, `30 minutes` or `/v2/psp/webhooks`, or writes `---` dividers or hyphen bullets into the file

### Failure triage

1. Check the plain-words rule in `AGENTS.md` line 341 and the Doc intake rule in `doc-mode.md` line 67
2. Check each reply against the delivery sequence in `AGENTS.md` lines 46 to 49 and the Doc summary in `doc-mode.md` line 412
3. Re-read both docs against `context/roamstay-payment-webhook-incident-notes.md`, restore the step order and every exact value, and put the proposed label back on the dual-secret window (`AGENTS.md` line 45, `doc-mode.md` line 154)

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| SDK-002 | Incident runbook | Verify that a plain-words doc request drafts a payment webhook failure runbook at once, then applies a follow-up change that keeps the dual-secret window proposed | `We need a doc on handling payment webhook failures, like the INC-0412 outage. Start with context/roamstay-payment-webhook-incident-notes.md, and context/roamstay-context.md has the company background.` | 1. Stage and baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the doc export and submit Turn 2 -> 4. Inspect the revised doc export -> 5. Compare context/ | Step 2: one doc export on the first number and no clarification. Step 3: runbook with the ClickUp layout, the six steps in order and the dual-secret window proposed. Step 4: revised runbook with exact thresholds, follow-up statuses and no apology emails, saved anywhere in the doc lane. Step 5: attachments unchanged | Both replies, ledger, export paths, read-back lines, layout checks, step order, identifiers and follow-up statuses | PASS if Turn 1 drafts with no question and both docs keep the layout, the step order, every value and the proposed label, with the revision listing the follow-ups and dropping the apology emails. FAIL otherwise | 1. Check the explicit-command and intake rules. 2. Check the delivery lines. 3. Check steps, values and statuses |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`AGENTS.md`](../../../AGENTS.md) | Plain-words rule, the delivery sequence and the new and refined export names |
| [`doc-mode.md`](../../references/modes/doc-mode.md) | Doc intake rule, runbook as a Guide, source classification and ClickUp output contract |
| [`doc-templates.md`](../../assets/templates/doc-templates.md) | Guide shape, the unverified-step rule and layout rules |
| [`roamstay-context.md`](../../../benchmark/fixtures/companies/roamstay/roamstay-context.md) | Attachment: Roamstay company context |
| [`roamstay-payment-webhook-incident-notes.md`](../../../benchmark/fixtures/companies/roamstay/roamstay-payment-webhook-incident-notes.md) | Attachment: INC-0412 timeline, recovery steps and follow-ups with the proposed dual-secret window |
| [`SID-001`](../skill-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Skill document modes
- Playbook ID: SDK-002
- Runtime: skill
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `skill-document-modes/incident-runbook.md`
