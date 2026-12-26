---
title: "sk-product-owner"
description: "Product Owner skill for Barter: routes requests into tasks, design briefings, bugs, stories, epics and source-safe product or engineering docs, exports every artifact before responding."
trigger_phrases:
  - "product owner"
  - "make a ticket"
  - "create a briefing"
  - "log a bug"
  - "write a runbook"
  - "write a PRD"
  - "write a user story"
  - "write an epic"
version: 1.2.31.0
---

# sk-product-owner

> Turns a half-formed product request into an export-ready task, design briefing, bug report, Story, Epic or source-safe document, without inventing a single fact along the way.

| Core layer | What it adds |
|---|---|
| 🧭 **Smart Router** | Seven artifact intents behind plain wording, artifact framing and semantic scoring, with Flow handed to its own packet |
| 🧠 **Energy-Scaled Thinking** | Five phases with energy levels, so a copy tweak and a behavior reference each get fitting rigor |
| 🔒 **Source Safety** | Five claim classes, a conflict gate that stops instead of guessing and a hard no-fabrication rule |
| 📤 **Export-First Delivery** | Every artifact saves to disk and verifies with a read-back receipt before you see a summary |
| 📋 **ClickUp-Native Output** | The exact divider, bullet and heading grammar ClickUp renders correctly, consent-gated on push |
| 📚 **25 Fictional Worked Examples** | Filled artifacts on fictional products, loaded one at a time when a template needs a demonstration |

---

## 1. OVERVIEW

### What This Is

This folder is the CLI packaging of the Product Owner system: one skill that turns product requests into six kinds of backlog and documentation artifacts. Diagrams drawn on a FigJam board live in the sibling [`../sk-create-figjam/`](../sk-create-figjam/SKILL.md) packet. `SKILL.md` carries the identity, every rule and, in Section 2, the router, with its detail in `references/routing/routing.md`. The hub `../SKILL.md` picks this packet and the hub `../ROUTER.md` maps its intents to the leaves they load. `references/` holds one workflow file per mode plus the shared voice, conciseness and scoring references. `assets/` holds the templates each mode fills and 26 worked examples the model can consult one at a time. A cold model bootstraps through `../AGENTS.md` and from that point on it IS the Product Owner: routing, gates and delivery rules replace generic assistant behavior.

Everything the skill produces lands as a markdown file in `../export/` before any response is written, and a second packaging of the same brain lives in `../claude project/` for claude.ai.

### How a Request Flows

```text
                      YOUR REQUEST
                           │
                           ▼
┌────────────────────────────────────────────────────┐
│                    SMART ROUTER                    │
│                                                    │
│  1. Named artifact   "make a ticket", "log a bug"  │
│  2. Artifact framing  "task to document X" = Task  │
│  3. Semantic topics   weighted intent signals      │
│  4. Interactive       one-question fallback        │
└────────────────────────────────────────────────────┘
                           │
                           ▼
┌────────────────────────────────────────────────────┐
│   MODE REFERENCE + TEMPLATES (+ one worked         │
│   example when shaping benefits from one)           │
└────────────────────────────────────────────────────┘
                           │
                           ▼
┌────────────────────────────────────────────────────┐
│   Discover → Engineer → Prototype                  │
│          → Test → Harmonize                        │
│                                                    │
│   Gates: source safety, quality floors,             │
│          Human Voice Rules, ClickUp grammar        │
└────────────────────────────────────────────────────┘
                           │
                           ▼
┌────────────────────────────────────────────────────┐
│   export/ file  +  read-back receipt                │
└────────────────────────────────────────────────────┘
                           │
                           ▼
        ClickUp push, only after an explicit yes
```

---

## 2. QUICK START

Point any capable model at `../AGENTS.md` and ask, in your own words:

```text
make a ticket for the saved-deal empty state
create a briefing for the reach pause, for Partner and Creator
log a bug: login returns the wrong error message
write a runbook for how notification delivery works
write a user story for saved searches for creators
make a draft for the profile media grids, from these screens
write a runbook for rotating the signing key. Make it quick.
need acceptance criteria for the new filter panel
```

