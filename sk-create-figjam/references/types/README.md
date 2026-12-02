---
title: "FigJam Diagram Types"
description: "One rule file per FigJam diagram type."
trigger_phrases:
  - "figjam diagram types"
version: 1.0.0.0
---

# Types

> One rule file per FigJam diagram type.

---

## 1. OVERVIEW

Each file says what the type draws and which subset of it a FigJam board shows: `architecture.md`, `er.md`, `gantt.md`, `process.md`, `sequence.md`, `state.md` and `user-flow.md`.

---

## 2. USAGE

The router loads the file for the type a request asks for. Add a new type here and in `../../ROUTER.md`.

---

## 3. RELATED RESOURCES

| Resource | What it is |
| --- | --- |
| [`../README.md`](../README.md) | The packet references |
| [`../../assets/templates/README.md`](../../assets/templates/README.md) | Patterns per type |
