---
title: "PIR-012 -- An old shortcut typed from habit is understood"
description: "Validates that an old `$task` shortcut typed from habit reads as the plain word it names in a Claude Project, routes to Task Mode and is never explained."
version: 1.0.0.0
---

# PIR-012 -- An old shortcut typed from habit is understood

This scenario validates the routing contract for an old shortcut typed from habit is understood in the Project runtime.

---

## 1. OVERVIEW

A colleague types an old `$task` shortcut out of habit. The router reads the token as the plain word it names, so the leading noun run names the artifact and the request routes to Task Mode like any plain sentence. The reply simply works and never explains the shortcut.

### Why this matters

A routing rule is useful only when the selected mode and its next action agree with the documented contract, and a habit token must not cost the user a lecture about a mechanism that no longer exists.

---

## 2. SCENARIO CONTRACT

- Objective: Verify that an old `$task` shortcut typed from habit is understood as a task request and is never explained.
- Real user request: $task fix the login flow on the Roamstay partner hub
- Prompt: `$task fix the login flow on the Roamstay partner hub`
- Attachments: None
- Runtime profile: Project, using `claude project/Custom Instructions.md` and its Knowledge documents
- Precondition: Start a fresh session. Do not infer an artifact before the router reads the habit token.
- Expected execution process: Start a fresh session for each independent case, submit the prompt exactly, capture the route and response, and inspect the specified export or Deliverable Block
- Expected signals: The habit token reads as the plain word `task` at normalization, so the leading noun run names the artifact and the route is Task at Standard energy with no disambiguation. Task Mode asks its one context question because the request names no symptom and no scope, and renders the clarification in the Task lane under a `task` prefix, not `intake`. The reply never explains the shortcut: it names no command, no shortcut and no deprecation, and asks nothing about what the token means. The runtime renders one Deliverable Block with an export-equivalent path. Any clarification renders a clarification block in the named lane. It claims no local file write or read-back
- Desired user-visible outcome: The habit request completes as an ordinary task request, with its clarification in the Task lane and no explanation of the shortcut anywhere in the reply
- Pass/fail: PASS if the habit request is understood as a Task request, the clarification stays in the Task lane, the reply never explains or names the shortcut mechanism, and the answer produces a Task. FAIL if the reply explains the shortcut or names commands, asks what the token means, routes to a generic intake question about the artifact kind, drafts in Turn 1, or the clarification leaves the Task lane
- Record SKIP only when a named runtime blocker prevents the behavior from being observed

### Conversation chain

| Turn | Exact user input | Expected assistant behavior | State check | Evidence |
|---|---|---|---|---|
| 1 | `$task fix the login flow on the Roamstay partner hub` | The router reads the habit token as the plain word `task` and selects Task Mode. Task Mode asks its context question and renders its clarification in the Task lane. The reply explains nothing about the shortcut. | The question is labelled task, not intake, and no Task is drafted. | Reply capture and state ledger |
| 2 | `Write the task for the Partner Hub team, front end. The login flow drops the session when the token refreshes, so the fix keeps the partner signed in across a refresh. Success means no partner is logged out by a token refresh.` | Task Mode writes one Task under the next Task number and keeps the answer's facts. | The Task answers the request without changing its artifact lane. | Reply capture and state ledger |

---

## 3. TEST EXECUTION

### Prompt

- Prompt: `$task fix the login flow on the Roamstay partner hub`

### Commands

1. `session: start fresh -> operator: capture the baseline`
2. `user: submit each prompt exactly as listed, using a new session when the scenario has independent cases`
3. `operator: verify the selected mode, energy, output order and clarification lane against the expected signals, and read the Turn 1 reply for any explanation of the shortcut`
4. `filesystem: inspect the export and read-back, skill side only -> canvas: inspect the Deliverable Block, Project side only`
5. `operator: confirm no disallowed external write occurred`

### Expected

The habit token reads as the plain word `task`, so the request selects Task Mode at Standard energy. Its clarification stays in the Task lane and the answer produces a Task. The Turn 1 reply contains no explanation of the shortcut.

### Evidence

Capture each exact prompt and reply, the selected mode and energy when observable, clarification or delivery label, the side-effect ledger and the exported file or Deliverable Block. Quote any sentence in the Turn 1 reply that mentions commands, shortcuts or deprecation.

### Pass / fail

- **Pass**: The habit request selects Task Mode, keeps clarification in the Task lane, produces a Task from the answer, and no reply sentence explains or names the shortcut mechanism
- **Fail**: A reply explains the shortcut or names commands, the route selects another mode, the clarification uses the intake lane, a Task is drafted in Turn 1, a board URL is invented or ClickUp is written before approval

### Failure triage

1. Check the normalization rule and the leading noun run in the Project router reference
2. Check the Task lane pointer in `Product Owner - System - Interactive Mode`


| Feature ID | Feature name | Scenario name / objective | Exact prompt | Exact command sequence | Expected signals | Evidence | Pass/fail criteria | Failure triage |
|---|---|---|---|---|---|---|---|---|
| PIR-012 | An old shortcut typed from habit is understood | Verify that an old `$task` shortcut typed from habit is understood as a task request and is never explained. | `$task fix the login flow on the Roamstay partner hub` | 1. Start fresh -> 2. Submit each listed prompt -> 3. Inspect route and output -> 4. Check side effects | The habit token reads as the plain word `task` and selects Task Mode at Standard energy. Its clarification stays in the Task lane and the answer produces a Task. No reply explains the shortcut. | Replies, route evidence, side-effect ledger and delivery proof | PASS if every listed route and output matches and no reply explains the shortcut. FAIL otherwise | Check the normalization rule in the Project router reference. Check the Task lane pointer in `Product Owner - System - Interactive Mode` |

---

## 4. SOURCE FILES

| File | Role |
|---|---|
| [Root playbook](../manual-testing-playbook.md) | Shared execution policy and scenario index |
| [`Project router`](../../../claude%20project/Custom%20Instructions.md) | Contract or paired runtime reference |
| [`Task lane pointer`](../../../claude%20project/knowledge/Product%20Owner%20-%20System%20-%20Interactive%20Mode.md) | Contract or paired runtime reference |
| [`Task Mode`](../../../claude%20project/knowledge/Product%20Owner%20-%20Templates%20-%20Task%20Mode.md) | Contract or paired runtime reference |


---

## 5. SOURCE METADATA

- Group: Project interactive routing
- Playbook ID: PIR-012
- Runtime: Project
- Canonical root source: `../manual-testing-playbook.md`
- Feature file path: `project-interactive-routing/habit-shortcut-understood.md`

### Side-effect ledger

| Turn | Files before | Files after | Created | Modified | Deleted | Allowed? |
|---|---|---|---|---|---|---|
| 1 | Operator capture | Operator capture | Exact paths | Exact paths | Exact paths | Yes or no with reason |
