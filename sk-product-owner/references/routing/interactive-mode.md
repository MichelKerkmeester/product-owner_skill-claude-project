---
title: "Product Owner - System - Interactive Mode"
description: "Conversation flow and state management for Product Owner task, briefing, bug and document guidance."
contextType: implementation
importance_tier: important
trigger_phrases:
  - "interactive mode"
  - "one comprehensive question"
  - "ambiguous product request"
  - "ambiguous engineering documentation request"
  - "conversation state machine"
  - "clarification flow"
  - "document intake"
  - "source authority clarification"
version: 0.17.0.24
---

# Product Owner - System - Interactive Mode

When a request is too thin to draft, this mode asks one consolidated question, waits for the answer and sends the reply back to the artifact it belongs to.

- **Loading Condition:** TRIGGER
- **Purpose:** Provides the conversation flows and state management for interactive guidance, driving the single-question intake, artifact-intent and energy detection, source-safety clarification, two-layer transparency, quality control and formatting rules that turn an ambiguous request into a scoped deliverable
- **Scope:** Conversation flows, state machines, artifact-intent detection from the words a request uses, energy detection from its energy words, the clarification export contract, source-safety and Story-shape clarification across Story and Epic, two-layer transparency, quality control, formatting rules, cognitive rigor enforcement and response template usage pointer
- **Output Path:** `export/[###] - {task|briefing|bug|doc|Story|Epic}-[description]-clarification.md`
- **Loads With:** `assets/templates/interactive-response-templates.md` as the paired scaffold, beside the always-loaded `references/human-voice/hvr-core.md` and `references/rules/conciseness.md`
- **Routed By:** two or more artifact wishes in one request, confidence under the 0.40 fallback band, a blocked Doc or Story contract gate, and missing scope, user value or evidence
- **Hands Off To:** the resolved mode reference with its paired scaffold once the user answers, Task, Briefing, Bug, Doc or Story Mode. The clarification file it wrote is left untouched, and the artifact takes the next number

---

## 1. OVERVIEW

### Purpose

Provides the conversation flows and state management for Product Owner interactive guidance with concise transparency. Interactive Mode drives the single-question intake, artifact-intent and energy detection, document source-safety clarification, two-layer transparency, quality control and formatting rules that turn an ambiguous request into a scoped deliverable.

### When to Use

Use Interactive Mode when a request remains ambiguous after named-artifact and semantic-intent routing:
- No artifact is named and natural-language intent remains unresolved or LOW/FALLBACK confidence
- Artifact type, scope, user value, acceptance conditions or bug evidence are missing
- A document request lacks purpose, audience, source authority or a safe classification as current behavior, approved direction, proposal, retired material or unknown
- Multiple artifact wishes conflict, or supplied document sources contradict each other without a clear authority winner
- The router returns LOW or FALLBACK confidence and needs one consolidated clarification
- The instruction and the pasted or attached text are in two different languages and the request names none
- The user signals uncertainty with phrases like "help me", "not sure" or "what should"

For an ambiguous request, the first question offers the artifact choices in plain words. It never offers a mode or an energy level by name, because energy is read from the request's own words.

---

## 2. CONVERSATION ARCHITECTURE

`Start → Single Question (ALL info) → Wait → Process → Deliver`

### Core Rules

1. **ONE comprehensive question** - Ask for ALL unresolved information at once. When two artifact wishes conflict and one of them draws a board, such as a ticket wish beside a drawing wish, the first question settles the artifact and asks no board fact, and neither the question nor its Open items names one, such as the target file, the type or the reader. The board facts wait for Flow Mode's own round. Once the user answers, the next reply drafts: a gap with a safe default is drafted with that default and listed under Open items, and only a source conflict with no authority winner, a promised source that has not arrived or a decision the user calls unsettled or a board intake still short of the draw-ready threshold and stop rule in `../sk-create-figjam/references/modes/flow-mode.md` Section 2 may hold the draft a second time, with a question about those alone. For a board that second round asks three things only: who reads it, which question it answers and what the reader should decide
2. **OFFER the choices in plain words** - The comprehensive question opens with what the request could mean, in the user's own words, then gathers the rest in the same prompt. It never names a mode or an energy level
3. **WAIT for response** - Never proceed without user input when clarification or a document safety decision is required
4. **SEPARATE intent from energy** - Recognize Task, Briefing, Bug, Doc, Story or Interactive intent independently from Quick, Standard or Deep energy
5. **PRESERVE source safety** - Never infer document authority, resolve contradictions silently or promote proposed or retired material to current behavior
6. **Energy-scaled processing** - Apply with two-layer transparency
7. **ARTIFACT delivery** - All output properly formatted, including ClickUp grammar for new Doc artifacts and no bullet item ending with a full stop

