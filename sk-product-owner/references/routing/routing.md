---
title: "Product Owner - Routing"
description: "Phase detection, confidence thresholds, semantic topics and Story shape resolution for the Product Owner packet router."
trigger_phrases:
  - "product owner routing"
  - "semantic topics"
  - "confidence thresholds"
  - "story shape resolution"
importance_tier: important
contextType: general
version: 1.0.0.0
---

# Product Owner - Routing

The routing detail behind Section 2 of [`../../SKILL.md`](../../SKILL.md). Section 2 holds the routing summary and the resource loading levels, and this file holds the steps, the thresholds, the topic table and the Story shape rules a request passes through before it loads anything. [`router-contract.md`](router-contract.md) runs the same router as Python.

- **Loading Condition:** ON-DEMAND
- **Purpose:** Gives the routing steps, confidence thresholds, semantic topics and Story shape rules behind Section 2 of `../../SKILL.md`
- **Scope:** Phase detection, confidence bands, the semantic topic table and Story shape resolution
- **Output Path:** None. It decides which resources load and writes no artifact
- **Loads With:** nothing. It is read alone when a routing decision needs more than Section 2
- **Routed By:** a reader who needs the routing detail, and `../../../benchmark/router/differential.py`, which checks its topic table against the oracle
- **Hands Off To:** `router-contract.md` for the exact algorithm

---

## 1. ROUTING STEPS

**Meaning goes first.** The steps below are the floor, not the ceiling. When a sentence clearly means something the patterns miss, follow the meaning and keep every hard rule. The patterns name the common wordings, not every wording a person can type.

1. Normalize the request once, then resolve energy using the signal contract in `interactive-mode.md` Section 2. Requests arrive in plain words, in any of the seven languages, and the Output Language rule in `ROUTER.md` Section 2 settles the language of the artifact before any language file is read. A curly apostrophe and a phone short form read as the plain words they name, and a negator counts only inside its own clause: a comma, full stop, semicolon, colon or line break ends it.
2. Collect every artifact the request plainly names in words, anywhere in its own clause: a noun run at the start ("task fix the login flow"), an artifact named with its article, a count or a colon ("a task for ...", "een bug: ...", "two tickets: ..."), subtask wording ("a subtask of ...", "a child task under ...", "subtaak voor ..."), Dutch requests ("maak een taak aan", "schrijf een user story", "teken de flow") and a quick word before an artifact noun ("quick ticket", "just a short bug report"). A denied artifact ("no story", "geen bug") does not count, and several of the same artifact name that one artifact. More than one different artifact named is a conflict routed to one consolidated question. A Story or Epic noun also selects the shape, and the two never conflict with each other: they only select the shape, and the shape selects the one scaffold that loads. An artifact noun used as a subject ("briefing for design") is not a naming. Story-with-tasks and two named artifacts follow the contract in `story-mode.md` Section 7.
3. With exactly one plainly named artifact and no competing framing, it wins over topic scoring, with source `explicit`.
4. With no plain naming, detect artifact framing ("write a task/briefing/bug/PRD/doc ...", "make a FigJam flow ...", a drawing by its common name ("draw a flowchart of ...", "teken een stroomschema van ..."), a verb that names the artifact ("documenteer hoe ...", "brief the design team", "log this issue", "split this into subtasks")). Framing beats subject nouns and semantic scores, and competing artifact framings conflict. FigJam beside another artifact is its subject unless an output verb requests a board. Paired output emits `then: "FLOW"` with the artifact first. Handoff, board gate, read-back and link placement follow `../sk-create-figjam/references/modes/flow-mode.md` Section 8. A request to add notes to or update a FigJam board, including one that carries a figma.com/board link, is Flow, and the bare word "figma" is never Flow framing. A thing that no longer works is a defect report and routes to Bug ("the export is broken", "the search no longer works", "creators can't withdraw payouts anymore", "de export doet het niet meer"), where a bare denial names a capability gap and routes to Story. A denial with a regression marker ("since", "anymore", "no longer") reports a regression and routes to Bug.
5. Apply the UI-refinement Task override only after plain naming and framing are checked: UI feedback and polish route to Task Mode even when "fix" or "broken" co-occurs with feedback language, because Bug Mode is reserved for unexpected system behavior. Feedback from a round of product review, including broken behavior found in that round, routes to Task Mode as feedback tickets, one per app and kind, per `task-mode.md` Section 3 Feedback Tickets. Grouped bugs, consolidation tickets and bug-fix tasks follow the Bug-to-Task contract in `bug-mode.md` Section 1.
6. With no plain naming and no framing, score semantic topics and route by confidence threshold.
7. Route every Doc selection through the source-authority and conflict gate before drafting, including under Quick energy.
8. Load only the resources the selected intent needs, and on the Story lane only the scaffold the resolved shape needs.

