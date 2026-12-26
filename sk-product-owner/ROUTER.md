---
title: "sk-product-owner Router"
description: "Sibling router for sk-product-owner: the router mechanics, then the artifact command table and the resource loading levels a reader parses first."
trigger_phrases:
  - "sk-product-owner router"
  - "sk-product-owner routing"
importance_tier: normal
contextType: general
version: 1.0.0.0
router_state: active
skill_pointer: SKILL.md
---

# sk-product-owner Router

The machine router for [`SKILL.md`](./SKILL.md). `SKILL.md` keeps the short routing prose and the
link that points here; this file holds the routing detail and the machine-readable declaration a
reader parses to decide what loads.

---

## 1. OVERVIEW

A request for a Task, a design Briefing, a Bug, a Doc, a Story or PRD, an Epic or a clarification reaches sk-product-owner once the hub picks this packet, and this router binds it to one artifact mode by its plain wording or its framing, or to Interactive Mode when two artifacts compete or none is named. A single Flow route hands off to `sk-create-figjam`, and an artifact that also asks for a FigJam board loads the artifact first and Flow Mode second.

The router answers one question: given a request, which packet-local resources load, in what order, and what happens when nothing matches. The hub [`../ROUTER.md`](../ROUTER.md) maps the packet's intents to leaves, and this file routes inside the packet.

---

## 2. INTENT MODEL

### Router Mechanics

[`references/routing/routing.md`](references/routing/routing.md) holds the routing steps, the confidence thresholds, the semantic topic table and the Story shape rules. [`references/routing/router-contract.md`](references/routing/router-contract.md) runs this router as Python, the algorithm `../benchmark/router/differential.py` holds `../benchmark/router/route_contract.py` equal to, and it is ON_DEMAND. Its `discover_markdown_resources` builds the inventory from `references/` and `assets/`, its `_guard_in_skill` refuses any path outside this packet and any file that is not markdown, and its fallback branch returns `UNKNOWN_FALLBACK_CHECKLIST` with the one clarifying question. The code stays in that file alone, because the kernel copies it and `../benchmark/router/differential.py` fails any second copy.

`references/routing/routing.md` is detail-only and is not a runtime lane. This router and the router contract carry the resources and executable rules used on each route. Read `routing.md` for routing maintenance or when the thresholds, topic table or Story shape rules need explanation.

### Output Language

English is the default. Settle the language of the artifact once, before any language file is opened, by the first of these that applies:

1. **A language the user names for the output**, such as "in German", "a French headline" or "make it Dutch". The last one named wins, "not in German" names none and two joined by "and" give one version each
2. **An instruction and a pasted or attached text in two different languages, with none named:** ask which of the two the artifact should be in, together with any other open question, and write nothing before the answer
3. **The language the request is written in**
4. **English**

- Nothing else switches the language: not a brand, person, city, country, market, link, linked page, hashtag, short quote or single foreign word. "For the French market" stays English
- A language that is the subject of the work names no output, such as "a ticket to translate the app to German", "the Dutch login page" or "an English course". When a sentence can mean both, such as "write the German headline", ask
- A pasted text counts from one full sentence. A text sent alone is the request, so its own language counts
- A request that only scores or checks a text asks nothing about language and reports in the language of the instruction. It opens the voice card of the language the text is in
- A follow-up keeps the language of the work until the user names another
- Questions and remarks outside the artifact use the language of the user's instruction. "Answer me in English" changes only those
- No answer, or "your choice", takes the language of the instruction
- The languages are English, Dutch, German, French, Spanish, Italian and European Portuguese. For another one, say so and ask which of these to use
- An English artifact opens no language file. Another language opens only its own files
- This question joins the one consolidated question, and a quick wish asks it too
- Another language opens `references/human-voice/human-voice-rules-{code}.md` and `assets/languages/templates-{code}.md` beside the routed pair, with `nl`, `de`, `fr`, `es`, `it` or `pt` as the code. A Flow board takes the voice card alone and a question takes neither. `../claude project/local/Product Owner - Local - Names and Terms.md` holds the app terms when that file exists
- The language file gives the headings and labels, so a rule that keeps a heading as written means its form in that language. Titles take the sentence case of that language
- The self-scan line keeps its English form and counts the hard blockers of that voice card too

