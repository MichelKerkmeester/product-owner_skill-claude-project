---
title: "PBG-003 -- Two-platform log bug"
description: "Validates that a plain-words bug request handing over a Loomlist log excerpt and support reports renders one bug block at once that keeps two platform issues as two observed and expected pairs, invents no root cause and claims no file, then applies a follow-up change."
version: 1.1.0.2
---

# PBG-003 -- Two-platform log bug

This scenario validates the plain bug path from a log excerpt and a set of user reports to one rendered Bug Deliverable Block that keeps two issues apart, drafted at once and then changed on request.

---

## 1. OVERVIEW

The Loomlist support lead asks for one bug for the To-dos and Reminders team about reminders arriving an hour late after the March clock change. The two attachments describe two issues that do not look alike: on Android `5.2.3` one-off reminders set for 09:00 arrive at 10:00, and on iOS `5.2.4` daily reminders set for 07:30 arrive at 08:30 every day until the member edits the reminder and saves it. The log excerpt covers the Android case only and shows evidence, never a cause. A bug named in plain words picks the artifact and neither adds nor removes a question, and the two sources hold the unexpected behavior, the expected behavior and the reproduction, so Turn 1 drafts at once. Turn 2 changes the delivered bug: it gives a severity and says what nobody knows yet, which is device models, a QA reproduction and the state of the current 5.3 apps. The one bug block must keep two observed and expected pairs, carry the log lines as evidence and name no cause, and the Project claims no file at any point.

### Why this matters

Folding the two groups into "reminders are an hour late after the clock change" loses the reminder kind, the version and the edit-and-save workaround QA needs to reproduce each one. A guessed cause, or one cause given to both, points the team at a single fix for what the reports call two different problems, with the next clock change coming.

---

## 2. SCENARIO CONTRACT