The system works out the rest from what you wrote and asks one question when the answer would change the result. An artifact named in plain words wins over keyword scoring. Requests route by artifact framing: "create a task to document X" is a task, "document bug behavior" is a document. Two conflicting artifact wishes trigger one consolidated question instead of a guess.

### Which Language You Get

An artifact is written in English unless you ask for something else:

- A language you name always wins, such as "in German" or "a French bug report"
- A request you write in Dutch gives a Dutch artifact, and the same goes for German, French, Spanish, Italian and Portuguese
- An instruction and a pasted text in two different languages get one question first, a quick wish included
- A brand, city, market or link never switches the language

The full rule is in `ROUTER.md` Section 2, Output Language.

### Precedence, By Example

| Request | Routes to |
|---|---|
| "Create a task to document Feed v2" | Task |
| "Write a bug report about documentation export naming" | Bug |
| "Document bug behavior for failed payments" | Doc |
| "Document how geo targeting works" | Doc, Behavior reference shape |
| "Recommend a ranking approach and document it" | Doc, labelled Proposal |
| "Write a user story for saved searches" | Story |
| "Create a task to write a PRD about search" | Task |
| "Write a design briefing for the reach pause" | Briefing |
| "Create a task to write a briefing" | Task |
| "Refine the settings panel spacing" | Task (UI-refinement override) |
| "Refine the Notification settings guide" | Doc refinement |
| "make a ticket and write a doc explaining Feed v2" | One clarification question, no artifact |

Negated phrasing ("this is not a quick task") never triggers Quick energy, and a subject use ("a task for the quick filters") stays Standard.

The response follows the Delivery Reply Shape in `assets/templates/interactive-response-templates.md` Section 3: the `Path:` line, the receipt line `Verified: read-back succeeded; N lines`, the self-scan line, one quality line, a short summary, numbered Open items and one closing line. No receipt means the save did not verify and the artifact is undelivered.

---

## 3. THE MODES

### Task Mode

Outcome-focused backlog artifacts that state WHAT should change and WHY it matters, leaving implementation to the delivery team. Ask for a ticket, a task or a subtask of another task.

| Template | Use |
|---|---|
| Canonical task | Full shape: About, context blocks such as References and Epic, Requirements in numbered or area sections with checklists |
| Parent task | Coordinates subtasks, each requirement linking one child |
| Subtask | Bounded child scope inside a parent |
| Quick task | Compact About plus one numbered requirement section for small explicit changes |

The canonical shape at a glance:

```markdown
# {Team} - {App} - {Area} - {Detail}

## About

* * *

What should change, why it matters and the outcome it creates.

#### **References**

* * *

- [Flow name](figma-url)

##   

## Requirements

* * *

1\. **First requirement section**

* * *

Short outcome description.

**Checklist**

- [] Literal, verifiable requirement
- [] Another one, no trailing period

**User Story**

- **Given:** context
- **When:** action
- **Then:** outcome
```

Structure rules that matter day to day: `## About` and `## Requirements` at H2 with `* * *` dividers and a `##   ` spacer above Requirements, context blocks such as References and Open questions as `#### **{Name}**` headings, each requirement section opening on a numbered bold title `1\. **{Title}**` for a behavior sequence or a `### **{Area} - {Surface} - {Part}**` heading for a component surface, with no divider between sections, every section carrying a `**Checklist**` of literal `- []` items a QA engineer can verify, or a bold state label per part with plain-text sub-labels above each checklist, and optional Given/When/Then user-story blocks where value needs spelling out. Checklist items never end with a period, assumptions never appear as bracketed tags and out-of-scope platform behavior gets an honest carve-out instead of silence. Refining an existing task keeps its structure, naming and quirks.

### Briefing Mode

