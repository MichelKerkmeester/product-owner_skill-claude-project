---
title: "Product Owner - Templates - Briefing Mode"
description: "Product Owner briefing-mode workflow, delivery standards and structure rules for design briefings."
contextType: implementation
importance_tier: important
trigger_phrases:
  - "briefing mode"
  - "briefing design briefing"
  - "design briefing"
  - "brief the product design team"
  - "briefing requirements facets"
version: 0.17.0.3
---

# Product Owner - Templates - Briefing Mode

Briefing-mode guidance for design briefings. The workflow names the problem, the design direction and the outcomes a design review can check, and leaves how devs build it out.

- **Loading Condition:** ON-DEMAND
- **Purpose:** Provides briefing-mode workflow, standards and structure rules for briefing requests and briefing framing such as `write a design briefing`
- **Scope:** Briefing mode overview, delivery standards, title form, section jobs, audience and facet grammar, quality checklist, error recovery and briefing template usage pointer
- **Output Path:** `export/[###] - briefing-[description].md`, or `export/[original-source-filename].md` for a refinement
- **Loads With:** `assets/templates/design-briefing-template.md` as the paired scaffold, beside the always-loaded `references/human-voice/hvr-core.md` and `references/rules/conciseness.md`
- **Routed By:** a briefing named in words, briefing framing such as `write a design briefing`, `create a briefing` or `turn this into a briefing`, and no semantic topic. A request that names no briefing noun routes elsewhere
- **Hands Off To:** `references/routing/interactive-mode.md` when the apps, the area or the decision the design must cover cannot be inferred, which returns here once the user answers

---

## 1. OVERVIEW

### Purpose

Provides the briefing-mode workflow, delivery standards and structure rules for design briefings. Briefing Mode creates or refines a brief for the Product Design team that defines WHAT to design and WHY, delivered as a markdown artifact with checklist items inside Requirements for a design review.

### When to Use

Use Briefing Mode for:
- A brief for the Product Design team that names a problem, a decision and what design must cover
- A decision handed over with a request for what design has to deliver, before a dev task exists
- Design system changes that touch components or visual rules rather than one app screen
- Refinement of an existing briefing

### Briefing Requests

- **Named by:** write a design briefing, create a briefing, turn this into a briefing, maak een briefing
- **Purpose:** Create or refine a design briefing that defines WHAT to design and WHY
- **Output:** Markdown briefing artifact
- **Thinking:** Rigor scales with the selected energy automatically
- **Interactive Mode:** Ask one comprehensive question unless the request already contains enough direction. A named artifact picks the artifact and neither adds nor removes a question, so a complete briefing request drafts in the first reply with its safe defaults under Open items. A quick wish skips routine intake as well
- **Key Feature:** Uses About, Briefing, Requirements and Dev Handover as its core sections, with audience lines and facets inside Requirements

### Critical rules

- Ask one comprehensive question before drafting unless the request already contains enough direction or asks for a quick pass. A named artifact never stands in for missing direction and never holds a request that has it
- The first question asks for anything the request leaves out among the apps, the area and whether a design system block belongs in the briefing. A detail the source already gives is not asked again
- Stopping to ask still produces a file. Export the question as `export/[###] - briefing-[description]-clarification.md`, holding the question and nothing else
- Deliver only the requested briefing
- Title the briefing `Briefing - {App or Apps} - {Area} - {Detail}` by the rule in `AGENTS.md`, Artifact Titles
- When refining an existing briefing, preserve its section names, section order and wording unless the user asks to standardize them, and save under the source filename
- Never write a number, range or threshold the source does not give
- Stay in WHAT and WHY, not HOW. The one HOW a briefing carries is the logic the Dev Handover section passes on

### Difference from Task Mode

- **Reader**
  - Task Mode: the devs and QA who build the work
  - Briefing Mode: the Product Design team, before a dev task exists
- **Structure**
  - Task Mode: About and Requirements in numbered groups
  - Briefing Mode: About, Briefing, Requirements and Dev Handover, with audience lines and facets
