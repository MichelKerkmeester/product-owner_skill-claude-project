---
title: "sk-create-figjam References"
description: "The workflow, style and quality rules the FigJam packet loads."
trigger_phrases:
  - "sk-create-figjam references"
version: 1.0.0.0
---

# References

> The workflow, style and quality rules the FigJam packet loads.

---

## 1. OVERVIEW

These files hold the rules the packet follows when it builds a board.

| File | What it holds |
| --- | --- |
| `modes/flow-mode.md` | The flow mode workflow, from source material to a checked board |
| `modes/hybrid-workflow.md` | How to add notes a model cannot carry to a composed board |
| `rules/quality-rubric.md` | The taste gate a model passes before the write gate |
| `rules/style-guide.md` | Colour by kind, the type scale and the 8 pixel grid |
| `types/` | One rule file per diagram type |

---

## 2. USAGE

The packet router loads these files by path. A file it does not name is never loaded, so add a new reference to `../ROUTER.md` too.

---

## 3. RELATED RESOURCES

| Resource | What it is |
| --- | --- |
| [`types/README.md`](./types/README.md) | The rules per diagram type |
| [`../SKILL.md`](../SKILL.md) | The packet entry point |