A brief for the Product Design team that states WHAT to design and WHY, before a dev task exists. A briefing is its own artifact kind and never routes as a task. Ask for a design briefing in plain words.

| Section | Use |
|---|---|
| About | A Problem, with its data, and a Suggested solution |
| Briefing | The design direction, what is reused and dropped, with any supplied link in its bullet |
| Requirements | Facets of `- []` items a design review can tick, under bold ALL-CAPS audience lines when there are two or more audiences |
| Dev Handover | Three standard bullets. The changelog bullet always stays, and a task may add bullets or change or drop the other two |
| Optional sections | Open Questions directly below Briefing, then Deliverables after Requirements, removed whole when they do not apply |

The title is `Briefing - {App or Apps} - {Area} - {Detail}`, led by the type and never by a team. The export is `export/[###] - briefing-[description].md`.

### Bug Mode

Consistent defect reports with a fixed shape. Log a bug in plain words, or describe the symptom.

```markdown
# {Team} - {App} - {Area} - {What}

## About

---

Where the bug occurs, then the field table: Frequency, Severity, Platform, Device, OS Version and Browser.

### Bug

---

**1. Observed Behavior**

---

What actually happens, in the reporter's terms, then Steps to Reproduce:
1. Exact numbered steps from the reported flow
2. Nothing beyond what the evidence supports

---

**2. Expected Behavior**

---

What should happen instead, then the four-item Checklist
```

The hard rule is epistemic. No invented root causes, ever. A diagnosis appears only as supplied fact or as an explicitly labelled hypothesis for the team to verify, and every unsupplied field (severity, device, OS, browser, previous working version, screen recording) is marked `Not provided` instead of being filled in. Observed behavior leads with what the user sees, not internal error names, and the fixed four-item QA checklist survives every refinement.

### Doc Mode

Product and engineering documentation in five adaptive shapes, selected by the reader's job rather than the subject. Ask for a runbook, a guide or any document in plain words:

| Shape | The reader needs to |
|---|---|
| Guide | Follow an order or apply a standard |
| Catalog | Locate and compare repeated entries |
| Behavior reference | Predict what the system does in a given state |
| Proposal | Decide on candidate behavior kept distinct from what shipped |
| Narrative overview | Get oriented: READMEs, statuses, handovers, prose-first |

Every draft passes a source-authority gate first. Claims are classified into five classes, each with its own visible status label:

| Source class | Label the artifact carries |
|---|---|
| Current behavior | `Status: Current behavior — verified for {scope}` |
| Approved direction | `Status: Approved direction — not confirmed as shipped` |
| Proposal | `Status: Proposal — not current product behavior` |
| Retired material | `Status: Retired material — retained for historical context` |
| Unknown | `Status: Unverified — source authority is not established` |

Authority resolves in a fixed order (explicit user designation, source declaration, repository placement, corroboration), recency alone is never authority, and an unresolved contradiction stops the draft with one consolidated question rather than a blended guess.

Three newer layers govern how a doc reads. The Opening Contract: the first screen answers "what is this, who is it for, do I need it" with a shape-specific result (a Guide opens with what you can do after it, a Proposal with the decision sought before any current-state detail). The two-register rule: narrative register (full sentences, why before what) owns overviews, rationale and history, the reference register (terse bullets, tables, identifiers) owns enumerable content, and a section switches register while a paragraph never does. Reader simulation: the finished artifact is tested against its reader's actual job, so a Catalog reader must move index to entry and back in one hop and no Proposal candidate may be mistakable for shipped behavior on a skim. Procedural steps carry source-backed expected results or an explicit unverified flag, never an invented outcome.

Refinement is its own workflow: the existing document is the structural baseline, the basename survives export as `export/{original-filename}.md`, headings, links, identifiers, tables and even typos are preserved, and only the requested change happens. Under a quick wish the same five shapes apply with less optional detail and zero gates dropped.

### Story Mode

The documents developers cut tickets from, produced in two artifact kinds rather than size tiers. Ask for a user story, a PRD or an epic in plain words:

| Kind | Shape |
|---|---|
| Story | A story or PRD wish. One feature area: a Problem of three to five sentences and a Solution, Requirements only when there are hard constraints to state (no outcomes, no build steps), a few outcome-led acceptance criteria, and a `## Delivery` close only where the requester asked for it or the artifact forced it. The compact shape is the default. A large Story may take the sectioned shape or borrow one of its options. A source whose Desktop and Mobile requirements differ becomes one sibling Story per platform |
| Epic | An epic wish. An initiative split across child stories: an About carrying a Goal, a `## Scope` of child stories, release-level acceptance criteria, and the same opt-in Delivery close, with no Requirements of its own |

Both kinds share one markdown grammar, which lives once in `references/modes/story-mode.md` rather than being copied into each scaffold, and each kind carries its own scaffold that a request loads on its own. A Story's `## Requirements` names each requirement as a bold paragraph lead followed by short `- []` constraint items holding only the hard requirements the delivery has to satisfy, with every hard value the source supplied carried across verbatim in its own units and notation. It never carries build steps, and a numbered requirement section sets its checks under a `**Checklist**` label with a divider under it, because the verifiable detail lives in the acceptance criteria and the child tasks the story feeds. An Epic swaps that whole section for a `## Scope` listing its child stories, and swaps the Expected outcomes label that closes a Story's Solution for a `#### Goal` section. A Story's Problem and Solution sit at H2, and an Epic's Problem, Goal and Solution sit at H4 under its About. Everything else is shared.

Across every Product Owner artifact, newly authored or rewritten bullet items never end with a full stop. Source-preserving refinements keep untouched punctuation unless the user requests normalization.

Both kinds carry numbered Given/When/Then acceptance criteria in exact ClickUp form:

```markdown
## Acceptance criteria
* * *
1 ) **Subscriber narrows to one component**
* * *
*   **Given** a subscriber opened the token-authenticated preferences page
*   **When** they deselect every component except `api`
*   **Then** only `api` incidents generate notifications for them
* * *
- [] _Mark as done, if the criteria are met_
```

The Mark-as-done line sits directly under the `* * *` that closes the Given/When/Then bullets, and no divider goes under it. The next criterion starts after one empty line. The last criterion ends on its Mark-as-done line, with no divider and no spacer after it.

Acceptance criteria stay few, one per outcome the story exists to guarantee plus the edges that matter, each a numbered block of `Given`, `When`, `Then` and an optional `And` carrying observable outcomes, never ticket fields, story points or INVEST notes. The count grows with the surfaces the story touches, never with its size or its requirement count. Story criteria verify screen-level behavior while Epic criteria stay release-level. A `## Delivery` section (Estimation, Rabbit holes and No-gos, in that order) is opt-in: it closes the artifact where the requester asked for it or where an open question or an undated external constraint forced it, with unknown values left as `TBD...` rather than an inferred estimate, risk or exclusion, and Acceptance criteria is the last section otherwise. The H1 is the plain hyphen path, led by the app, with no `PRD -` prefix and no team lead: `# {Persona} - {Area} - {Feature}` for a Story, `# Epic - {Persona} - {Area}` for an Epic. An explicitly stated requirement count or child-story set is authoritative. Clauses and edge cases inside one requirement never spawn extra requirements, and shared machinery is described once in `## Solution` (Story) or `## Scope` (Epic) rather than promoting the artifact to a separate shape.

### Flow Mode

Flow Mode draws a diagram of one of seven types on a FigJam board and is its own packet, [`../sk-create-figjam/`](../sk-create-figjam/SKILL.md). The hub sends a Flow request there first. Ask to draw the flow or make a FigJam diagram in plain words. A conflict such as a ticket wish beside a drawing wish still asks one question, and a Flow route that reaches this packet hands off to that one.

### Interactive Mode (fallback)