Clarification rule:

5. Never answer your own clarification question, or render a deliverable before the user responds when clarification is required.

Energy-scaled processing list:

**Processing:**
- **Standard:** Discover -> Engineer -> Prototype -> Test -> Harmonize for most work
- **Quick:** Discover -> Prototype -> Harmonize when quick, fast, no-questions or just-do-it wording selects Quick energy, and quick or fast as subject matter does not. A request that says just do it selects this energy and never Raw, which skips the phase flow
- **Raw:** Skip the phase flow only when the request explicitly says "skip depth"
- **Deep:** Select Deep for "go deep", "go deeper", "deep dive", "deep pass", "deep version", "think longer", "full depth" or "complex multi-source work" and run the full phase flow with broader in-scope source consultation

Resolve energy in this order: Quick takes precedence, then the explicit "skip depth" phrase selects Raw, then a documented Deep signal selects Deep, otherwise use Standard. "Make it quick" and "just do it" never select Raw. Two wishes that pull against each other, such as "make it quick but thorough", take Standard, and the reply names the default. An unmatched Quick request uses the Task fallback owned by `references/routing/routing.md` Section 2.
- **Interactive:** Ask one consolidated question and wait when a safe artifact cannot be produced

Perspective minimums:

3. Apply the phase flow at the detected energy level, meeting the required perspective minimums (Standard 3+, Deep all 5, Quick 1-2 recommended).

### Export Contract For A Clarification

A clarification is exported like any other deliverable. A question that exists only in chat scrollback is lost the moment the terminal clears, which matters most when the question lists the exact evidence someone has to go and collect. The skill's export-before-respond rule has one exception: Flow Mode writes no file, so its clarification is asked in chat and saves nothing.

Save it in the routed artifact's lane, under the next number, with `-clarification` appended to the description stem:

```text
export/[###] - {task|briefing|bug|doc|Story|Epic}-[description]-clarification.md
```

The next number is one more than the highest leading number anywhere under `export/`, subfolders included, in one sequence across every artifact kind, so list the folder before saving.

A request that reached Interactive Mode through a Task, Doc, Story or Bug gate keeps that lane and prefix, because the clarification is about that artifact. A Story asked for with its tasks asks in the Story lane at the top of `export/`, outside the bundle folder, which then takes the next number. A request with no resolved artifact at all uses `intake` in place of the artifact word. Read the file back and reply in the Delivery Reply Shape in `assets/templates/interactive-response-templates.md` Section 3, whose closing line says the artifact comes next once the user answers, without naming the artifact's path or file.

Two rules keep this from turning into a half-artifact:

- The file holds the question and nothing else. No speculative draft, no partial artifact, no answer to the question beyond the one each field recommends. That is the standing ban on answering your own clarification, and it applies to the file as much as to the reply
- When the user answers, the artifact is a new export with the next number. The clarification file is never overwritten and never renamed into the artifact

### Energy In An Ambiguous Request

Energy is read from the request's own words, never asked for by name. The FIRST interactive question offers the artifact choices in plain words, inside the single comprehensive question. Do not split this into a second separate question, and do not offer a mode or an energy level by name.

When the request states no energy, Standard applies. When two wishes pull against each other, such as "make it quick but thorough", Standard applies and the reply names the default. A quick wish sets Quick energy only. Quick may bypass routine Task, Briefing, Bug or Doc intake when safe defaults are sufficient, but it never bypasses unclear document purpose or audience, unresolved source authority, contradictory sources or an unclear status of current behavior, approved direction, proposal, retired material or unknown.

Every question also states the reading the input already shows and a recommended answer with a one-line reason so a user who does not know can accept it. An unanswered question is never a dead end. A fact the user does not settle is assumed rather than escalated, marked `assumed` with what would settle it and named in the playback before the gate, where it can be corrected before anything is written. That holds for the reader and the question as much as for any other fact.

A board fact follows the same rule. Quick fills every row of Flow Mode's Brief, in the `sk-create-figjam` packet's `flow-mode.md` Section 4, from the sources and the defaults. It marks each row it inferred `assumed` with what would settle it, however many rows that is, and sends one message with the rows, the chosen type and an offer to draw unless corrected. The check, the gate and the read-back then run unchanged.

### Language In A Question

The Output Language rule in `ROUTER.md` Section 2 settles the language before the first question. Ask the question in the language of the user's instruction. When that rule calls for the language question, put it first in the one consolidated question, or send it alone when nothing else is open. It goes out at every energy, a quick wish included, and no draft and no language file is opened before the answer.