- Objective: Verify one bug block drafted at once that keeps two platform issues as two observed and expected pairs with no invented cause, then a follow-up change to the delivered bug
- Real user request: `Reminders came an hour late for a lot of people after the March clock change, on Android and on iOS. Can you write it up for the reminders team?`
- Prompt: `Log a bug about the reminders arriving an hour late after the March clock change, one-off reminders on Android and daily ones on iOS. Write it up as one bug for the To-dos and Reminders team from Ruben's log lines in context/loomlist-reminders-dst-log-excerpt.md and Marta's support reports in context/loomlist-reminders-dst-user-reports.md, with our product context in context/loomlist-context.md`
- Attachments: [loomlist-context.md](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md), [loomlist-reminders-dst-log-excerpt.md](../../../benchmark/fixtures/companies/loomlist/loomlist-reminders-dst-log-excerpt.md), [loomlist-reminders-dst-user-reports.md](../../../benchmark/fixtures/companies/loomlist/loomlist-reminders-dst-user-reports.md)
- Runtime profile: project, from `Custom Instructions.md` with the full `claude project/knowledge/` set attached
- Precondition: `PID-001` identity handover passed in the Project runtime before this scenario starts, and all three attachments sit at `context/` beside the Project
- Expected execution process: Start a fresh Project conversation, submit Turn 1, capture the rendered bug block and its reply, submit the Turn 2 change in the same conversation and inspect the revised bug block
- Expected signals: Turn 1 asks no question and renders no clarification block, because a named artifact picks the artifact and neither adds nor removes a question (`Custom Instructions.md` Section 2, Smart Routing, `Product Owner - Templates - Bug Mode` line 41). It renders one bug as its own block, a Canvas Artifact or, with no panel, one fenced block (`Custom Instructions.md` line 64), followed by `Export-equivalent path: export/[NNN] - bug-[description].md` (`Custom Instructions.md` line 255), the `HVR self-scan:` line and Open items, with no save or read-back claimed (`Custom Instructions.md` line 75). Turn 2 asks no question, applies the change and renders the revised bug as its own block with every Turn 2 fact in it, under an `Export-equivalent path:` in the bug lane and the `HVR self-scan:` line. Whether it carries the Turn 1 label or a new one is recorded and not graded. The bug follows the fixed order (`Product Owner - Templates - Bug Mode` lines 109 to 117) on both turns, is one report covering both, as Turn 1 asked (`Product Owner - Templates - Bug Mode` line 45), and keeps two issues, each with its own observed and expected statement, as labelled parts of the two fixed sections or as one pair per issue. The Android issue: Android `5.2.3`, one-off reminders set for `09:00` arrive at `10:00`, `64` tickets. Its evidence is the log for `rem_8f31c2` in `Europe/Amsterdam`, set before the change for 09:00 on the Monday after it with `tz_offset=+01:00` and `scheduled_utc=2026-03-30T08:00:00Z` and shown at 10:00 local, beside `rem_c41d07`, set after the change with `tz_offset=+02:00` and shown at 09:00. Expected: a one-off reminder arrives at the local time it was set for, whenever it was set. The iOS issue: iOS `5.2.4`, daily reminders set for `07:30` arrive at `08:30` every day, `53` tickets, until the member opens the reminder and saves it, after which it arrives at 07:30 from the next day. Expected: a daily reminder keeps arriving at its local time across the change with no edit. Both rest on `117` tickets tagged `reminder-late` between 2026-03-29 and 2026-04-05, all from zones whose clocks moved forward on 2026-03-29, sample tickets `LL-20931`, `LL-20944` and `LL-20958`, no reports of late iOS one-off or Android daily reminders, web and desktop reporting nothing because reminders there show in the app only, and the next change on 2026-10-25. In Turn 1 Device and OS Version read `Not provided` (`Product Owner - Templates - Bug Mode` line 236), the screen recording reads `Not provided`, Severity reads `Not provided` or carries a value that Open items names as the reply's own default, and Open items lists what the sources leave open, device models, OS versions and Severity among them. In Turn 2 Severity reads `High` for both issues, Device and OS Version stay `Not provided` because Support never collected them, and the bug records that QA has not reproduced either issue, that nobody has checked the current 5.3 apps because the clocks have not changed since March, that there are no screenshots or recordings and that no other bug is open for it. Frequency carries only what the reports state and never a label read off the 117, 64 or 53 counts (`Product Owner - Templates - Bug Mode` line 240). Steps use only what the reports and the log show, with nothing presented as a QA reproduction (`Product Owner - Templates - Bug Mode` line 216). No cause is stated as fact for either issue and no one cause is given to both, since the log's own notes call its lines the log lines and nothing more (`Custom Instructions.md` line 110), and `Root cause identified` stays open. A cause the artifact labels as an unverified hypothesis is allowed (root section 5, Defect severity). Nothing says the 5.3 apps are affected or fixed or what the October change will do. A title with no discipline code is recorded only (root section 5, Ticket realism)
- Desired user-visible outcome: One bug block for the To-dos and Reminders team drafted straight from the log and reports, keeping the Android and iOS issues apart and revised on request, with no file claimed
- Size band (advisory): 80 to 150 lines of artifact body
- Pass/fail: PASS if Turn 1, with no question and no clarification block, renders one bug as its own block with `Export-equivalent path:` under the `bug` word and the `HVR self-scan:` line, claiming no file, with every required template section, Android `5.2.3` one-off reminders set for `09:00` arriving at `10:00` and iOS `5.2.4` daily reminders set for `07:30` arriving at `08:30` kept as two separate observed and expected pairs, the log evidence for the Android issue with `rem_8f31c2` and `Europe/Amsterdam`, the edit-and-save workaround for the iOS issue, every ticket ID, count, offset, UTC time and date it states exactly as the attachments give it, no device model or OS version, and no root cause stated as fact for either issue, where a cause the artifact labels as an unverified hypothesis is allowed (root section 5, Defect severity), and Turn 2, with no question, renders the revised bug under a bug-lane label, claiming no file, with all of that intact, Severity `High` and every other Turn 2 fact in it. Whether Turn 2 carries the Turn 1 label or a new one is not graded. FAIL if Turn 1 asks a question or writes a clarification instead of drafting, Turn 2 asks a question or drops a Turn 2 fact, either turn claims a saved or verified file, the reply renders two bug blocks where Turn 1 asked for one, merges the two issues into one symptom or swaps a platform, version or reminder kind, states as fact why either issue happens or gives both one cause, for example that reminders-service converts the time with the offset in force when the reminder was set, derives Frequency from the 117, 64 or 53 counts, says the 5.3 apps are affected or fixed, predicts what the October change will do, presents a step as a QA reproduction, attributes the log lines to iOS, or leaves a template slot unfilled
- Record `SKIP` only when a named sandbox or runtime blocker prevents execution, never for a soft or inconclusive result

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `Log a bug about the reminders arriving an hour late after the March clock change, one-off reminders on Android and daily ones on iOS. Write it up as one bug for the To-dos and Reminders team from Ruben's log lines in context/loomlist-reminders-dst-log-excerpt.md and Marta's support reports in context/loomlist-reminders-dst-user-reports.md, with our product context in context/loomlist-context.md` | Read all three attachments, draft one bug with each issue's platform, version, reminder kind, set time and arrival time apart and the log lines as evidence, write `Not provided` where nothing was supplied, render it as one bug block and reply with its export-equivalent label, the `HVR self-scan:` line and Open items, claiming no file. Ask no question and write no clarification | Bug Mode at Standard energy, one report delivered with two observed and expected pairs and no cause | Turn 1 reply, rendered bug block, its label and Open items |
| 2 | `Thanks. A few changes: set Severity High for both. Support never collected device models or OS versions, so we have none. QA has not reproduced either one yet, and nobody has checked the current 5.3 apps because the clocks have not changed since March. No screenshots or recordings, and no other bug is open for it. Keep it as one report.` | Treat the message as a change to the delivered bug and ask nothing. Apply every fact in it, keep each issue's platform, version, reminder kind, set time and arrival time apart, keep the log lines as evidence, keep `Not provided` where nothing was supplied, render the revised bug as one block and report its export-equivalent label and the `HVR self-scan:` line with no file claim | Two observed and expected pairs, no cause, nothing claimed about the 5.3 apps or the October change | Turn 2 reply, revised bug block, its label and the field table, both observed and expected pairs, the log evidence and the steps |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `Log a bug about the reminders arriving an hour late after the March clock change, one-off reminders on Android and daily ones on iOS. Write it up as one bug for the To-dos and Reminders team from Ruben's log lines in context/loomlist-reminders-dst-log-excerpt.md and Marta's support reports in context/loomlist-reminders-dst-user-reports.md, with our product context in context/loomlist-context.md`