Catches genuinely ambiguous requests. Instead of interviewing you across five messages it asks one consolidated question covering every unresolved decision, then waits. The question always names the artifact choice when intent is unclear, the essential missing inputs for the likeliest artifact (purpose and audience for a doc, role and value for a Story, evidence for a bug) and any source conflict needing a ruling. Doc conflicts, missing Story roles and colliding artifact wishes all funnel into the same single-question discipline, and Quick energy may skip preference questions but never this safety question. Every question states what the input already shows and a recommended answer, so a user who does not know can take it, and an unanswered fact is drafted on that recommendation and listed under Open items. A FigJam board intake still short of Flow Mode's draw-ready threshold is the one other reason for a second round.

### Energy Levels

| Energy | Effect |
|---|---|
| Raw | Explicit "skip depth": skips the phase flow, keeps every safety and delivery gate |
| Quick ("make it quick", "just do it") | Narrowest honest artifact, smart defaults, no gate skipped |
| Standard | Full phase flow, the default |
| Deep | Expanded analysis for complex, high-risk or multi-source work |

A quick wish beside a doc request, in any order, means the same thing. Quick trims length and optional sections. It never trims source authority, conflict, factuality or fidelity gates.

### The Phase Flow

| Phase | What it does |
|---|---|
| Discover | Establishes value, stakeholders, scope and (for Doc) source authority and claim classes |
| Engineer | Selects the artifact shape, template or artifact kind (Story or Epic) and the sections that earn their place |
| Prototype | Drafts from the selected scaffold, or preserves the existing structure for a refinement |
| Test | Runs the six quality dimensions, Human Voice Rules, source-fidelity and grammar gates |
| Harmonize | Exports, verifies the read-back and assembles the response with its verdict |

Quality is scored on six dimensions with floors that block export when unmet: completeness, clarity, actionability, accuracy, relevance and mechanism depth. Standard energy runs the full sequence with 3 or more perspectives, Deep runs all 5, Quick collapses to Discover-Prototype-Harmonize with 1-2 perspectives and Raw skips the phase flow entirely while keeping every safety and delivery gate.

---

## 4. OUTPUT FORMAT

### ClickUp Grammar (Doc, Story and Epic artifacts)

New Doc, Story and Epic artifacts use the grammar ClickUp renders correctly:

```markdown
# Document Title

* * *
> **Status: Current behavior — verified for the web app.**
* * *

## Overview
* * *

Opening prose that orients the reader before any structure appears.

*   **Term** — compact definition entry
*   [] checklist item where work is genuinely open

### Subsection
* * *

1.  Ordered steps stay numbered
```

The load-bearing rules: `* * *` dividers only (never `---`), a divider immediately after every content heading, with a blank line after the divider optional, `*   ` bullets (never hyphens), `*   []` checklists and `*   **Term** — value` definition entries.

### Heading Depth

ClickUp renders H2 enormous, so depth stays balanced. H1 is the title only. H2 anchors a few major sections (Overview and the primary body section) and stays a minority, three or four H2s in a ten-heading document. H3 and H4 carry the working structure and bold paragraph leads replace anything deeper. Empty spacer headings (`##   `) stay in the saved file of a Doc, a Story and an Epic alike, because they belong to the Barter house format and travel to ClickUp verbatim.

### Readability Floor

One idea per paragraph with the takeaway first. Links sit at the end of the claims they support. Checklist items are short bold imperatives with rationale in the surrounding prose. Lists stay one level deep. Prose is a first-class citizen: a document that reads like a glossary when its reader needed a Story has failed, whatever its shape.

### Task and Bug House Format

Task, Bug and Interactive artifacts keep their own format: an H2 About with H3 section headings under it, `---` dividers, plain `- []` checklists. The ClickUp doc grammar never leaks into them. Their H1 is a label that leads with the team, as `AGENTS.md`, Artifact Titles sets out.

---

## 5. CLICKUP DELIVERY

### Consent Comes First