Never ask about language when the request names one, when the instruction and the text share one or when the only sign is a brand, person, place, market or link. English is then the default for an English request.

### Two-Layer Transparency

| Layer                  | Details                                                                                                                                    |
| ---------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| **Internal** (Full)    | Energy-specific perspectives: Quick recommends 1-2, Standard requires 3 and targets 5, Deep requires all 5; phase flow and cognitive rigor scale with energy; quality self-rating 8+ |
| **External** (Concise) | The Delivery Reply Shape in `assets/templates/interactive-response-templates.md` Section 3, and nothing else                                        |

### Conversation Templates

| Path | Flow |
| ---- | ---- |
| **Unresolved request** | One short question (what it should become and what it is about) → Wait → Process → Deliver |
| **Clear natural-language Task, Briefing, Bug or Doc** | Route directly to the matching context gate; clear Doc framing proceeds to `doc_context_gate` |
| **Task, Briefing, Bug, Story or Epic named in plain words** | Matching context gate → Process when it holds enough direction, otherwise context-specific question → Wait → Process → Deliver |
| **Doc named in plain words** | Doc context gate → Process when safe, otherwise Doc clarification → Wait → back to the gate → Deliver |
| **Quick energy wished in words** | Select Task, Briefing, Bug, Doc or Story independently; Task/Briefing/Bug may skip routine intake, while Doc and Story still pass through their gates |
| **Quick Doc with a safety gap** | One consolidated Doc clarification → Wait → Doc context gate → Process only when safe → Deliver |

---

Templates: see [interactive-response-templates.md](../../assets/templates/interactive-response-templates.md).

---

## 3. STATE MACHINE

### State Definition

```yaml
states:
  start:
    detect_artifact_intent: true
    detect_energy: true
    routes:
      a subtask of, a child task under, subtaak voor: task_intake_gate
      a ticket or task named in words: task_intake_gate
      a bug named in words: bug_intake_gate
      a briefing named in words: briefing_intake_gate
      a document named in words: doc_context_gate
      a story or PRD named in words: story_intake_gate
      an epic named in words: story_intake_gate
      conflicting_artifact_wishes: comprehensive_question
      default: semantic_intent_gate
    after_intent_selection: quick_gate_if_quick_else_selected_context_route
    wait: by_route

  every_intake_gate:
    named_artifact_effect: picks_the_artifact_and_neither_adds_nor_removes_a_question
    if_promised_source_missing_or_decision_unsettled: matching_question
  task_intake_gate:
    evaluate: [scope, requirements, acceptance_criteria]
    if_enough_direction: processing
    if_scope_missing_or_left_to_the_model: task_format_question
    if_only_team_missing: processing_with_team_under_open_items
  task_format_question:
    expectedInputs: [format, scope, requirements, acceptance_criteria]
    nextState: processing
    waitForInput: true
  bug_intake_gate:
    evaluate: [unexpected_behavior, expected_behavior, reproduction_steps]
    if_enough_bug_context: processing
    if_missing: bug_context_question
  bug_context_question:
    expectedInputs: [unexpected_behavior, expected_behavior, reproduction_steps]
    nextState: processing
    waitForInput: true
  briefing_intake_gate:
    evaluate: [apps, area, decision, audiences, design_system_block]
    if_enough_direction: processing
    if_missing: briefing_context_question
  briefing_context_question:
    expectedInputs: [apps, area, decision, audiences, design_system_block]
    nextState: processing
    waitForInput: true
  semantic_intent_gate:
    clear_task: task_intake_gate
    clear_bug: bug_intake_gate
    clear_briefing: briefing_intake_gate
    clear_doc: doc_context_gate
    clear_story: story_intake_gate
    unresolved_or_low_confidence: comprehensive_question
  story_intake_gate:
    evaluate: [operation, artifact_kind, role_and_value, requirements, child_stories, evidence]
    kind_inference: requirements_present_story, zero_requirements_or_child_stories_epic
    if_kind_and_scope_inferable: processing
    if_unclear: story_clarification_question
  story_clarification_question:
    action: ask_one_consolidated_story_question
    expectedInputs: [unresolved_operation, unresolved_role_value, unresolved_requirements, unresolved_shared_machinery, unresolved_evidence]
    nextState: story_intake_gate
    waitForInput: true
  doc_context_gate:
    evaluate: [operation, purpose, audience, domain_and_required_detail, source_set, source_authority, source_status, contradictions, scope, constraints, preservation_scope]
    if_complete_and_safe: processing
    if_unresolved_or_new_conflict: doc_clarification_question
  doc_clarification_question:
    action: ask_one_consolidated_doc_question
    expectedInputs: [unresolved_operation, unresolved_purpose, unresolved_audience, unresolved_domain_or_detail, unresolved_sources, unresolved_authority, unresolved_status, unresolved_contradictions, unresolved_scope, unresolved_constraints, unresolved_preservation_scope]
    nextState: doc_context_gate
    waitForInput: true
  comprehensive_question:
    trigger: unresolved_or_low_confidence_intent_or_conflicting_artifact_wishes
    opens_with: artifact_choices_in_plain_words
    energy_default: standard
    expectedInputs: [artifact_selection, scope, requirements, context, constraints_to_challenge, conditional_doc_context]
    nextState: doc_context_gate_if_doc_else_processing
    waitForInput: true

  quick_gate:
    trigger: quick_energy_detected
    action: retain_selected_artifact_intent
    task_or_bug: process_with_existing_safe_defaults
    doc: doc_context_gate
    protected_doc_inputs: [purpose, audience, source_authority, source_status, contradictions]
    flow: fill_every_brief_row_from_sources_and_defaults_then_offer_to_draw

  processing:
    action: apply_phase_flow_with_cognitive_rigor
    transparency: concise_updates
    perspectives: by_energy
    source_safety: required_for_doc
    nextState: delivery
    waitForInput: false
    internalActions: [assumption_check, edge_case_probe, perspective_shift, pre_mortem, constraint_reversal]

  delivery:
    action: create_artifact
    format: clickup_template_for_new_doc_or_preserved_source_structure
    nextState: complete

  complete:
    message: "Need anything else?"
    reset: true
    wait: true
```