- **Title**
  - Task Mode: `{Team} - {App} - {Area} - {Detail}`, led by the building team
  - Briefing Mode: `Briefing - {App or Apps} - {Area} - {Detail}`, led by the type and never by a team
- **Requirements**
  - Task Mode: checklist items a QA engineer can verify
  - Briefing Mode: checklist items a design review can tick
- **Quick Mode**
  - Task Mode: Supported for quick tasks
  - Briefing Mode: Supported. Quick is an energy override rather than an intent, so it narrows a briefing the same way it narrows a Task

### Note on build work

A request for a build task from an approved design stays an ordinary task, so route to Task Mode and **Templates - Task Mode**. Notes from a review round stay a feedback ticket in Task Mode.

---

## 2. DELIVERY STANDARDS

### Universal requirements

- **Artifact Type:** Always use `text/markdown`, never `text/plain`
- **Single Artifact:** Deliver the complete briefing as one artifact
- **Energy Processing:** Apply the detected energy level's rigor and perspective minimums
- **Template Compliance:** Use the structure of the Design Briefing Template
- **No Anchors in Output:** Never include `<!-- ANCHOR -->` comments in generated deliverables

### Briefing-specific standards

- **Signal:** the request asks for a briefing, a design brief or a brief for the Product Design team, or hands over a decision and asks what design must cover
- **Title:** `Briefing - {App or Apps} - {Area} - {Detail}`. `Briefing` is the type lead and no team leads it. Two apps are joined with `&`, the apps are `Partner`, `Creator` and `Backoffice`, and a briefing that changes no app screen uses `Design System`. The area is named in full, such as `Barter Deals`, never `Deals`
- **Core sections:** `## About`, `## Briefing` and `## Dev Handover` as H2, with `#### Requirements` as H4 under Briefing. About always holds `#### **Problem**` and then `#### **Suggested solution**`. Every other section is optional and removed whole when it does not apply: `#### Open Questions` directly below Briefing and `#### Deliverables` after Requirements. No other section is added, and a supplied link sits in the Briefing bullet it belongs to. Dev Handover comes last with three standard bullets. The changelog bullet always stays as written, and a task may add bullets or change or drop the other two: Maintain a changelog in case you change existing components, Document UX or product logic the designs don't show, Add Figma Dev annotations to relevant components or flows
- **Section jobs:** Problem says in one or two concise sentences what goes wrong today, who it affects and why it matters. Suggested solution holds the decision, or the answer the team suggests while it is open, in one or two concise sentences. Problem may close on one `Core need:` line. Briefing holds the design direction and never restates a requirement. A line a design review could tick belongs in Requirements
- **Audiences:** under Requirements, `**PARTNER**`, `**CREATOR**`, `**BACKOFFICE**` and `**DESIGN SYSTEM**` are bold ALL-CAPS lines with a blank line under each and no divider. Add them only when the briefing has two or more audiences, and a single audience starts straight on its first facet
- **Facets:** each facet is a bold Title Case lead line such as `**Display**`, `**Validation**`, `**Existing Deals**`, `**Reach Paused**`, `**Notification & Email**`, `**Visibility**` or `**Contrast**`, with `- []` items under it. A facet is named for the thing it checks, and no prose or User Story sits under it
- **Why facet:** under `**DESIGN SYSTEM**`, a `**Why**` facet gives the reason for a component trade-off in plain `*   ` bullets. It is the one facet without checkboxes, and the format gate accepts those bullets only under `**Why**` in a document whose title starts `Briefing - `
- **Own labels:** the Title Case section headings (`Open Questions`, `Dev Handover`), the ALL-CAPS audience lines and the Title Case facet labels are the briefing's own labels, which no sentence case rule in another shape renames. The format gate reads none of them as a finding
- **Source wording:** a number, range or threshold the source gives travels as written, and a number the source does not give is never written. Name a notification by its catalog title in backticks
- **Delivery:** `export/[###] - briefing-[description].md`. Pushed to ClickUp, each `- []` is sent as `- [ ]` so it imports as a checkbox

### Formatting standards