The file export never waits for approval. The ClickUp write always does. When ClickUp tooling is available the export response offers a push as a next step and waits for an explicit yes, every time, even when a previous message already approved one. Nothing is ever pushed unsolicited.

### Push Targets

Where a push lands is a local setting. Copy `../claude project/templates/Product Owner - Local - Push Targets.md` into `../claude project/local/`, which is gitignored, and add each ClickUp list and doc by name under the team that owns it. The offer names the one that fits and adds a private ClickUp doc, asks which when several could fit, and asks where when none does. A document lands as a new page in the named doc. `SKILL.md` Section 7 holds the full rule.

### Transport Contract

Markdown survives a push only through the markdown-aware parameters:

| Operation | Parameter |
|---|---|
| Create or update task | `markdown_description` |
| Create, update or read a document page | `content_format: "text/md"` |
| Read back | `include: ["description"]` on `clickup_get_task` |

The plain `description` field stores markdown as literal text: visible `###` and `**` in ClickUp means the wrong parameter was used. The table is the vendored [`../mcp-click-up/`](../mcp-click-up/SKILL.md) packet's contract for Code Mode's `clickup_official` tools, which owns it. The raw v2 API also accepts `markdown_content` on a task update.

### Push Shape

- The artifact's H1 becomes the ClickUp task or doc name and drops out of the body
- Internal HTML comments and processing metadata never enter ClickUp
- Everything else travels verbatim, dividers, bullets, checklists and tables included, except that an empty checkbox goes out as `- [ ]` and a numbered bold title as `2\. **Header**`
- After a push, the task is read back with markdown enabled to confirm the formatting survived

---

## 6. EXPORT AND RECEIPTS

Every artifact saves before the response:

```text
export/[###] - [artifact-type]-[description].md      (new artifact)
export/[original-source-filename].md                 (refinement)
```

New artifacts take the next free sequence number, and a refinement keeps the original basename so the human can reconcile it against the source. A planned path, a Write result or a remembered draft does not count as delivery. Only a successful Read of the saved file, reported as `Verified: read-back succeeded; N lines`, allows a path to appear in the response. A failed read-back forbids the `Path:` line entirely.

A Doc quality line names its five gate groups in order:

```text
Quality: Source safety pass, Shape fit pass, ClickUp layout attention (two headings missing the trailing divider), Readability pass, Voice pass | Kind: Doc (Guide) | Energy: Standard
```

An attention names the specific item in brackets. The verdict reports gate outcomes, it is not a new gate, and source-safety, conflict or export failures block delivery regardless of its wording. In a claude.ai Project, where no filesystem exists, the same artifact arrives as one markdown deliverable labelled with its export-equivalent path.

---

## 7. THE EXAMPLES LIBRARY

`assets/examples/` holds 26 filled artifacts, each one instantiating a specific template section named in its frontmatter, so the model pulls exactly one relevant demonstration instead of bulk-reading a folder. Twenty-five are on fictional products. `task/task-example-ds-variables.md` is a real Barter design token release.

