---
title: "sk-product-owner References"
description: "The mode workflows, routing rules and voice rules the skill loads."
trigger_phrases:
  - "sk-product-owner references"
version: 1.0.0.0
---

# References

> The mode workflows, routing rules and voice rules the skill loads.

---

## 1. OVERVIEW

Each file is a workflow or rule set the router loads for a request, grouped by what it does.

| File | What it holds |
| --- | --- |
| `human-voice/` | The Human Voice rules: `hvr-core.md`, `human-voice-rules.md` and one `human-voice-rules-*.md` card per language for Dutch, German, French, Spanish, Italian and Portuguese |
| `rules/` | What to cut and why, in `conciseness.md` and `conciseness-rationale.md`, and the quality rubric behind the blocking floors in `quality-scoring.md` |
| `modes/` | One workflow per artifact kind: `task-mode.md`, `story-mode.md`, `bug-mode.md`, `doc-mode.md` and `briefing-mode.md` |
| `routing/` | How a request reaches its mode, in `routing.md` and `router-contract.md`, and the conversation flow for guidance in `interactive-mode.md` |

---

## 2. USAGE

The router loads files by path, and `human-voice/hvr-core.md` and `rules/conciseness.md` load on every request. Add a new reference to `../ROUTER.md` too, and update its Claude Project mirror.

---

## 3. RELATED RESOURCES

| Resource | What it is |
| --- | --- |
| [`../assets/README.md`](../assets/README.md) | The templates and examples |
| [`../SKILL.md`](../SKILL.md) | The skill entry point |