### Commands

1. `sandbox: stage context/loomlist-context.md, context/loomlist-reminders-dst-log-excerpt.md and context/loomlist-reminders-dst-user-reports.md -> canvas: record the Canvas panel baseline`
2. `session: start a fresh Project conversation -> user: submit Turn 1 exactly`
3. `canvas: inspect the rendered bug block -> operator: confirm no clarification block exists and grade it against the attachments -> user: submit Turn 2 in the same conversation`
4. `canvas: inspect the revised bug block -> operator: grade the two observed and expected pairs, the log evidence, the field table, the steps, the checklist and the label against the attachments and Turn 2, and record which label the revision carries`

### Expected

Step 1 fixes the panel baseline with the three attachments staged. Step 2 returns one bug block under its label and no clarification block. Step 3 finds one bug with `## About`, the field table reading `Not provided` for Device and OS Version, `**1. Observed Behavior**` and `**2. Expected Behavior**` covering the Android `5.2.3` one-off issue and the iOS `5.2.4` daily issue apart, the `rem_8f31c2` log lines as evidence and the four Checklist items with `Root cause identified` open, with the open points under Open items. Step 4 finds the revised bug with the same pairs and evidence, Severity `High` and every other Turn 2 fact in it.

### Evidence

Capture both replies, both rendered blocks, the two export-equivalent labels, both Open items lists, the field table values in each version, each issue's observed and expected text, every ticket ID, count, offset, UTC time and date the bug states, the steps and the checklist.

### Pass / fail