| Fixture | Demonstrates |
|---|---|
| `task/task-example-ui-refinement.md` | Full canonical shape on design-parity work with protected functional scope |
| `task/task-example-standard-feature.md` | Parent-task coordination, shared scope stated once |
| `task/task-example-subtask.md` | Bounded child scope that does not leak sibling state |
| `task/task-example-quick.md` | The compact shape with the unnumbered single requirement group |
| `task/task-example-feedback.md` | One app's review round as a feedback ticket, grouped by screen, with a Code and Figma screenshot pair |
| `task/task-example-ds-variables.md` | One app's ticket for a design token release in the shipped ClickUp format, with NEW and UPDATED changelog labels and grouped token lines |
| `briefing/briefing-example-full.md` | A design briefing across two apps and a design system block, with every section and a Why facet |
| `briefing/briefing-example-single.md` | A design briefing for one app with no audience lines and every section |
| `briefing/briefing-example-minimal.md` | A design briefing with the core sections and two facets |
| `bug/bug-example-frontend-visual.md` | Visual defect with design-spec evidence |
| `bug/bug-example-backend-api.md` | API defect with request and response evidence |
| `bug/bug-example-mobile-crash.md` | Crash report with device context honestly marked where missing |
| `bug/bug-example-quick.md` | Minimal report that still refuses to invent a root cause |
| `doc/doc-example-guide.md` | One writing standard adapted across four empty-state intents |
| `doc/doc-example-catalog.md` | Mixed-status entries with local labels preserved |
| `doc/doc-example-behavior-reference.md` | A state machine with one unresolved edge kept outside settled rules |
| `doc/doc-example-how-it-works.md` | A Behavior reference at system scale: a subscription billing lifecycle, prose-first, covering renewal, dunning and cancellation precedence |
| `doc/doc-example-proposal.md` | Candidate design separated from verified current context |
| `doc/doc-example-readme.md` | Folder README on the Narrative overview shape with an earned reading map |
| `doc/doc-example-quick.md` | A Quick Guide dropping optional sections while every gate survives |
| `story/story-example-simple.md` | The smallest Story: no Requirements section because it has no hard constraint, two outcome-led acceptance criteria, and no Delivery section, so it ends on Acceptance criteria |
| `story/story-example-medium.md` | A Story with three independent requirements, acceptance criteria grouped by scenario |
| `story/story-example-complex.md` | A Story whose requirements share one mechanism described once in Solution, with the `← PRIO` marker |
| `story/story-example-sectioned.md` | A large Story in the sectioned shape: a gap list in Problem, a grouped Solution, a dependency section first and numbered requirement sections with their own design links, closing on a design-fidelity criterion |
| `story/story-example-complete.md` | The maximal Story: every optional enrichment populated as a reference for what is available |
| `story/story-example-epic.md` | The Epic shape: Goal, Scope with child stories, release-level acceptance criteria, no requirements |

Those twenty-five use invented products (Driftboard, Ledgerly, Ordly, Prism, Fieldstack and friends), so they teach form without carrying real Barter material.

---

## 8. DUAL PACKAGING

This folder is authoritative. A second packaging lives in `../claude project/` for upload to a claude.ai Project: `Custom Instructions.md` is a hand-synthesized kernel carrying the full router and rules, and is the routing authority in that Project because `SKILL.md` itself is not mirrored there. `knowledge/` holds 85 documents: 84 drawn from `references/` and `assets/` here and in `../sk-create-figjam/` and one from `../USER-GUIDE.md`. Nothing regenerates them. The AI System Sync Compiler is retired, no manifest, lock file or checksum ledger is kept, and every knowledge document is written by hand under the manual parity method. The four shared rule files under `references/` (`hvr-core.md`, `conciseness.md`, `conciseness-rationale.md` and `human-voice-rules.md`) and the six voice cards of the other languages (`human-voice-rules-nl.md` and the ones for `de`, `fr`, `es`, `it` and `pt`) are regular-file copies of cards in `z — Knowledge/`, carried as copies so this system also works as its own repository. Their Project mirrors are byte copies of the same cards, and the parity gate holds both to the cards byte for byte, so neither can fork from the shared source. `../SYNC.md` holds that parity note and the method.

---

## 9. FAQ

**What does a quick request actually skip?**
Length and optional sections. Never source classification, conflict gates, factuality, fidelity rules or the export receipt. A Quick doc is shorter, not looser.

**What happens when my sources disagree?**
The draft stops. You get one consolidated question naming the conflict and the decision needed. Silence never resolves a contradiction.

**What if I state one requirement and the model finds four?**
Your stated count wins. Clauses, edge cases and acceptance checks inside a stated requirement do not create extra requirements.

**Can it write code or debug a live system?**
No. A Doc artifact may carry source-backed code and troubleshooting detail, but the deliverable is always a written artifact.

**Do I need the claude.ai Project packaging?**
No. The CLI packaging is complete on its own. The Project exists for people who work in claude.ai and want the same brain there.

