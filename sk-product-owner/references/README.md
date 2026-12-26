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

Each file is a workflow or rule set the router loads for a request.

| File | What it holds |
| --- | --- |
| `task-mode.md`, `story-mode.md`, `bug-mode.md`, `doc-mode.md`, `briefing-mode.md` | One workflow per artifact kind |
| `interactive-mode.md` | The conversation flow for guidance |
| `routing.md`, `router-contract.md` | How a request reaches its mode |
| `hvr-core.md`, `human-voice-rules.md` | The Human Voice rules |
| `human-voice-rules-nl.md` and five more, one per language | The Human Voice rules for an artifact in that language |
| `conciseness.md`, `conciseness-rationale.md` | What to cut and why |
| `quality-scoring.md` | The quality rubric behind the blocking floors |

---

## 2. USAGE

The router loads files by name, and `hvr-core.md` and `conciseness.md` load on every request. Add a new reference to `../ROUTER.md` too, and update its Claude Project mirror.

---

## 3. RELATED RESOURCES

| Resource | What it is |
| --- | --- |
| [`../assets/README.md`](../assets/README.md) | The templates and examples |
| [`../SKILL.md`](../SKILL.md) | The skill entry point |