---

## 3. MACHINE ROUTER

The machine-readable projection of the intent model above, moved verbatim from `SKILL.md`: the plain-word detection table with the single-route handoff rule and the resource loading levels. This section is the last in the file.

### Primary Detection Signal

Detect the plainly named artifact or the framing and bind the correct mode before loading references.

**Meaning goes first.** The patterns below are the floor, not the ceiling. When a sentence clearly means something the patterns miss, follow the meaning and keep every hard rule. They name the common wordings, not every wording a person can type.

```text
plainly named artifact        -> its Mode, named anywhere in its own clause ("task fix the login flow", "a task for ...", "een bug: ...", "log a bug", "maak een taak aan", "schrijf een user story")
subtask wording               -> Task Mode, child-task scope ("a subtask of ...", "a child task under ...", "subtaak voor ...")
quick word before an artifact -> that Mode with Quick energy ("quick ticket", "just a short bug report", "snel ticketje")
FigJam output wording         -> Flow Mode -> see the single-route handoff rule below ("draw the flow", "a FigJam diagram of ...", "teken de flow", "draw a flowchart of ...", "teken een stroomschema van ...")
2+ different artifacts named  -> Interactive Mode (one consolidated question)
no plain naming, framing hit  -> route by artifact framing ("write a task/briefing/bug/prd/story/doc ...", "make a FigJam flow ...")
artifact + FigJam output verb -> the artifact first, then Flow Mode (route.then = FLOW, flow-mode.md Section 8)
artifact framing about FigJam -> that artifact, FigJam is its subject ("add a task to update the figjam board")
board notes or edit request   -> Flow Mode ("add notes to the figjam board", a figma.com/board link)
no naming, no framing         -> score semantic topics, route by confidence threshold
confidence < LOW (0.40)       -> follow the Quick fallback in `references/routing/routing.md` Section 2
```

A single Flow route hands off to `sk-create-figjam`. When two different artifacts are named in one request, the conflict rule above keeps the request in Interactive Mode.

### Resource Loading Levels

Resources are discovered recursively by `discover_markdown_resources` from `references/` (the mode workflows, and byte copies of the four shared cards whose originals live in the outer repository's `z — Knowledge/`) and `assets/` (templates and worked examples).

| Level | Resources |
| --- | --- |
| ALWAYS | The router's ALWAYS lane loads `references/human-voice/hvr-core.md` and `references/rules/conciseness.md`. The hub `../SKILL.md` and `../ROUTER.md` and this file are already in context when this packet is chosen, and Section 3 of `assets/templates/interactive-response-templates.md` is read before the first reply |
| CONDITIONAL | One routed pair, never more, then the Flow lane when the route carries `then: "FLOW"`. Task loads `references/modes/task-mode.md` with `assets/templates/task-templates.md`. Briefing loads `references/modes/briefing-mode.md` with `assets/templates/design-briefing-template.md`. Bug loads `references/modes/bug-mode.md` with `assets/templates/bug-report-template.md`. Doc loads `references/modes/doc-mode.md` with `assets/templates/doc-templates.md`. Story loads `references/modes/story-mode.md` with the one scaffold its shape resolved: `assets/templates/story-template.md` or `assets/templates/epic-template.md`, never both. A single Flow route follows the Section 2 handoff to [`../sk-create-figjam/SKILL.md`](../sk-create-figjam/SKILL.md), which loads its own pair beside the two ALWAYS cards. Interactive loads `references/routing/interactive-mode.md` with `assets/templates/interactive-response-templates.md` |
| LANGUAGE | Only when the Output Language rule in Section 2 settles on another language than English, and beside the routed pair: `references/human-voice/human-voice-rules-{code}.md` and `assets/languages/templates-{code}.md` for that one language (`nl`, `de`, `fr`, `es`, `it` or `pt`). A Flow route takes the voice card alone, an Interactive route takes neither and an English artifact opens none |
| ON_DEMAND | `references/human-voice/human-voice-rules.md` for a borderline voice call or a scored pass. `references/rules/quality-scoring.md` for a borderline quality dimension. One reference or asset for a missing fact or template detail. At most one worked example from `assets/examples/<mode>/`, never a bulk folder read |
