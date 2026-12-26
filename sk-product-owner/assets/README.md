---
title: "sk-product-owner Assets"
description: "The templates every Product Owner artifact is built from, and the worked examples."
trigger_phrases:
  - "sk-product-owner assets"
version: 1.0.0.0
---

# Assets

> The templates every Product Owner artifact is built from, and the worked examples.

---

## 1. OVERVIEW

Each artifact the skill writes starts from a template here.

| File | What it holds |
| --- | --- |
| `templates/task-templates.md` | Standalone tasks, parent tasks, subtasks, quick tasks and feedback tickets |
| `templates/story-template.md` | The Story scaffold |
| `templates/epic-template.md` | The Epic scaffold |
| `templates/bug-report-template.md` | Bug reports with evidence, reproduction and QA handoff |
| `templates/design-briefing-template.md` | Design briefings for the Product Design team |
| `templates/doc-templates.md` | Guides, catalogs, behavior references and proposals |
| `templates/interactive-response-templates.md` | Intake questions and the delivery reply |
| `languages/` | Headings, labels and one example per kind in Dutch, German, French, Spanish, Italian and Portuguese, one file per language |
| `examples/` | Worked examples per artifact kind |

---

## 2. USAGE

The router loads a template by path for the artifact a request asks for. `benchmark/gates/example_lint.py` lints every template and example, and their Claude Project mirrors must match them.

---

## 3. RELATED RESOURCES

| Resource | What it is |
| --- | --- |
| [`../references/README.md`](../references/README.md) | The mode workflows |
| [`../SKILL.md`](../SKILL.md) | The skill entry point |