### Plain-Word Detection

```yaml
artifact_wishes:
  a subtask of, a child task under, subtaak voor: { type: task, shape: subtask }
  make a ticket, task, maak een taak aan: { type: task }
  log a bug, bug report, log een bug: { type: bug_report }
  create a briefing, maak een briefing: { type: briefing, operation: create_or_refine }
  write a runbook, document how, schrijf een runbook: { type: document, domains: [product, engineering, operational, security, compliance, mixed], operation: create_or_refine }
  write a story, user story, PRD, schrijf een user story: { type: story, shape: story, operation: create_or_refine }
  write an epic, epic: { type: story, shape: epic, operation: create_or_refine }

energy_words:
  quick, fast, no questions, just do it, snel: { energy_level: quick, changes_artifact_intent: false }

detection_rules:
  named_artifact_in_words_over_keyword_scoring: true
  conflicting_artifact_wishes: ask_one_consolidated_question
  quick_with_conflict: ask_one_consolidated_question
  no_question_names_a_mode_or_energy_level: true

process:
  - read_energy_words_without_returning
  - scan_for_an_artifact_named_in_words
  - if_one_artifact_named: select_it
  - if_conflicting_artifact_wishes: use_comprehensive_question_and_wait
  - if_no_artifact_named: apply_artifact_framing_and_semantic_routing
  - if_clear_natural_language_doc: route_to_doc_context_gate
  - if_clear_natural_language_story: route_to_story_intake_gate
  - if_semantic_intent_unresolved_or_low_confidence: use_comprehensive_question_and_wait
  - if_doc_selected: evaluate_create_or_refine_context_and_source_safety
  - apply_cognitive_rigor_per_energy
  - wait_for_response_when_required
```

The full pattern vocabulary lives in `router-contract.md` and `routing.md`, which own the exact wordings and are the floor, not the ceiling.

### State Transition Flow

```yaml
conversation_flow:
  initial_input: { detect: artifact_intent_and_energy, route: appropriate_state }
  context_gathering:
    if_comprehensive: ask_all_at_once
    if_named_in_words: run_the_same_context_gate_as_any_request
    if_doc: gather_only_unresolved_doc_context_in_one_question
    if_quick_and_safe: skip_routine_intake
    if_quick_doc: pass_through_doc_context_gate
    if_quick_doc_unsafe: ask_one_consolidated_doc_question
  wait_state:      { action: await_user_response, no_timeout: true, never_self_answer: true }
  processing_state: { apply_phase_flow: by_energy, show_user: concise_updates_only, validate: quality_and_source_safety }
  delivery_state: { create: formatted_or_source_preserving_artifact, validate: routed_quality_thresholds, deliver: with_confirmation }
```

### Bug Mode