- Use `* * *` directly under every heading and nowhere else, and never under a `##   ` spacer
- Leave one blank line between every section, audience and facet, and put a `##   ` spacer line directly below the last line of Suggested solution and the last line above Dev Handover
- Use `*   ` for bullets outside Requirements and Deliverables
- Use `- []` for checklist items in Requirements and Deliverables, with no space between the brackets
- Write no markdown tables and no table of contents
- Wrap every file name and every component or layer name in backticks
- Do not end checklist or bulleted list items with `.`

### Assumptions

- Never add `[Assumes: ...]` in briefing exports
- If uncertainty matters, write it under Open Questions with who decides, or list it under Open items in the reply

---

## 3. QUALITY CHECKLIST

### Pre-creation validation

- [ ] Detected energy level's rigor and perspective minimums applied?
- [ ] User provided enough direction or responded to the comprehensive question?
- [ ] Apps, area and decision identified?
- [ ] Scope limited to the requested briefing?
- [ ] Source material preserved when the briefing is a refinement?
- [ ] Titled `Briefing - {App or Apps} - {Area} - {Detail}`, with the area named in full?
- [ ] Supplied links in Briefing resolve, with unresolvable ones written as backticked names rather than dead links?

### Structure validation

- [ ] Title present as H1 and written as a label by the title rule?
- [ ] `## About`, `## Briefing` and `## Dev Handover` present as H2 and `#### Requirements` as H4, with Problem and Suggested solution under About?
- [ ] Optional sections in the template order, with Open Questions directly below Briefing, and removed whole when unused?
- [ ] Audiences as bold ALL-CAPS lines only when there are two or more?
- [ ] A `**Why**` facet only in plain bullets under `**DESIGN SYSTEM**`?
- [ ] A `* * *` divider directly under every heading and nowhere else, and a `##   ` spacer above Briefing and Dev Handover?
- [ ] No table anywhere?
- [ ] Dev Handover last, opening with the changelog bullet as written?

### Content validation

- [ ] Problem states what goes wrong and Suggested solution the decision, with data given with its source and period?
- [ ] Briefing holds the direction and never restates a requirement?
- [ ] Requirements hold only lines a design review can tick, each facet named for the thing it checks?
- [ ] Open Questions hold only what is undecided, and Requirements do not already answer them?
- [ ] No number, range or threshold added that the source did not give?
- [ ] Every file, component and layer name in backticks?
- [ ] No unrequested scope added?

---

## 4. ERROR RECOVERY

### Common Errors

#### Team lead in the title

**Fix:** Replace the team lead with `Briefing`. A briefing is led by its type and no team leads it.

#### Area abbreviated in the title

**Fix:** Name the area in full, such as `Barter Deals`, never `Deals`.

#### Requirement restated in Briefing

**Fix:** Keep the direction in Briefing and move the line a design review could tick into Requirements.

#### Prose or User Story under a facet

**Fix:** Remove it and write the lines as `- []` items under the facet, or move the context into About or Briefing.

#### Plain bullets outside the Why facet

**Fix:** Convert Requirements bullets to `- []` checklist items. Only the `**Why**` facet under `**DESIGN SYSTEM**` keeps plain bullets.

#### Invented number

**Fix:** Remove the number the source does not give, or list it under Open Questions with who decides.

### Prevention Rules

1. Start from the source when one exists
2. Keep the four core sections fixed and the optional sections flexible
3. Add audience lines only for two or more audiences
4. Use `- []` for every Requirements item
5. Stay in WHAT and WHY, with Dev Handover as the one place for logic devs must carry

---

Templates: see **Assets - Design Briefing Template**.

---

## 5. FINAL REMINDERS

- ClickUp delivery offers and approval follow `SKILL.md` Section 7, ClickUp Handoff

1. Keep About, Briefing, Requirements and Dev Handover fixed
2. Remove optional sections that do not apply, whole
3. Keep every Requirements line tickable by a design review
4. Use `- []` for actionable items
5. Never write a number the source does not give
6. Stay in WHAT and WHY, not HOW
