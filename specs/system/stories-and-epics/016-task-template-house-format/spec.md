---
title: "Feature Specification: Task template house format"
description: "Product Owner tasks take the house shape of three Creator chat tasks: `* * *` dividers, H2 Requirements behind a spacer heading, H4 context blocks, no divider between requirement sections, numbered or area sections and parts with state labels."
trigger_phrases:
  - "task template house format"
importance_tier: "normal"
contextType: "general"
---
<!-- SPECKIT_TEMPLATE_SOURCE: spec-core | v2.4 -->
# Feature Specification: Task template house format

<!-- SPECKIT_LEVEL: 1 -->
---

<!-- ANCHOR:metadata -->
## 1. METADATA

| Field | Value |
|-------|-------|
| **Level** | 1 |
| **Priority** | P1 |
| **Status** | Complete |
| **Created** | 2026-12-09 |
| **Branch** | `main` |
<!-- /ANCHOR:metadata -->

---

<!-- ANCHOR:problem -->
## 2. PROBLEM & PURPOSE

### Problem Statement
Michel writes Creator chat tasks by hand in a shape the task template does not produce, such as `FE - Creator - Chat - Header Changes`, `FE - Creator - Chat - Pin Multiple Messages` and `FE - Creator - Chat - Translation`. They use `* * *` dividers, `## Requirements` at H2, H4 context blocks and requirement sections opened by a numbered title or a bold area heading. The template wrote `---` dividers, `### Requirements`, bold context labels and a divider between groups. The format gate also failed the three tasks, because it read every `**Checklist**` as needing a divider under it and a numbered section as an H3 heading.

### Purpose
A new task written from the template has the house shape of the three reference tasks, and the gate passes that shape while still failing a Checklist outside any section.
<!-- /ANCHOR:problem -->

<!-- ANCHOR:measured-behavior -->
### Measured Behavior
```text
$ node "z — Claude Project Sync Loop/validate-output-format.cjs" --system product-owner <reference task copy>
Before the validator change: 16 errors across the three tasks, each a **Checklist** label reported outside a numbered section or with no divider under it
After: exit 0 on all three
```
<!-- /ANCHOR:measured-behavior -->

---

<!-- ANCHOR:scope -->
## 3. SCOPE

### In Scope
The seven structure points Michel chose:
- `## Requirements` at H2, with a `##   ` spacer heading above it
- `* * *` dividers in a task in place of `---`
- Context blocks as `#### **{Name}**` headings with a divider, including `#### **Open questions**`
- No divider between requirement sections, only under each section title
- Sections opened by `1\. **Title**` for a behavior sequence or `### **Area - Surface - Part**` for a component surface
- A section with more than one part uses bold state labels with a divider and plain-text sub-labels above each checklist

### Out of Scope
- Per-section Component and Flows lines, per-section screenshots, scope rules and writing style, which Michel did not choose
- The bold caps, missing blank lines and typos in the reference exports
- The feedback ticket, which keeps its own form, and the Bug report, which keeps `---`
- Bullet style, which stays `-` in a task

### Files to Change

| File Path | Change Type | Description |
|-----------|-------------|-------------|
| `benchmark/format/validate-output-format.cjs`, `../z — Claude Project Sync Loop/validate-output-format.cjs` | Modify | A task opens a section on a numbered title or a `### **` heading, and its Checklist needs no divider |
| `benchmark/format/fixtures/`, `benchmark/format/run_fixtures.sh` | Create and Modify | Two task fixtures and three runner checks |
| `sk-product-owner/assets/task-templates.md`, `references/task-mode.md` | Modify | Sections 2 to 5 of each in the new shape |
| `sk-product-owner/assets/examples/task/` | Modify | Five examples, the feedback ticket unchanged |
| `sk-product-owner/SKILL.md`, `README.md`, `references/story-mode.md`, `AGENTS.md`, `README.md` | Modify | Rules 10 and 11, the README sample, the H4 block names and the kernel version claims |
| `sk-product-owner/manual-testing-playbook/` | Modify | Scenarios that name the task shape or cite the changed lines |
| `claude project/` kernel, eight knowledge files, README and `SYNC.md` | Modify | Hand-written mirrors, kernel rule 4 at v1.2.26 and the parity note |
| `../z — Claude Project Sync Loop/systems.py` | Modify | The kernel rule 4 statement and two declared omitted lines |
<!-- /ANCHOR:scope -->

---

<!-- ANCHOR:requirements -->
## 4. REQUIREMENTS

### P0 - Blockers (MUST complete)

| ID | Requirement | Acceptance Criteria |
|----|-------------|---------------------|
| REQ-001 | The three reference tasks pass the gate | Both validators exit 0 on a copy of each |
| REQ-002 | The template and examples pass the gate | `validate-output-format.cjs --system product-owner <file>` exits 0 on each example and each extracted scaffold |
| REQ-003 | The gate still catches a stray Checklist | `task-checklist-scope-violation.md` exits 1 and a story Checklist with no divider still fails |

### P1 - Required (complete OR user-approved deferral)

| ID | Requirement | Acceptance Criteria |
|----|-------------|---------------------|
| REQ-004 | The gates hold | `run_gates.sh` prints `all 18 gates pass` and both fixture runners pass |
| REQ-005 | The Project carries the same shape | Residency passes and parity shows only the findings it shows at HEAD, in a scratch clone |
<!-- /ANCHOR:requirements -->

---

<!-- ANCHOR:success-criteria -->
## 5. SUCCESS CRITERIA

- **SC-001**: A task written from any of the four task scaffolds passes the gate in the house shape
- **SC-002**: A Checklist outside a numbered or area section still fails
<!-- /ANCHOR:success-criteria -->

---

<!-- ANCHOR:risks -->
## 6. RISKS & DEPENDENCIES

| Type | Item | Impact | Mitigation |
|------|------|--------|------------|
| Dependency | The shared validator and declaration live in the parent repository, beside a peer's uncommitted work | Two repositories change together | Run parity and residency in a sparse scratch clone with only this change |
| Risk | A single requirement section now always carries its number | Low | The gate reads the number as what opens a section, and the template says so |
<!-- /ANCHOR:risks -->

---

<!-- ANCHOR:questions -->
## 7. OPEN QUESTIONS

- None
<!-- /ANCHOR:questions -->

---