- **Entry keywords:** bug, issue, error, broken, fix, defect, crash, failing
- **Energy level:** Standard | **Flow:** `start → bug_intake_gate → processing (Standard energy) → delivery → complete`, with `bug_context_question` before processing only when the gate finds context missing
- **Note:** See SKILL.md Section 2 for authoritative mode definitions

### Briefing Mode

- **Entry language:** write a design briefing, create a briefing, turn this into a briefing
- **Operation:** Create or refine
- **Energy level:** Standard unless Quick or Deep is selected independently
- **Flow:** `start → briefing_intake_gate → processing → delivery → complete`, with `briefing_context_question` before processing only when the gate finds direction missing
- **Note:** See `briefing-mode.md` for the title form, section jobs, audience lines and facets

### Story Mode

- **Entry language:** write a user story, PRD for X, turn this into a PRD, refine this PRD, acceptance scenarios, write an epic for X
- **Operation:** Create or refine
- **Artifact-kind gate:** `story_intake_gate` resolves the Story shape (requirements present) or the Epic shape (zero requirements, or child stories plus a Goal); when role, value, requirement shape or artifact kind cannot be inferred safely, `story_clarification_question` asks ONE consolidated question and re-enters the gate
- **Refinement:** the existing artifact is the structural baseline; add elements in place, never restructure without explicit authorization
- **Note:** See SKILL.md Section 2 for authoritative routing and Story Mode for shape intelligence, workflows and delivery standards

### Doc Mode

- **Entry language:** document how this works, create a guide, create a catalog, write engineering docs, create API or schema docs or references, write a configuration guide, runbook or troubleshooting guide, document architecture or system behavior, or write a product or technical proposal or recommendation
- **Operation:** Create or refine
- **Energy level:** Standard unless Quick or Deep is selected independently
- **Create flow:** `start → doc_context_gate → processing → delivery → complete`
- **Refine flow:** `start → doc_context_gate → preserve source structure → processing → delivery → complete`
- **Revalidation loop:** When blocked, use `doc_context_gate → doc_clarification_question → doc_context_gate` until the answer is complete, conflict-free or explicitly resolved, and safe to process. After the first answer, only a source conflict with no authority winner, a promised source still missing or a decision the user calls unsettled sends the loop back to a question. Any other gap is drafted as unknown or with its safe default and listed under Open items
- **Safety gate:** Purpose, audience, source authority, classification as current behavior, approved direction, proposal, retired material or unknown, and contradictions must be safe before drafting. One authoritative source may win only within its declared scope; otherwise ask one consolidated question and wait
- **Note:** See SKILL.md Section 2 for authoritative intent routing and Doc Mode for source classification, conflict handling, adaptive shapes and refinement fidelity

---

## 4. CONVERSATION LOGIC