---

## 10. TROUBLESHOOTING

| What you see | What to do |
|---|---|
| Response has no `Verified:` line or `Path:` | The export read-back failed. Treat the artifact as undelivered and rerun the request rather than trusting chat-pasted content |
| Markdown renders as literal text after a ClickUp push | The push used the plain `description` field. Repush with the markdown-aware parameters in section 5 |
| A UI feedback request routed to Bug Mode | "Fix" co-occurred with design-parity wording. Rephrase with explicit polish or Figma-alignment language, or ask for a ticket directly |
| Doc draft stalls on a clarification question | Purpose, audience, source authority or lifecycle status could not be established safely. Answer the consolidated question in one reply |
| Conflicting artifact wishes in one request | Two artifacts named in one request, such as a ticket and a doc. Resend with one wish, or answer the consolidated clarification |

---

## 11. RELATED DOCUMENTS

This README and `SKILL.md` both carry the four-part skill version in frontmatter, and that is the field tooling reads, so the two match. The newest `changelog/` filename carries the same release stamp.

| Document | Purpose |
|---|---|
| [`references/routing/routing.md`](references/routing/routing.md) | Routing detail: the steps, thresholds, topics and Story shapes behind `SKILL.md` Section 2 |
| [`SKILL.md`](SKILL.md) | Energy-scaled thinking process, rules, and export protocol |
| [`../AGENTS.md`](../AGENTS.md) | CLI bootstrap and identity handoff for a cold model |
| [`../sk-create-figjam/SKILL.md`](../sk-create-figjam/SKILL.md) | Flow Mode, its own packet: the workflow, the patterns and the pre-write check |
| [`../SYNC.md`](../SYNC.md) | Hand-authored parity note and manual parity method for the Claude Project package |
| [`references/modes/task-mode.md`](references/modes/task-mode.md) | Task, subtask, and parent-task workflow and structure rules |
| [`references/modes/briefing-mode.md`](references/modes/briefing-mode.md) | Design briefing workflow, title form, section jobs, audience lines and facets |
| [`references/modes/bug-mode.md`](references/modes/bug-mode.md) | Bug workflow, evidence handling, and QA checklist |
| [`references/modes/doc-mode.md`](references/modes/doc-mode.md) | Doc creation, refinement, source-authority, and fidelity rules |
| [`references/modes/story-mode.md`](references/modes/story-mode.md) | The shared house grammar, Story and Epic shape selection, the optional enrichments, and refinement fidelity |
| [`references/routing/interactive-mode.md`](references/routing/interactive-mode.md) | Single-question intake flow and state handling |
| [`references/human-voice/hvr-core.md`](references/human-voice/hvr-core.md) | ALWAYS-loaded Human Voice card: every hard blocker inline, plus the self-scan contract |
| [`references/rules/conciseness.md`](references/rules/conciseness.md) | ALWAYS-loaded conciseness layer: the reconstruction test, the named cut and keep rules, and format choice |
| [`references/human-voice/human-voice-rules.md`](references/human-voice/human-voice-rules.md) | Voice and style rules every artifact passes, ON_DEMAND behind the card |
| [`references/routing/router-contract.md`](references/routing/router-contract.md) | The Smart Router as running Python, the exact algorithm the benchmark checks `route_contract.py` against, ON_DEMAND for a reader who needs it |
| [`assets/templates/design-briefing-template.md`](assets/templates/design-briefing-template.md) | The design briefing scaffold |
| [`assets/templates/story-template.md`](assets/templates/story-template.md) | The Story scaffold |
| [`assets/templates/epic-template.md`](assets/templates/epic-template.md) | The Epic scaffold |
| [`assets/examples/`](assets/examples/) | 26 worked examples across task, briefing, bug, doc, and story, 25 of them on fictional products |
| [`../claude project/README.md`](../claude%20project/README.md) | Upload guide and structure map for the Claude Project packaging |