---

## 2. SCORING

### Confidence Thresholds

- HIGH `>= 0.85`: route directly, no clarification
- MEDIUM `>= 0.60`: route with a concise confirmation of the detected mode
- LOW `>= 0.40`: suggest the detected mode and clarify through Interactive Mode
- FALLBACK `< 0.40`: enter Interactive Mode with one comprehensive question. Quick uses the narrow Task fallback below this floor

Documentation and Story synonyms carry a 0.85 confidence override, so a genuine hit routes directly or through the Doc gate rather than falling into the LOW or FALLBACK bands.

### Semantic Topics

Step 7 scores these nine topics. Each word-boundary hit adds 0.25 up to a 0.95 ceiling, a topic carrying an override routes on a single hit, and table order breaks a tie. The vocabulary below is the trigger set a reader can apply directly, not the full synonym list, and `references/routing/router-contract.md` carries every synonym with the exact regexes, the scoring arithmetic and the phrase-gap rules.

| Topic | Route | Trigger vocabulary | Override |
| --- | --- | --- | --- |
| bug | Bug | `bug`, `fix`, `issue`, `defect`, `error`, `broken`, `crash`, `failing`, `repro` | none |
| feature | Task | `capability`, `enhancement`, `functionality`, `new`, `add` | none |
| acceptance | Task | `criteria`, `definition of done`, `validation`, `success condition` | none |
| user_need | Task | `user need`, `persona`, `journey`, `workflow`, `as a user` | none |
| technical_task | Task | `refactor`, `optimize`, `debt`, `cleanup`, `update dependency` | none |
| integration | Task | `api`, `connect`, `sync`, `webhook`, `third-party` | none |
| ui_refinement | Task | `polish`, `tidy up`, `clean up`, `spacing`, `alignment`, `wording`, `label`, `consistent`, `inconsistent`, `casing`, `figma`, `visual QA` | 0.80 |
| documentation | Doc | `document how`, `write a guide`, `api reference`, `runbook`, `architecture document`, `technical proposal`, `decision record` | 0.85 |
| story | Story | `prd`, `user story`, `story`, `epic`, `acceptance scenarios`, `given when then`, `connextra`, `draft for pm`, `changing how` | 0.85 |

Three request shapes never name an artifact and never score well here, so they are caught one step earlier as framing: symptom wording with no defect noun ("freezes", "hangs", "shows a broken image", "returns a 500") routes to Bug, a role denied a capability ("brands cant filter by engagement rate") routes to Story, and initiative-scale wording ("the whole creator verification programme") routes to Story with the Epic shape.

---

## 3. SHAPES AND CONTRACT

### Shape Resolution (Story Mode)

The Story lane resolves one shape, Story or Epic, before any file loads, then loads only that shape's scaffold.

- A plainly named Story or Epic noun wins first: "story ...", "prd ..." select the Story shape and "epic ..." selects the Epic shape
- With no plain naming, framing wins, read most specific first: "write an epic", "epic for" and "refine this epic" select Epic, and "write a PRD", "user story", "story for", "turn this into a story" and draft wording ("draft for PM") select Story
- With no plain naming and no framing match, the shape defaults to Story, since a semantic topic score names the lane rather than the shape

### Executable Contract

[`references/routing/router-contract.md`](router-contract.md) carries this router as running Python, the exact algorithm `../../../benchmark/router/route_contract.py` is checked against: the full phrase and naming regexes, the semantic topic tables and scoring, and the shape-precedence patterns above. It is ON_DEMAND, read only when a request needs the precise implementation rather than the rule. Its `discover_markdown_resources` builds the resource inventory, and an unmatched request gets `UNKNOWN_FALLBACK_CHECKLIST` with its one question. Every Doc route also runs a source-authority gate there: `PENDING` before context is evaluated, `BLOCKED` on a missing field, an unresolved conflict or a claim subject no source covers, `READY` once every check clears.

### Mode Selection Notes

Task Mode covers features, acceptance criteria, technical tasks, integrations and UI refinement. Briefing Mode covers design briefings for the Product Design team. It has no semantic topic, because a briefing is asked for by its noun, as in "I need a briefing for X", "design briefing for X" or "maak een briefing", and the Story frame keeps the bare phrase "brief for the PM". Doc Mode has five adaptive shapes: Guide, Catalog, Behavior reference, Proposal and Narrative overview. Story and Epic are artifact kinds, not size tiers. Flow Mode draws a diagram of one of seven types on a FigJam board and lives in the `sk-create-figjam` packet. Flow handling, including a Flow request that reaches the default packet, follows the handoff contract in `../../SKILL.md` Section 2. Interactive Mode handles ambiguity, two different artifacts named in one request and missing contract fields. Quick narrows the selected artifact and never bypasses an artifact conflict or a Doc gate.