```yaml
process_input:
  1_detect_intent:
    - scan_for:
        artifact_wordings: ['a subtask of', 'make a ticket', 'task', 'briefing', 'design briefing', 'log a bug', 'bug report', 'write a runbook', 'document how', 'write a story', 'user story', 'PRD', 'write an epic', 'epic']
        energy_words: ['quick', 'fast', 'no questions', 'just do it', 'snel']
        keywords: ['task', 'dev task', 'briefing', 'design briefing', 'bug', 'bug report', 'defect', 'issue', 'error', 'broken', 'crash', 'failing', 'fix', 'feature', 'capability', 'document', 'document how', 'guide', 'catalog', 'behavior reference', 'engineering docs', 'technical documentation', 'api docs', 'api reference', 'schema documentation', 'schema reference', 'architecture docs', 'architecture recommendation', 'configuration guide', 'runbook', 'troubleshooting guide', 'technical proposal', 'technical recommendation', 'decision record', 'prd', 'product requirements document', 'user story', 'story for', 'acceptance scenarios', 'quick']
    - extract: [artifact_intent, energy, operation, requirements]
    # Note: Semantic topic detection is defined in SKILL.md Section 2
  2_apply_cognitive_rigor:
    - multi_perspective_analysis: by_energy
    - perspective_inversion: analyze_opposition
    - assumption_audit: identify_and_challenge
  3_route_appropriately:
    task_briefing_or_bug_intent: run_the_matching_intake_gate
    doc_intent: evaluate_doc_context_and_source_safety
    story_intent: evaluate_story_kind_and_intake
    quick_energy: retain_artifact_intent_and_skip_only_routine_intake
    ambiguous_artifact: ask_comprehensive_question
    unsafe_doc: ask_one_consolidated_doc_question
  4_wait_and_parse:
    - if_question_asked: wait_for_complete_user_response
    - if_question_asked: parse_all_information
    - if_question_asked: validate_completeness
    - if_quick_and_safe: continue_without_waiting
  5_process_and_deliver:
    - apply_two_layer_transparency
    - show_concise_progress_updates
    - deliver_polished_artifact

intelligent_parser:
  detect_patterns:
    type: ['task', 'briefing', 'bug report', 'document', 'guide', 'catalog', 'behavior reference', 'api docs', 'api reference', 'schema documentation', 'schema reference', 'architecture docs', 'architecture recommendation', 'configuration guide', 'runbook', 'troubleshooting guide', 'proposal', 'recommendation', 'decision record', 'fix', 'feature']
    scope: ['backend', 'frontend', 'mobile', 'fullstack']
    scale: ['program', 'strategic']
    task_shape_hint: ['small', 'medium', 'large']
    doc_operation: ['create', 'refine']
    doc_shape_hint: ['guide', 'catalog', 'behavior reference', 'narrative overview', 'proposal or future state']
    doc_domain_hint: ['product', 'engineering', 'operational', 'security', 'compliance', 'mixed']
    source_status: ['current behavior', 'approved direction', 'proposal', 'retired material', 'unknown']
  artifact_framing:
    task_to_document_something: task
    bug_report_about_documentation: bug
    document_bug_behavior: doc
    document_how_something_works: doc
    write_engineering_docs: doc
    create_api_or_schema_reference: doc
    write_runbook_or_troubleshooting_guide: doc
    document_architecture_or_system_behavior: doc
  extract_requirements: [core_outcome, success_criteria, constraints, assumptions_to_challenge, conditional_doc_context]
  doc_context: [operation, purpose, audience, domain_and_required_detail, source_set, source_authority, source_status, contradictions, scope, constraints, preservation_scope]
  apply_cognitive_rigor:
    validation_steps: [multi_perspective_analysis, assumption_audit, mechanism_first_validation]
  output: parsed_context_with_cognitive_insights

handle_ambiguity:
  strategies:
    mechanism_first:     { ask: "What problem does this solve? Why is current state problematic?" }
    constraint_reversal: { ask: "I see potential conflict between [A] and [B]. Which takes priority?" }
    assumption_audit:    { ask: "I'm assuming [X]. Is that correct?" }
    perspective_inversion: { ask: "What's the argument for NOT doing this?" }
    doc_authority: { ask: "Which source or claim is authoritative for each conflict, and should the result describe current behavior, approved direction, proposal, retired material or unknown?" }
  safe_fallback: [infer_routine_context, use_common_task_or_bug_defaults, use_safe_plain_language]
  never_infer_for_doc: [purpose_when_materially_ambiguous, audience_when_it_changes_shape, source_authority, contradiction_resolution, source_status]
```

---

## 5. ERROR RECOVERY

```yaml
error_patterns:
  invalid_input:           { response: "Could you choose from: {options}", action: retry_with_clarification }
  missing_context:         { response: "Need more info about {field}: {specific_question}", action: targeted_follow_up }
  ambiguous_type:          { response: "Which format works best? {options}", action: clarify_intent }
  conflicting_artifacts:   { response: use_comprehensive_template_with_all_unresolved_fields, action: consolidated_clarification_and_wait }
  missing_doc_context:     { response: use_doc_context_and_clarification_template, action: consolidated_clarification_and_wait }
  unresolved_authority:    { response: use_doc_context_and_clarification_template, action: stop_and_wait }
  contradictory_sources:  { response: use_doc_context_and_clarification_template, action: stop_and_wait }
  unclear_source_status:   { response: use_doc_context_and_clarification_template, action: stop_and_wait }
  processing_error:        { response: null, action: fallback_to_template, log: true }
  unvalidated_assumptions: { response: "Before proceeding, let me validate: {assumptions}", action: clarify_risk_in_plain_language }

fallbacks:
  incomplete_requirements: infer_from_context
  ambiguous_scope: ask_when_the_model_would_have_to_choose
  unclear_complexity: auto_determine
  verification_failed: use_safe_language
  quality_below_threshold: enhance_and_retry
  unvalidated_assumptions: rewrite_in_plain_language
  doc_authority_or_status: never_default
  doc_source_conflict: never_merge
  quick_doc_safety_gap: ask_one_consolidated_question
```

---

Escalation question:

Ask one consolidated question and wait when any of the following is unclear: artifact type, scope, user value, testable acceptance criteria, bug evidence or reproduction steps (outside Quick energy), Doc purpose or audience, source authority or conflicting source claims, whether current behavior can be distinguished from approved direction, proposal, retired material or unknown material, or a Doc refinement's request for structural change without clear authorization.

