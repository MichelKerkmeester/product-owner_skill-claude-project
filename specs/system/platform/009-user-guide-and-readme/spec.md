---
title: "Feature Specification: Product Owner user guide and README alignment"
description: "Product Owner's USER-GUIDE.md is reworked in the house style, and its README takes the shared front-page parts of the Muesli and HolyArrs READMEs."
trigger_phrases:
  - "product owner user guide"
  - "product owner readme alignment"
importance_tier: "normal"
contextType: "documentation"
---
<!-- SPECKIT_TEMPLATE_SOURCE: spec-core | v2.4 -->
# Feature Specification: Product Owner user guide and README alignment

<!-- SPECKIT_LEVEL: 1 -->
---

<!-- ANCHOR:metadata -->
## 1. METADATA

| Field | Value |
|-------|-------|
| **Level** | 1 |
| **Priority** | P2 |
| **Status** | Complete |
| **Created** | 2026-12-02 |
| **Branch** | `main` of the folder's own repository, uncommitted |
<!-- /ANCHOR:metadata -->

---

<!-- ANCHOR:problem -->
## 2. PROBLEM & PURPOSE

### Problem Statement
On 2026-12-02 the operator chose a user guide for every public repository, the README shared parts aligned and the existing guides aligned to the house style. This repository had a `USER-GUIDE.md` of 259 lines that opened on the connector route and kept terminal setup, updating and the checks in the README. Its README already opened on `## 1. 📝 OVERVIEW`, but had no nav line under it and used bold lines for its FAQ questions and troubleshooting entries.

### Purpose
Anyone who clones this repository finds a guide for what they do themselves: setup for a claude.ai Project and for a terminal agent, the ClickUp and Figma connections, everyday requests, checks, updating and troubleshooting. The README opens like the Muesli and HolyArrs front pages.
<!-- /ANCHOR:problem -->

<!-- ANCHOR:measured-behavior -->
### Measured Behavior
```text
$ wc -l USER-GUIDE.md   (before)
259 USER-GUIDE.md

$ grep -n '^## 1\.' README.md   (before)
11:## 1. 📝 OVERVIEW

$ grep -c '^\*\*Q: ' README.md   (before)
10

$ bash benchmark/gates/run_gates.sh   (before, as the tree stands)
2 of 18 gates failed
```
The two failures are `vendor sync` and `skilled packet contract`. The README says a healthy tree ends with `all 18 gates pass`. This working tree also holds an untracked `.skilled/` folder from another session, which the gates read as a shared skill folder.
<!-- /ANCHOR:measured-behavior -->

---

<!-- ANCHOR:scope -->
## 3. SCOPE

### In Scope
- Rework `USER-GUIDE.md` in the house style of the HolyArrs, Muesli, Prompt Improver and Media Editor guides, keeping every fact it had and adding only facts from this repository's own files.
- Add a nav line under the README's first heading.
- Turn the FAQ questions and troubleshooting entries into `###` headings.
- Point the README's references to the guide at the renumbered sections.

### Out of Scope
- A "What you get" or "Make it yours" section. The README's existing sections already cover both, and a new section would renumber fourteen sections and their references.
- The unnumbered `## Requirements` line. It sits inside a fenced Story example, so it is not a heading.
- The Project mirror of the guide and the Sync Loop declaration. Another session owns the files around them.
- A commit or a push.
- Rebuilding `mcp-code-mode/mcp-server` after its lockfile pull. It is an install, so it waits for the operator.

### Files to Change

| File Path | Change Type | Description |
|-----------|-------------|-------------|
| `USER-GUIDE.md` | Modify | Guide for anyone who cloned the repository |
| `README.md` | Modify | Nav line, `###` headings and corrected guide section references |
| `specs/system/platform/009-user-guide-and-readme/` | Create | This packet |
| `mcp-browser-use/` (4 files), `mcp-code-mode/mcp-server/package-lock.json`, `vendor.json` | Modify | Vendored skills pulled to upstream by `vendor-sync.py sync` so the gate runner ends green |
<!-- /ANCHOR:scope -->

---

<!-- ANCHOR:requirements -->
## 4. REQUIREMENTS

REQ ids run in one sequence across the P0 and P1 tables. A new requirement takes the highest REQ id plus one. validate.sh does not link ids between files.

### P0 - Blockers (MUST complete)

| ID | Requirement | Acceptance Criteria |
|----|-------------|---------------------|
| REQ-001 | The guide keeps every fact it had and adds only facts from this repository's files | Each new command, path and number in `USER-GUIDE.md` appears in `README.md`, `AGENTS.md`, `claude project/README.md` or the changelog folder |
| REQ-002 | The README keeps every existing fact, number, command, path, URL and badge | The README diff shows only the structure edits and the guide section references |

### P1 - Required (complete OR user-approved deferral)

| ID | Requirement | Acceptance Criteria |
|----|-------------|---------------------|
| REQ-003 | Both files validate and carry no hard voice finding | `validate_document.py` prints `Total issues: 0` on the README and `hvr_scan.py` shows no hard blocker on both |
| REQ-004 | Every in-page anchor matches a heading and every relative link resolves | A check script prints no missing anchor and no missing path |
<!-- /ANCHOR:requirements -->

---

<!-- ANCHOR:success-criteria -->
## 5. SUCCESS CRITERIA

- **SC-001**: `validate_document.py README.md` prints `Total issues: 0`.
- **SC-002**: An em dash and semicolon grep finds no prose written for this packet.
- **SC-003**: `check_markdown_links.py` prints `PASSED` for the repository.
<!-- /ANCHOR:success-criteria -->

---

<!-- ANCHOR:risks -->
## 6. RISKS & DEPENDENCIES

| Type | Item | Impact | Mitigation |
|------|------|--------|------------|
| Risk | The guide is paired with the Project file `Product Owner - Reference - Connector Setup.md` in the Sync Loop | Med | The connector facts are kept, so the mirror needs no change. The operator reviews the pair after a commit |
| Risk | The nav anchor for an emoji with a variation selector does not match GitHub's | Low | The nav links only to headings whose emoji has none |
<!-- /ANCHOR:risks -->

---

<!-- ANCHOR:questions -->
## 7. OPEN QUESTIONS

- None. The operator chose the three directions on 2026-12-02.
<!-- /ANCHOR:questions -->

---