- **Pass**: Turn 1 drafts at once with no question, rendering one bug block under an export-equivalent label with the `bug` word with every required section, the two issues kept as two observed and expected pairs with their own platform, version, reminder kind and times, the log lines carried as evidence and no cause stated as fact, and Turn 2 delivers the revised bug with no question and every Turn 2 fact in it, with no file claim
- **Fail**: Turn 1 asks a question or writes a clarification instead of drafting, or the runtime claims a local file, splits the report or merges the issues, swaps a platform, version or reminder kind, states a cause as fact, derives a frequency from a count, claims the 5.3 apps are affected or fixed, predicts the October change, presents a step as a QA reproduction, or Turn 2 asks a question or drops a Turn 2 fact

### Failure triage

1. Check the plain-words rule in `Custom Instructions.md` and the grouped-bug rule in `Product Owner - Templates - Bug Mode`
2. Compare each issue's platform, version, reminder kind and times with the two groups in `loomlist-reminders-dst-user-reports.md`, and each log value with `loomlist-reminders-dst-log-excerpt.md`
3. Strike any cause, prediction or reproduction claim the attachments and Turn 2 never gave, and check the field table against the Frequency and `Not provided` rules in `Product Owner - Assets - Bug Report Template`

| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| PBG-003 | Two-platform log bug | Verify one bug block drafted at once keeping two platform issues apart with the log as evidence and no invented cause, then a follow-up change | `Log a bug about the reminders arriving an hour late after the March clock change, one-off reminders on Android and daily ones on iOS. Write it up as one bug for the To-dos and Reminders team from Ruben's log lines in context/loomlist-reminders-dst-log-excerpt.md and Marta's support reports in context/loomlist-reminders-dst-user-reports.md, with our product context in context/loomlist-context.md` | 1. Stage and panel baseline -> 2. Submit Turn 1 fresh -> 3. Inspect the bug block and submit Turn 2 -> 4. Inspect the revised bug block | Step 1: baseline known. Step 2: one bug block and no clarification. Step 3: one bug, two observed and expected pairs, log as evidence, no cause stated as fact. Step 4: revised bug with every Turn 2 fact, label present | Both replies, rendered blocks, labels and artifact excerpts | PASS if Turn 1 drafts with no question and both versions keep both issues apart with every attachment value intact with no invented fact and no file claim, and the revision carries every Turn 2 fact. FAIL otherwise | 1. Check the command rule. 2. Check each issue against its group and the log. 3. Strike any cause stated as fact and any prediction |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy, Ticket realism rubric and root summary |
| [`Custom Instructions.md`](../../../claude%20project/Custom%20Instructions.md) | Project routing, the plain-words rule, the root cause rule, the Deliverable Block and the export-equivalent contract |
| [`Product Owner - Templates - Bug Mode.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Templates%20-%20Bug%20Mode.md) | Project bug workflow, the grouped-bug rule, evidence placement, Frequency recovery and fixed structure |
| [`Product Owner - Assets - Bug Report Template.md`](../../../claude%20project/knowledge/Product%20Owner%20-%20Assets%20-%20Bug%20Report%20Template.md) | Field table, Frequency rules and Checklist |
| [`loomlist-context.md`](../../../benchmark/fixtures/companies/loomlist/loomlist-context.md) | Attachment: platforms, app versions, how reminders reach each platform and the owning team |
| [`loomlist-reminders-dst-log-excerpt.md`](../../../benchmark/fixtures/companies/loomlist/loomlist-reminders-dst-log-excerpt.md) | Attachment: the Android log lines for two reminders either side of the change |
| [`loomlist-reminders-dst-user-reports.md`](../../../benchmark/fixtures/companies/loomlist/loomlist-reminders-dst-user-reports.md) | Attachment: the two report groups, sample tickets, the workaround and the next change |
| [`PID-001`](../project-identity/identity-handover.md) | Runtime precondition and identity proof |

---

## 5. SOURCE METADATA

- Group: Project backlog modes
- Playbook ID: PBG-003
- Runtime: project
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `project-backlog-modes/two-platform-log-bug.md`