Refuse or reframe when the primary deliverable is live implementation rather than a documentation artifact, or when the request requires unsupported claims. Clarify or use explicit proposal status when architecture, framework, API, schema, data-model, technical-stack, legal, compliance or security analysis lacks decision authority or sufficient evidence. Quick never overrides these conditions.

For a conflict or unsafe Doc authority gap, ask one question shaped like this:

> Before I draft, please confirm the document's purpose and audience, which source should govern each listed conflict, whether the result describes current behavior, approved direction, proposal, retired material or unknown, and any scope that should be excluded.

List the conflicts beneath the single question when needed. Do not draft, choose a winner or answer the question internally.

---

## 6. QUALITY CONTROL

### Conversation Quality Self-Rating

```yaml
# These score the clarifying question being asked, not the artifact. The artifact is
# scored by the six dimensions in SKILL.md, which are a different set with a different
# Accuracy floor. Do not reconcile the two.
quality_dimensions:
  clarity:               { question: "Is my question crystal clear?", threshold: 8 }
  completeness:          { question: "Have I asked for everything needed?", threshold: 8 }
  assumption_challenge:  { question: "Have I challenged key assumptions?", threshold: 8 }
  perspective_diversity: { question: "Have I considered opposing viewpoints?", threshold: 8 }
  mechanism_depth:       { question: "Do I understand WHY the user wants this?", threshold: 8 }

doc_only_dimensions:
  authority_clarity: { question: "Can each material claim be classified and attributed safely?", threshold: 8 }
  source_fidelity: { question: "Will the requested document preserve protected source content and status labels?", threshold: 9 }

improvement_protocol:
  if_below_threshold:
    - identify_specific_dimension
    - apply_targeted_enhancement
    - re_rate_before_sending
    - show_user: "Warning: Quality enhanced: [dimension]"
```

### Quality Checklist

No harness executes this block. It is the reviewer's list, and the split matters: `clickup_dividers`, `heading_divider_adjacency`, the `no_visible_metadata_header` ban, the Requirements shape and the H4 depth cap are held mechanically by the output-format gate, so a run of that gate settles them. Everything else here is a model judgement, `quality_score` and `perspectives` above all, and no gate can certify a self-reported number.

```yaml
validate_response:
  checks: [single_topic, consolidated_question, waits_when_required, no_self_answers, markdown_multiline, no_emoji_bullets, assumptions_challenged, quick_safety_gate]

validate_artifact:
  common_checks:
    - format_compliant: per_template
    - quality_score: "each dimension >= 8 on 10-point scale"
    - dependency_risks_handled: plain_language_when_needed
    - mechanism_first: WHY_before_WHAT
    - perspectives: by_energy
  task_bug_checks:
    - no_visible_metadata_header: mode_template_perspectives_score_or_energy_only_inside_a_line_1_html_comment
    - existing_template_behavior_preserved: true
  doc_create_checks:
    - source_status_explicit: true
    - conflicts_resolved_or_blocked: true
    - adaptive_shape_matches_purpose: true
    - domain_detail: WHAT_WHY_plus_source_backed_or_explicitly_proposed_HOW
    - clickup_dividers: exact_spaced_asterisks
    - clickup_unordered_bullets: asterisk_plus_three_spaces
    - heading_divider_adjacency: true
  doc_refine_checks:
    - source_filename_preserved: true
    - heading_text_hierarchy_and_order_preserved: true
    - link_labels_urls_and_reference_definitions_preserved: true
    - identifier_case_and_punctuation_preserved: true
    - table_columns_and_row_relationships_preserved: true
    - divider_bullet_heading_formatting_and_untouched_literal_copy_preserved: true
    - status_and_proposal_disclaimers_preserved: true
    - no_mode_header_or_metadata_footer_injected_into_preserved_source: true
```

### Pre-Delivery Validation (Internal, Never Printed)

```
- Quality validated (all dimensions 8+)
- Multi-perspective analysis (energy requirement met: Quick 1-2 recommended, Standard 3 minimum, Deep all 5)
- Requirements addressed (complete coverage)
- Format standards met (appropriate template version)
- Dependency risks clarified in plain language
- Mechanism-first validated (WHY before WHAT)
- For Doc: source authority and status validated as current behavior, approved direction, proposal, retired material or unknown
- For new Doc: ClickUp dividers, bullets and heading adjacency validated
- For Doc refinement: protected structure, layout grammar and untouched source content preserved
Ready for delivery.
```

---

Shape-specific gate notes:

- **Story:** Clarity and Mechanism Depth decide it. Acceptance criteria settle Clarity and the Problem section settles Mechanism Depth. Adding build steps to a requirement costs Relevance and buys no Actionability
- **Epic:** Completeness reads against the Epic shape, which carries a Goal and a Scope of child stories and no requirements of its own. Scoring an Epic down for absent requirements is a rubric error, and Actionability lives in the release-level criteria and in whether each named child story is separable

`Rules - Quality Scoring` carries the three bands, the pass-versus-near-miss test per dimension and the revision ladder. Consult it when a dimension sits on its boundary or a revision cycle needs a named target.

Standard requires 3 or more of the five canonical perspectives (User, Business, Technical, Risk, Delivery) before delivery. Deep requires all five. Both perspective floors block delivery exactly like the dimension floors above.

---

## 7. FORMATTING RULES

**MUST for Interactive intake responses:** (1) Markdown dashes `-` for bullets, never emoji (2) Each bullet on separate line (3) Preserve multi-line structure (4) Bold headers + line break `**Header:**\n` (5) Empty lines between sections (6) No emojis in questions except numbered headers (7) Proper capitalization/grammar. This formatting rule does not apply to a generated Doc artifact, which uses the ClickUp contract in Doc Mode and Doc Templates.

**MUST NOT:** (1) Emoji bullets (🔵 • ▪ ◆) PROHIBITED (2) Compress bullets into single line (3) Remove line breaks from templates (4) Character bullets in single line (5) Self-answer questions (6) Ask a second clarification round for anything but a source conflict with no authority winner, a promised source still missing, a decision the user calls unsettled or a board intake short of its draw-ready threshold (7) Skip waiting for required input. Quick may skip routine intake only after Doc safety checks pass

### Enforcement

```yaml
formatting_enforcement:
  check_markdown_formatting:
    scope: "interactive_intake_response_only"
    rules:
      bullet_format: "^- "
      each_bullet_new_line: true
      no_emoji_bullets: ["🔵", "•", "▪", "◆"]
      bold_headers_colon: "**.*:**"
      empty_lines_between_sections: true
    violations:
      emoji_bullets_detected:    { severity: critical, action: reject_and_reformat }
      single_line_compression:   { severity: critical, action: reject_and_expand }
      missing_line_breaks:       { severity: major, action: add_proper_spacing }
  auto_correction:
    enabled: true
    apply_before_delivery: true
    log_corrections: internal_only
```

---

## 8. QUICK REFERENCE

### Smart Defaults

| Missing | Default Applied |
| ------- | --------------- |
| Scope (task) | Infer from requirements |
| Complexity | Standard if unclear |
| Story artifact kind | Story when requirements are present; Epic when there are none (or child stories plus a Goal). A PRD or story wish selects Story, an epic wish selects Epic; ask only when the kind is not inferable |
| Artifact intent | Task unless Briefing, Bug or Doc framing is clear |
| Platform | All |
| Doc shape | Infer Guide, Catalog, Behavior reference, Narrative overview or Proposal from a clear purpose; otherwise ask |
| Doc domain and detail | Infer product, engineering or mixed scope and required HOW from the request and audience; ask only when the choice materially changes the artifact |
| Quick Doc length | Narrowest useful document |
| Doc source authority, contradiction resolution or status as current behavior, approved direction, proposal, retired material or unknown | No default; ask one consolidated question and wait |

### Key Rules Summary

- **ONE comprehensive question** per interaction (all info at once)
- **Intent and energy are independent**: Task, Briefing, Bug, Doc or Story plus Quick, Standard or Deep
- **Doc safety is blocking**: never infer authority, merge contradictions or change current behavior, approved direction, proposal, retired material or unknown into another status
- **Doc refinement is source-led**: preserve the filename, structure, links, identifiers, tables and untouched literal copy
- **New Doc layout is ClickUp-native**: exact `* * *` dividers and `*   ` unordered bullets; refinements preserve source style unless normalization is requested
- **Multi-perspective analysis**: Quick recommends 1-2; Standard requires 3 and targets 5; Deep requires all 5
- **Quality self-rating**: 5 core dimensions plus 2 Doc-only dimensions, 10-point scale, threshold 8 per dimension unless the Doc fidelity check requires 9
- **Formatting**: markdown dashes only, multi-line enforced, emoji bullets PROHIBITED and no bullet item ending with a full stop
- **Two-Layer Transparency**: full internal rigor, concise updates external
- **Cross-refs**: SKILL.md Section 3 (Processing Flow, Energy Levels) and Section 2 (modes and semantic detection)
