---
id: MT-002
category: hub_routing
stage: routing
title: "A flow request in plain words routes to sk-create-figjam"
expected_intent: sk-create-figjam
expected_resources:
  - sk-create-figjam/references/modes/flow-mode.md
  - sk-create-figjam/assets/templates/flow-templates.md
expected_workflow_mode: sk-create-figjam
expected_leaf_resources:
  - workflow_mode: sk-create-figjam
    leaf_resource_id: references/modes/flow-mode.md
  - workflow_mode: sk-create-figjam
    leaf_resource_id: assets/templates/flow-templates.md
created: 2026-10-20
version: 1.0.0.0
---

# MT-002: A flow request in plain words routes to sk-create-figjam

Prompt: draw the flow of the location change from these screenshots

## Expected Behavior

The request opens with "draw the flow", a keyword of the `figjam-aliases` class for `sk-create-figjam`, so stage one starts the request there, and the FLOW intent maps it to the Flow pair. The same sentence is a gold row in `benchmark/hub-routing-cases.json`.

## Success Criteria

The router resolves `sk-create-figjam` and loads no Product Owner mode reference.
