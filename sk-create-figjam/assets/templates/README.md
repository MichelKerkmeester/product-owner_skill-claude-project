---
title: "FigJam Pattern Templates"
description: "Diagram patterns per FigJam type that pass the pre-write check."
trigger_phrases:
  - "figjam pattern templates"
version: 1.0.0.0
---

# Templates

> Diagram patterns per FigJam type that pass the pre-write check.

---

## 1. OVERVIEW

One file per diagram type: `architecture.md`, `er.md`, `gantt.md`, `process.md`, `sequence.md` and `state.md`. Each holds Mermaid patterns already shaped for that type's FigJam rules. Two more files sit beside them. `figjam-design.md` is the design every composed board is drawn in. `flow-templates.md` holds the user-flow patterns, the provenance table and the reply shape. `../../scripts/flow_check.py` checks every model under `assets/`, so each pattern here must keep passing.

---

## 2. USAGE

Start a board from the pattern closest to the request. Run the packet checks after any edit:

```bash
python3 sk-create-figjam/scripts/flow_check.py --self-test
```

Expected output: a final line that ends in `self-test checks passed`.

---

## 3. RELATED RESOURCES

| Resource | What it is |
| --- | --- |
| [`../README.md`](../README.md) | The packet assets |
| [`../../references/types/README.md`](../../references/types/README.md) | The rules per diagram type |
