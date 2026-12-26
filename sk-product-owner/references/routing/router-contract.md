---
title: "Product Owner - Router Contract"
description: "The Smart Router as running Python: primary detection, phase order, the semantic topic tables, confidence thresholds, resource loading and Story/Epic shape resolution, expressed as the exact algorithm benchmark/router/route_contract.py is checked against. SKILL.md carries the prose summary this file backs. ON_DEMAND for a reader who needs the precise regex or scoring behavior rather than the rule."
contextType: implementation
importance_tier: normal
trigger_phrases:
  - "router contract"
  - "smart router pseudocode"
  - "exact routing algorithm"
  - "how does the router work"
  - "route_contract.py"
version: 0.17.0.8
---

# Product Owner - Router Contract

The Smart Router expressed as running Python, one level below the prose routing rules in `../../SKILL.md` Section 2 and `routing.md`. This is the algorithm those rules summarize, and `../../../benchmark/router/differential.py` executes it to hold `../../../benchmark/router/route_contract.py` equal to it.

- **Loading Condition:** ON-DEMAND
- **Purpose:** Provides the exact router algorithm, primary detection, phase order, semantic scoring, confidence thresholds, resource loading and Story/Epic shape resolution, for a reader who needs the precise regex or scoring behavior rather than the summarized rule
- **Scope:** Primary detection, phase order, semantic topic scoring, confidence thresholds, resource loading, Story/Epic shape resolution and the Doc context gate
- **Output Path:** None. This file decides which resources a request loads, and writes no artifact
- **Loads With:** nothing. It is read alone, one level below the prose routing rules in `../../SKILL.md` Section 2 and `routing.md`, when a request needs the exact algorithm rather than the rule
- **Routed By:** nothing automatic. A reader opens it deliberately, and `../../../benchmark/router/differential.py` extracts its Python fence on every gate run and holds `../../../benchmark/router/route_contract.py` equal to it
- **Hands Off To:** nothing. It is the leaf authority that `../../SKILL.md` Section 2 and `routing.md` summarize, and the resource map inside it names the mode reference each route loads

---

## 1. OVERVIEW

### Purpose

The router itself, as code. Section 2 below is the whole of it, and the prose rules point here when they need the exact regex or score.

### When to Use

When a routing rule in prose needs its exact regex, keyword or score, or when a routing result needs checking against the code.

---

## 2. ROUTER ALGORITHM

### Smart Router Pseudocode

```python
import re
from pathlib import Path
from types import SimpleNamespace
from typing import Optional

SKILL_ROOT = Path(__file__).resolve().parent
RESOURCE_BASES = (SKILL_ROOT / "references", SKILL_ROOT / "assets")
DEFAULT_RESOURCE = ["references/human-voice/hvr-core.md", "references/rules/conciseness.md"]
CONFIDENCE_THRESHOLDS = {"HIGH": 0.85, "MEDIUM": 0.60, "LOW": 0.40}


def normalize_input(text: str) -> str:
    # A curly apostrophe and a phone short form read as the plain words they
    # name, before any matching and any negation check, so "won’t" routes
    # exactly like "won't" and "pls" like "please".
    text = text.replace("\u2019", "'")
    text = re.sub(r"\bpls\b", "please", text, flags=re.IGNORECASE)
    text = re.sub(r"\bu\b", "you", text, flags=re.IGNORECASE)
    # An old `$shortcut` habit reads as the plain word it names, so no token keeps a meaning of its own.
    text = re.sub(r"\$([A-Za-z]{2,})", r"\1", text)
    return re.sub(r"\$[A-Za-z](?![\w])", "", text)


def _flat(text: str) -> str:
    # Collapse whitespace but keep line breaks: a line break ends a clause.
    # Every detection layer flattens its input through here, so a negator's
    # gap (spaces and tabs only) never reaches across a line break, while
    # single-line requests flatten exactly as a plain whitespace join would.
    return re.sub(r"[^\S\n]+", " ", text).strip()


# Real requests qualify the artifact noun: "write a full story", "a proper
# PRD", "turn this into a quick story". Matching a multi-word phrase as an
# exact adjacent run let one inserted adjective drop a confident route past
# the HIGH, MEDIUM and LOW bands straight into the fallback, so every gap
# inside a phrase absorbs a bounded run of intervening words. The bound is
# what keeps it honest. One word per gap is an adjective or an article, and
# the gap is whitespace-separated word characters only, so it can never reach
# across a comma or a full stop to pull an artifact noun out of another
# clause.
PHRASE_GAP_WORDS = 1
PHRASE_GAP = rf"\s+(?:\w+\s+){{0,{PHRASE_GAP_WORDS}}}"
FRAME_MODIFIER = rf"(?:\w+\s+){{0,{PHRASE_GAP_WORDS}}}"
DOC_SOURCE_CLASSES = {
    "current behavior",
    "approved direction",
    "proposal",
    "retired material",
    "unknown",
}

SEMANTIC_TOPICS = {
    "bug": {
        "synonyms": ["bug", "fix", "issue", "defect", "error", "broken", "crash", "failing", "repro"],
        "template": "Bug Mode",
    },
    "feature": {
        "synonyms": ["capability", "enhancement", "functionality", "new", "add"],
        "template": "Task Mode",
    },
    "acceptance": {
        "synonyms": ["criteria", "definition of done", "validation", "success condition"],
        "template": "Task Mode",
    },
    "user_need": {
        "synonyms": ["user need", "persona", "journey", "workflow", "as a user"],
        "template": "Task Mode",
    },
    "technical_task": {
        "synonyms": ["refactor", "optimize", "debt", "cleanup", "update dependency"],
        "template": "Task Mode",
    },
    "integration": {
        "synonyms": ["api", "connect", "sync", "webhook", "third-party"],
        "template": "Task Mode",
    },
    "ui_refinement": {
        "synonyms": ["feedback", "polish", "tidy up", "clean up", "tighten up", "design parity", "Figma alignment", "visual QA", "UI tweak", "spacing", "alignment", "wording", "label", "capitalisation", "capitalization", "capitalised", "capitalized", "casing", "sentence case", "title case", "consistent", "consistency", "inconsistent", "inconsistently", "figma"],
        "template": "Task Mode",
        "confidence": 0.80,
    },
    "documentation": {
        "synonyms": ["document how", "write a guide", "create a catalog", "behavior reference", "product documentation", "engineering documentation", "engineering docs", "technical documentation", "technical docs", "api documentation", "api docs", "api reference", "schema documentation", "schema docs", "schema reference", "system behavior reference", "architecture document", "architecture documentation", "architecture docs", "architecture recommendation", "implementation guide", "configuration guide", "runbook", "troubleshooting guide", "technical proposal", "technical recommendation", "decision record", "future-state proposal", "refine this document"],
        "template": "Doc Mode",
        "confidence": 0.85,
    },
    "story": {
        "synonyms": ["prd", "product requirements document", "user story", "write a story", "story for", "epic story", "epic", "write an epic", "create an epic", "epic for", "refine this epic", "acceptance scenarios", "given when then", "connextra", "definition of ready", "refine this story", "turn this into a story", "write a prd", "refine this prd", "draft for pm", "write a draft", "make a draft", "story", "changing how", "change how", "changing the way", "change the way"],
        "template": "Story Mode",
        "confidence": 0.85,
    },
}

RESOURCE_MAP = {
    "ALWAYS": DEFAULT_RESOURCE,
    "TASK": ["references/modes/task-mode.md", "assets/templates/task-templates.md"],
    "BRIEFING": ["references/modes/briefing-mode.md", "assets/templates/design-briefing-template.md"],
    "BUG": ["references/modes/bug-mode.md", "assets/templates/bug-report-template.md"],
    "DOC": ["references/modes/doc-mode.md", "assets/templates/doc-templates.md"],
    "STORY": ["references/modes/story-mode.md"],
    # The Flow pair lives in the sk-create-figjam packet, so the guard drops it
    # here and SKILL.md Section 2 hands a Flow route to that packet. A Project keeps the
    # same names as its Flow Knowledge files, which is why the lane stays.
    "FLOW": ["references/modes/flow-mode.md", "assets/templates/flow-templates.md"],
    "INTERACTIVE": ["references/routing/interactive-mode.md", "assets/templates/interactive-response-templates.md"],
    "ON_DEMAND": ["references/human-voice/human-voice-rules.md"],
}

# The files of every output language but English. The Output Language rule in
# ROUTER.md Section 2 settles the language before any file is read, and the
# caller passes it in. Without one the router answers for English, so a request
# that asks for no other language never opens a file of one.
LANGUAGE_RESOURCES = {
    code: [f"references/human-voice/human-voice-rules-{code}.md", f"assets/languages/templates-{code}.md"]
    for code in ("nl", "de", "fr", "es", "it", "pt")
}

SHAPE_TEMPLATES = {
    "STORY": "assets/templates/story-template.md",
    "EPIC": "assets/templates/epic-template.md",
}
# Most specific shape first. An epic noun names the initiative, and every
# other requirements framing is a Story.
SHAPE_PRECEDENCE = ("EPIC", "STORY")
ENERGY_SIGNAL_VOCABULARY = {
    "QUICK": ["quick", "quickly", "fast", "short", "snel", "no questions", "just do it"],
    "RAW": ["skip depth"],
    "DEEP": ["go deep", "go deeper", "deep dive", "deep pass", "deep version", "think longer", "full depth", "complex multi-source work", "thorough", "thoroughly"],
}

# A plainly named artifact, in words. The request opens by naming the artifact
# it wants, the way a hurried colleague types it: "task fix the login flow",
# "bug the app crashes on submit". The noun run sits at the start, ends at a
# word boundary that is not a slash or hyphen (so "doc/path" and "task-force"
# are not requests), and is not followed by a preposition or a copula that
# would make it a subject ("briefing for design", "bug is fixed" stay
# statements). Story and Epic nouns also carry the shape they name.
EXPLICIT_NOUNS = {
    "task": "TASK", "ticket": "TASK", "subtask": "TASK",
    "taak": "TASK", "ticketje": "TASK", "subtaak": "TASK",
    "bug": "BUG", "defect": "BUG", "bugmelding": "BUG",
    "doc": "DOC",
    "story": "STORY", "prd": "STORY",
    "epic": "STORY",
    "briefing": "BRIEFING",
    # A drawing named by its common word opens Flow the way "task ..." opens
    # Task. Bare "flow" stays out on purpose: "flow the location change" names
    # no board, and "the login flow is broken" is a defect report, not a drawing.
    "flowchart": "FLOW", "stroomschema": "FLOW",
}
EXPLICIT_NOUN_SHAPES = {
    "story": "STORY", "prd": "STORY", "epic": "EPIC",
}
_NOUN_ALT = "|".join(sorted(EXPLICIT_NOUNS, key=len, reverse=True))
EXPLICIT_NOUN_RUN_RE = re.compile(
    rf"^((?:{_NOUN_ALT})(?:\s+(?:{_NOUN_ALT}))*)(?=$|[\s:;,!?])"
)
# After the noun run, these words turn the naming into a statement or a
# subject phrase, which the framing layer owns instead.
EXPLICIT_RUN_EXCLUSION_RE = re.compile(
    r"^[\s:;,.-]*(?:for|about|covering|on|is|are|was|were)\b"
)

# Plain-word requests that name the artifact without opening on its noun.
# Each entry is (pattern, intent, shape). The patterns are few and tested:
# subtask wording, Dutch requests and plain flow requests.
EXPLICIT_PHRASES = [
    (r"\ba subtask of\b", "TASK", None),
    (r"\ba child task under\b", "TASK", None),
    (r"\been subtaak voor\b", "TASK", None),
    (r"\bsubtaak voor\b", "TASK", None),
    (r"\bmaak een taak aan\b", "TASK", None),
    (r"\bmaak een ticket aan\b", "TASK", None),
    (r"\bschrijf een (?:user )?story\b", "STORY", "STORY"),
    (r"\bschrijf een prd\b", "STORY", "STORY"),
    (r"\bschrijf een epic\b", "STORY", "EPIC"),
    (r"\b(?:log|meld) een bug\b", "BUG", None),
    (r"\b(?:schrijf|maak) een runbook\b", "DOC", None),
    (r"\b(?:maak|schrijf) een briefing\b", "BRIEFING", None),
    (r"\bteken de flow\b", "FLOW", None),
    (r"\bdraw the flow\b", "FLOW", None),
]

# A quick word in front of an artifact noun names the artifact and the energy
# together: "a quick ticket" is a Task asked for quickly, and "just a short
# bug report" is a Bug asked for quickly. Story and Epic nouns stay out on
# purpose: in "a quick story about filters" the quick word describes the
# subject, and the framing layer owns that request at Standard energy.
QUICK_LED_NOUNS = {
    "task": "TASK", "ticket": "TASK", "subtask": "TASK",
    "taak": "TASK", "ticketje": "TASK", "subtaak": "TASK",
    "bug": "BUG", "defect": "BUG",
    "doc": "DOC", "document": "DOC",
    "briefing": "BRIEFING",
}
_QUICK_LED_ALT = "|".join(sorted(QUICK_LED_NOUNS, key=len, reverse=True))
QUICK_LED_RE = re.compile(
    rf"\b(?:just\s+)?(?:a\s+|an\s+|een\s+)?(?:quick|fast|short|snel)\s+"
    rf"(?:(?:bug|defect)\s+)?({_QUICK_LED_ALT})\b"
)
QUICK_LED_BUG_REPORT_RE = re.compile(
    r"\b(?:just\s+)?(?:a\s+|an\s+)?(?:quick|fast|short|snel)\s+(?:bug|defect)\s+report\b"
)

# An artifact named anywhere in its own clause routes by its name, with or
# without a verb: "a task for ...", "een bug: ...", "two tickets: ...", with a
# politeness, a size word or a colon around it, in English and in Dutch, also
# with the verb last ("een taak voor de export aanmaken"). The determiner is
# indefinite or a count, so a definite reference on its own ("the product doc",
# "the onboarding epic") stays a subject, but a creation verb directly before
# it names the request ("just make the task", "maak gewoon de taak"). A
# negator ("no story", "geen bug") is not a determiner, so a denied artifact
# does not count. The name must sit inside its own clause and be followed by a
# preposition, a colon or the clause end, so a statement keeps its subject
# ("the document covers ...", "bug is fixed" stay out) and a comma, full stop,
# semicolon, colon or line break ends the clause.
CLAUSE_DETERMINER = (r"(?:a|an|een|two|three|four|five|several|multiple|both|many"
                     r"|twee|drie|vier|vijf|beide|meerdere|enkele|veel)")
CLAUSE_CREATE_VERBS = (r"(?:create|write|draft|make|file|log|raise|add|open|brief|split|document"
                       r"|maak|schrijf|meld|deel|registreer)")
CLAUSE_GAP = r"(?:[\w'-]+[ \t]+){0,2}?"
CLAUSE_PREPS = r"(?:for|about|in|on|to|of|covering|and|en|voor|over|aan|op|naar|rond)"
CLAUSE_VERBS_NL = (r"(?:aanmaken|aangeven|aanroepen|maken|melden|schrijven"
                   r"|opstellen|uitwerken|tekenen|toevoegen)")
CLAUSE_POST = (r"(?=[ \t]*(?:[:;!?]|\.(?=[ \t]|$)|$|" + CLAUSE_VERBS_NL + r"\b|"
               + CLAUSE_PREPS + r"\b))")
# The noun each intent answers to in that position. Story and Epic nouns also
# carry their shape, so their patterns live in SHAPE_FRAMES.
CLAUSE_NOUN_TASK = r"(?:tasks?|tickets?|subtasks?|taak|taken|ticketjes?|subtaak|subtaken)"
CLAUSE_NOUN_BUG = r"(?:bug[ \t]+reports?|defect[ \t]+reports?|bugmelding(?:en)?|bugs?|defects?)"
CLAUSE_NOUN_DOC = r"(?:docs?|documents?|documenten)"
CLAUSE_NOUN_BRIEFING = r"(?:briefings?)"
CLAUSE_NOUN_STORY = r"(?:stor(?:y|ies)|prds?)"
CLAUSE_NOUN_EPIC = r"(?:epics?)"


def clause_name_pattern(noun: str) -> str:
    # One pattern naming an artifact anywhere in its clause, determiner or clause start.
    return (rf"(?:\b{CLAUSE_DETERMINER}[ \t]+{CLAUSE_GAP}"
            rf"|\b{CLAUSE_CREATE_VERBS}[ \t]+{CLAUSE_GAP}(?:the|de|het)[ \t]+{CLAUSE_GAP}"
            rf"|^){noun}\b{CLAUSE_POST}")

# "quick" and "fast" set energy only when they frame the request itself. As
# subject matter ("crashes when scrolling fast", "a task for the quick
# filters") they must not skip an intake gate, and a denial ("this is not a
# quick fix", "niet snel") must not read as the override. Story and Epic nouns
# stay out of the noun list: "a quick story about filters" names the story's
# subject and keeps Standard energy.
NATURAL_QUICK_RE = re.compile(
    r"^(?:please\s+)?(?:quick|fast|quickly|snel)\b"
    r"|\b(?:quick|fast|short|snel)\s+(?:a\s+|an\s+|the\s+|een\s+)?"
    r"(?:task|subtask|bug|bugmelding|doc|document|draft|version|pass|one|check|ticket|write-?up)\b"
    r"|\b(?:quick|fast|short|snel)\s+(?:bug|defect)\s+report\b"
    r"|\b(?:make|keep)\s+(?:it|this|that)\s+(?:quick|fast|short|snel)\b"
    r"|\bquickly\b"
    r"|\bno[ -]?questions\b"
    r"|\bjust\s+do\s+it\b",
    re.IGNORECASE,
)
# A negator counts only inside its own clause: the gaps below are spaces and
# tabs, never a line break, and \w never crosses a comma, full stop, semicolon
# or colon, so "no rush" on one line negates nothing on the next.
NEGATED_QUICK_RE = re.compile(
    r"\b(?:not|isn'?t|no|never|niet|geen)[ \t]+(?:a[ \t]+|an[ \t]+|the[ \t]+|een[ \t]+)?"
    r"(?:\w+[ \t]+){0,2}?(?:quick|fast|quickly|short|snel)\b",
    re.IGNORECASE,
)
# A negated Deep signal is not a Deep wish: "don't go deep" stays Standard.
# Only the negator's own gaps stop at a line break; the signal phrase keeps \s+.
NEGATED_DEEP_RE = re.compile(
    r"\b(?:do not|don'?t|dont|never|not|niet|geen)[ \t]+(?:\w+[ \t]+){0,2}?"
    r"(?:go\s+deep|go\s+deeper|deep\s+dive|deep\s+pass|deep\s+version"
    r"|think\s+longer|full\s+depth)\b",
    re.IGNORECASE,
)

# Story-lane framing, grouped by the shape each group names. The groups are
# the one copy: detect_artifact_frame flattens them for intent detection and
# resolve_shape reads them in precedence order for shape detection, so a
# pattern can never say one thing to the intent and another to the shape.
SHAPE_FRAMES = {
    "EPIC": [
        rf"\b(write|create|draft|make) (an? )?{FRAME_MODIFIER}epic\b",
        r"\bepic (for|about|covering)\b",
        rf"\bturn (this|these|it|that|(?:the |our |my |[\w-]+'s )(?:[\w-]+ ){{0,4}}?(?:notes?|threads?|messages?|transcripts?)) into (an? )?{FRAME_MODIFIER}epic\b",
        r"\b(refine|update|edit) (this |the |an? )?epic\b",
        # An initiative can be named by its scale instead of the word "epic":
        # "whole dashboard thing", "the whole creator verification programme"
        # and "the full payments migration across web and mobile" all scope a
        # body of work the way an epic noun does, and this construction is the
        # only semantic path to the Epic shape, since a topic score names the
        # lane rather than the shape. A scale word alone cannot carry it,
        # because "we tested the whole login flow" scopes a test and "the
        # whole team" names a group, so the scale word has to land on a noun
        # that already means a body of work. The initiative verbs redesign,
        # rework, revamp and overhaul stay out of the noun list: each one
        # appears inside ordinary defect and polish reports, where it would
        # pull a request into the Epic shape on the strength of one word.
        r"\b(?:whole|entire|full|complete|end-to-end)\s+(?:[\w'-]+\s+){0,3}"
        r"(?:thing|initiative|programme|program|rollout|roll-out|migration"
        r"|workstream|project|effort|launch)\b",
        # An epic named anywhere in its clause ("an epic about ...", "een epic
        # voor ...") names the Epic shape, not only at the head of the request.
        clause_name_pattern(CLAUSE_NOUN_EPIC),
    ],
    "STORY": [
        rf"\b(write|create|draft|make) (a |an )?{FRAME_MODIFIER}(prd|product requirements? doc(?:ument)?)\b",
        rf"\b(write|create|draft|make) (a |an )?{FRAME_MODIFIER}(user )?stor(y|ies)\b",
        r"\buser story\b",
        r"\bstory (for|about|covering)\b",
        rf"\bturn (this|these|it|that|(?:the |our |my |[\w-]+'s )(?:[\w-]+ ){{0,4}}?(?:notes?|threads?|messages?|transcripts?)) into (a |an )?{FRAME_MODIFIER}(prd|stor(y|ies))\b",
        r"\b(refine|update|edit) (this |the |an? )?(prd|(user )?story)\b",
        # "Creators cannot X, we should let them" is a capability request with
        # no PRD noun anywhere in it: the denial names the gap and "let them"
        # names the fix, and together they are exactly a user-need frame. The
        # unmarked spelling "cant" is included because that is how the denial
        # is typed in practice. The 80-character window keeps "let them" from
        # reaching across an unrelated later clause to pair with a distant
        # negation, so "this isn't a quick fix, we can't let it slip" (a
        # different sense of "let") is not swept in: it also has no "let
        # them" at all.
        r"\b(?:can'?t|cant|cannot|can not)\b[^.!?]{0,80}\blet them\b",
        # More often the gap is stated with no fix clause at all: "brands cant
        # filter by engagement rate", "creators have no way to pause a
        # campaign". What makes that a requirements frame rather than a defect
        # report is the subject. A role is being denied a capability, where a
        # failure report has a system as its subject, so the denial only
        # counts behind a person noun. That also keeps an ordinary aside like
        # "we can't let it slip" out of the Story lane. Two whole-line
        # lookaheads carry the rest of the separation: a line already naming a
        # defect is a defect report about a capability that exists, and a line
        # saying the capability used to work is a regression rather than a
        # gap. A "since" clause says the same thing ("users can't log in since
        # this morning" worked before and stopped), so it lands in the Bug
        # frame below instead of here.
        r"^(?!.*\b(?:bug|defect|error|broken|crash(?:es|ed|ing)?|repro|failing)\b)"
        r"(?!.*\b(?:anymore|any more|no longer|used to|suddenly|regressed|since)\b)"
        r".*\b(?:users?|creators?|brands?|customers?|clients?|admins?|members?"
        r"|people|teams?|managers?|owners?|advertisers?|agencies|agency"
        r"|partners?|reviewers?|editors?|subscribers?|buyers?|sellers?)\s+"
        r"(?:can'?t|cant|cannot|can not|are unable to|is unable to"
        r"|are not able to|is not able to|aren'?t able to"
        r"|have no way to|has no way to|have no option to)\b",
        # The pre-PM draft was its own artifact kind once, and these are the
        # wordings people reached for to ask for one. The kind is gone and the
        # Story is what a request like this now wants, so the phrasings stay
        # here rather than being deleted: an old habit lands on a Story
        # instead of scoring nothing and falling to an intake question.
        # The negative lookahead holds "draft" in its noun sense, so "a draft
        # task" and "a draft guide" stay those artifacts in an early state.
        r"\b(write|create|make|draft) (a |an )?(story )?draft\b"
        r"(?!\s+(?:task|subtask|bug|doc|document|documentation|guide|reference"
        r"|catalog|runbook|prd|epic|stor(?:y|ies)|report|proposal))",
        # The object handed over is named as loosely as the request itself is:
        # notes, an outline or a brief for the PM is the same ask as a draft
        # for the PM, and the destination is what marks it as requirements
        # work rather than a document.
        r"\b(?:draft|notes?|write-?up|outline|brief) for (the |a )?(pm|product manager|product owner)\b",
        rf"\bturn (this|these|it) into (a |an )?{FRAME_MODIFIER}(story )?draft\b",
        # A handoff can name the ask from the receiving end instead of the
        # noun order above: "give the PM a draft" is the same request as
        # "write a draft for the PM", just phrased as delivery.
        r"\bgive (?:the |a )?(?:pm|product manager|product owner) (?:a |an )?draft\b",
        # A handoff can also skip the word "draft" entirely when the
        # destination names it instead. "turn my notes into something the
        # devs can pick up" is still requirements work even though no word in
        # it is "draft", and the phrase gap is capped at 80 characters so it
        # cannot reach across an unrelated clause to pair with "pick up".
        r"\bturn (?:my |these |this |the )?notes into\b[^.!?]{0,80}\b(?:pick up|run with)\b",
        # The handoff can name what the PM will do with it instead of naming
        # the object at all: "something the PM can turn into stories later"
        # is the same request described by its destination. The story noun has
        # to sit inside the same clause as the handing over, so an unrelated
        # later mention of a story cannot pair with a distant PM.
        r"\b(?:pm|product manager|product owner)\b[^.!?]{0,40}"
        r"\b(?:turn|cut|write|make|build)\b[^.!?]{0,20}\b(?:stor(?:y|ies)|prds?|tickets?)\b",
        # A story or PRD named anywhere in its clause ("a story for ...",
        # "een story voor ...") names the Story shape.
        clause_name_pattern(CLAUSE_NOUN_STORY),
    ],
}

# Commissioning a document is not always phrased as writing one. "Put together
# a reference for the webhook payloads" and "prepare the on-call runbook" are
# the same request as "write" one, so the verb list is the family rather than
# the three verbs the earlier probe set happened to use.
DOC_AUTHOR_VERBS = r"(write|create|draft|put together|pull together|prepare|assemble)"

# Converting something already in hand into an artifact is the same request as
# writing one, with the pronoun standing for the source.
TURN_INTO = r"\bturn (?:(?:this|these|it|that|(?:the |our |my |[\w-]+'s )(?:[\w-]+ ){0,4}?(?:notes?|threads?|messages?|transcripts?)) )?into (?:a |an )?"

UNKNOWN_FALLBACK_CHECKLIST = [
    "Confirm whether the user needs a task, subtask, parent task, bug report, design briefing, user story, product/engineering document or a diagram on a FigJam board",
    "Confirm scope, platform, user value and desired outcome",
    "Ask for evidence or reproduction steps when bug indicators appear",
    "For documentation, confirm purpose, audience, source authority and source classification",
    "Ask one consolidated question, then wait",
]

def discover_markdown_resources() -> set[str]:
    docs = []
    for base in RESOURCE_BASES:
        if base.exists():
            docs.extend(path for path in base.rglob("*.md") if path.is_file())
    return {doc.relative_to(SKILL_ROOT).as_posix() for doc in docs}

def load_if_available(relative_path: str, inventory: set[str], loaded: list[str], seen: set[str]) -> None:
    candidate = (SKILL_ROOT / relative_path).absolute()
    candidate.relative_to(SKILL_ROOT.absolute())
    if relative_path in inventory and relative_path not in seen:
        load(relative_path)
        loaded.append(relative_path)
        seen.add(relative_path)

def phrase_pattern(phrase: str) -> str:
    # A single-word synonym is unchanged, so "bug" still matches "file a bug"
    # and never "debugging". A multi-word synonym keeps its word order and its
    # outer boundaries and only tolerates the qualifier a person writes
    # between the words.
    words = [re.escape(word) for word in phrase.split()]
    return r"\b" + PHRASE_GAP.join(words) + r"(?:s|es|ed|ing)?\b"

def detect_controls(text: str) -> dict:
    lowered = _flat(text.lower())
    artifacts = set()
    shape = None
    run = EXPLICIT_NOUN_RUN_RE.match(lowered)
    if run and not EXPLICIT_RUN_EXCLUSION_RE.match(lowered[run.end():]):
        for noun in re.findall(r"[a-z]+", run.group(1)):
            artifacts.add(EXPLICIT_NOUNS[noun])
            if noun in EXPLICIT_NOUN_SHAPES:
                shape = EXPLICIT_NOUN_SHAPES[noun]
    for pattern, intent, noun_shape in EXPLICIT_PHRASES:
        if re.search(pattern, lowered):
            artifacts.add(intent)
            if noun_shape:
                shape = noun_shape
    quick_led = QUICK_LED_RE.search(lowered)
    if quick_led:
        artifacts.add(QUICK_LED_NOUNS[quick_led.group(1)])
    if QUICK_LED_BUG_REPORT_RE.search(lowered):
        artifacts.add("BUG")

    # "quick"/"fast" set energy only when they frame the request itself, and as
    # subject matter ("crashes when scrolling fast") they must not skip intake gates.
    quick = bool(NATURAL_QUICK_RE.search(text)) and not NEGATED_QUICK_RE.search(text)
    raw = bool(re.search(r"\bskip\s+depth\b", text, flags=re.IGNORECASE)) and not bool(
        re.search(r"\b(?:do not|don't|dont|never|not|niet|geen)[ \t]+skip[ \t]+depth\b", text, flags=re.IGNORECASE)
    )
    deep = any(
        re.search(r"\b" + r"\s+".join(map(re.escape, signal.split())) + r"\b", text, flags=re.IGNORECASE)
        for signal in ENERGY_SIGNAL_VOCABULARY["DEEP"]
    ) and not NEGATED_DEEP_RE.search(text)
    # Two wishes that pull against each other, quick and deep in one request,
    # take the normal default instead of asking about modes, and the reply names it.
    if quick and deep:
        energy = "STANDARD"
    elif quick:
        energy = "QUICK"
    elif raw:
        energy = "RAW"
    elif deep:
        energy = "DEEP"
    else:
        energy = "STANDARD"
    return {"artifacts": artifacts, "shape": shape, "energy": energy}

def detect_artifact_frame(text: str) -> Optional[str]:
    text_lower = _flat(text.lower())
    frames = {
        "TASK": [
            # The hub treats these verbs and nouns as an artifact request, so
            # the packet frames them too. A request that stage one sends here
            # as a ticket would otherwise fall to the backlog question, or to
            # Flow when the ticket's subject is a FigJam board.
            r"\b(?:create|write|draft|make|file|log|raise|refine) (?:a |an |another )?(?:dev |development |design )?(?:task|subtask|parent task|ticket)s?\b",
            # "open" is an adjective in "list my open tasks", so it counts as
            # a verb only with an indefinite article.
            r"\bopen (?:a |an )(?:dev |development |design )?(?:task|subtask|parent task|ticket)\b",
            # "add" asks for a new artifact only with an indefinite opener:
            # "add a task to fix the export" files one, while "add the task to
            # the sprint" acts on one that exists.
            r"\badd (?:a |an |another )(?:dev |development |design )?(?:task|subtask|parent task|ticket)s?\b",
            rf"{TURN_INTO}(?:dev |development |design )?(?:task|subtask|parent task|ticket)s?\b",
            r"\btask to document\b",
            r"\bacceptance criteria\b",
            # Backlog intake for a concrete addition rarely says "task": "add
            # a deadline badge to the collab card" and "build a toggle row
            # component for notification prefs" name the thing to build
            # directly. Both carry a trailing anchor (the definite article
            # after the preposition, or the literal word "component") so a
            # bare "add this capability" or "add better logging around the
            # retry loop" still falls through to the weaker unweighted
            # feature score instead of a guaranteed direct route. The addition
            # frame stays out of a request that names a FigJam object or
            # target or carries a board link, because "add notes to the figjam
            # board" edits a board and is no backlog intake. The two local
            # lookaheads cover the object and the target, and the whole-line
            # one covers a link sitting anywhere. A briefing is its own artifact, so
            # the frame leaves "add a briefing for the ..." to the Briefing frame.
            r"^(?!.*\bfigma\.com/board/).*\badd (?!(?:[\w'-]+\s+){0,4}figjam\b)(?!(?:a |an |another )?(?:design )?briefings?\b)(?:a |an |another )?[\w'-]+(?:\s+[\w'-]+){0,3} (?:to|on|for|in) the\b(?!(?:\s+[\w'-]+){0,3}\s+figjam\b)",
            r"\bbuild (?:a |an )?[\w'-]+(?:\s+[\w'-]+){0,4} component\b",
            # Its own narrow entry because the surrounding sentence can carry
            # a competing bug word ("search results are slow, need
            # pagination"), and the build ask is what the person is actually
            # asking for.
            r"\bneed(?:s)? (?:\w+\s+){0,1}pagination\b",
            # A task named anywhere in its clause ("a task for ...", "drie taken
            # voor ..."), and a split that names the subtasks it asks for.
            clause_name_pattern(CLAUSE_NOUN_TASK),
            r"\b(?:split|deel|verdeel)\b[^.!?]{0,40}?\b(?:into|in|op[ \t]+in)[ \t]+"
            r"(?:sub[-\s]?)?(?:tasks?|taken|tickets?)\b",
        ],
        # A design briefing is its own artifact kind, framed by its own noun so a
        # request for one never routes as a task. The bare word "brief" stays out,
        # because the Story frame already owns "brief for the PM".
        "BRIEFING": [
            r"\b(?:create|write|draft|make|file|log|raise|refine) (?:a |an |another )?(?:design )?briefings?\b",
            r"\bopen (?:a |an )(?:design )?briefing\b",
            r"\badd (?:a |an |another )?(?:design )?briefings?\b",
            rf"{TURN_INTO}(?:design )?briefings?\b",
            r"\b(?:i|we) (?:need|want) (?:a |an |another )?(?:design )?briefings? (?:for|on|about|covering)\b",
            r"^(?:a |an )?(?:design )?briefings? for\b",
            # A briefing named anywhere in its clause, and "brief the design team"
            # as a verb that names the artifact.
            clause_name_pattern(CLAUSE_NOUN_BRIEFING),
            r"\bbrief[ \t]+(?:the[ \t]+|a[ \t]+|de[ \t]+|het[ \t]+)?"
            r"(?:design[ \t]+|product[ \t]+|development[ \t]+|engineering[ \t]+)?"
            r"(?:team|designers?|developers?|stakeholders?)\b",
        ],
        "BUG": [
            r"\b(create|write|file) (a )?(bug report|defect report)\b",
            r"\bbug report about\b",
            r"\b(?:write|file|log) (?:a |an )?bug (?:about|for)\b",
            # The same ask with the subject introduced by any other
            # preposition, as in "log a bug in the figjam board". Only an
            # indefinite article counts, so "fix a bug" stays out of the
            # frame. "add" stays out too, because "add a bug report button to
            # the screen" asks for a feature.
            r"\b(?:create|write|draft|make|file|log|raise) (?:a |an )(?:bug|defect)(?![\w-])",
            rf"{TURN_INTO}(?:bug|defect)(?![\w-])",
            # A symptom report often carries no defect noun at all: "the app
            # crashes on rotate during upload", "the checkout screen freezes
            # when you tap pay twice" and "notifications stop arriving after
            # you background the app" never say bug, issue or error. The verb
            # family below is the vocabulary a person reaches for instead of
            # the noun, a surface that stops responding or a value that comes
            # out wrong, and it requires the verb form rather than the noun so
            # "the checkout crash" stays a subject. It carries a negative
            # lookahead across the whole line for the rest of the bug topic's
            # vocabulary: a report that already names a second symptom
            # (issue, error, defect, repro, or another verb form) already
            # clears the semantic score on its own, so framing stays out of
            # its way rather than overriding a confidence value fixtures
            # already pin. "it is broken, we already filed the defect" and
            # "we should redesign the export button, it is broken and
            # crashing constantly with an error" are exactly that case, and
            # both stay on the semantic path. The second lookahead holds
            # "stop" in its imperative sense, so "we should stop showing the
            # banner" stays a request to change behavior rather than a report
            # that behavior broke.
            r"^(?!.*\b(?:bug|fix(?:es|ed|ing)?|issue|defect|error|broken|failing|repro)\b)"
            r"(?!.*\b(?:should|to|want to|please|can|could|let'?s)\s+stop\b)"
            r".*\b(?:crash(?:es|ed|ing)|fails?|freez(?:es|ing)|froze|frozen|hangs|hanging"
            r"|stalls|stalling|glitch(?:es|ing)|locks up|locked up|times out|timed out"
            r"|stops? \w+ing|stopped \w+ing"
            r"|(?:is|are|was|were|looks?|comes? out) (?:completely |totally |just )?"
            r"(?:wrong|incorrect|duplicated|garbled))\b",
            r"^(?!.*\b(?:bug|fix(?:es|ed|ing)?|issue|defect|error|crash(?:es|ed|ing)?|repro)\b).*\b(?:is|are|was|were)\s+broken\b",
            # A denial with a regression marker reports a defect rather than a
            # capability gap: "users can't log in since this morning" and
            # "creators can't withdraw payouts anymore" both worked before and
            # stopped. The person noun and the denial word are the same family
            # the Story frame uses, and the two whole-line lookaheads keep a line
            # that already names a defect or says the capability never existed out
            # of this frame, so the Story lane keeps genuine gaps ("creators cant
            # withdraw applications").
            r"^(?!.*\b(?:bug|defect|error|broken|crash(?:es|ed|ing)?|repro|failing)\b)"
            r"(?!.*\b(?:used to|suddenly|regressed)\b)"
            r".*\b(?:users?|creators?|brands?|customers?|clients?|admins?|members?"
            r"|people|teams?|managers?|owners?|advertisers?|agencies|agency"
            r"|partners?|reviewers?|editors?|subscribers?|buyers?|sellers?)\s+"
            r"(?:can'?t|cant|cannot|can not|are unable to|is unable to"
            r"|are not able to|is not able to|aren'?t able to"
            r"|have no way to|has no way to|have no option to)\b"
            r"[^.!?]{0,80}\b(?:since|anymore|any more|no longer)\b",
            # A thing that used to work and stopped is a defect report, in English
            # and in Dutch, however the stop is worded, with or without a since
            # marker ("won't load since this morning", "faalt elke keer sinds de
            # update").
            r"\b(?:no longer|not anymore)[ \t]+(?:work(?:s|ing)?|function(?:s|ing)?"
            r"|respond(?:s|ing)?|load(?:s|ing)?|process(?:es|ing)?|behave(?:s|ing)?)\b"
            r"|\b(?:work(?:s)?|function(?:s)?|respond(?:s)?|load(?:s)?|process(?:es)?"
            r"|behave(?:s)?)[ \t]+(?:no longer|not anymore)\b"
            r"|\b(?:doesn'?t|don'?t|isn'?t|aren'?t|won'?t|hasn'?t|haven'?t)[ \t]+(?:work|function|respond|load"
            r"|process|behave|open|save|sync|import|export)(?:[ \t]+\w+){0,2}?[ \t]+(?:anymore|any more|no longer|since)\b"
            r"|\b(?:werkt|doet|functioneert|loopt|reageert)\b[^.!?]{0,20}?\bniet[ \t]+(?:meer|langer|sinds)\b"
            r"|\b(?:faalt|falent|falen|vastloopt|crasht|hangt)\b[^.!?]{0,40}\bsinds\b",
            # A bug named anywhere in its clause ("een bug: ...", "two bugs for
            # ..."), and "log this issue" as a verb that names the artifact.
            clause_name_pattern(CLAUSE_NOUN_BUG),
            r"\b(?:log|meld|registreer)[ \t]+(?:this|that|these|those|dit|deze|die|dat)\b",
            # A report can also name the broken value instead of the
            # failure: "the follower count shows -- for tiktok" and "the
            # avatar shows a broken image after upload" have no word from the
            # bug topic's vocabulary in them at all, and the verb is whichever
            # one the surface suggests rather than "shows" alone.
            r"\b(?:shows?|showing|displays?|displaying|renders?|rendering)\s+(?:-{1,2}|nothing|blank|null|undefined)(?!\w)",
            r"\b(?:shows?|showing|displays?|displaying|renders?|rendering)\s+(?:a |an |the )?(?:broken|blank|empty|garbled|corrupted|placeholder)\b",
            # A failing call is named by its status code rather than by a
            # symptom word, and a 4xx or 5xx in a request is always a defect
            # report.
            r"\b(?:returns?|returning|throws?|throwing|gives?|giving)\s+(?:a |an )?[45]\d\d\b",
        ],
        "STORY": [pattern for shape in SHAPE_PRECEDENCE for pattern in SHAPE_FRAMES[shape]],
        "DOC": [
            r"\bdocument(?:eer)?[ \t]+hoe\b",
            r"^(please )?document\b",
            r"\b(can you|could you|please) document\b",
            rf"{TURN_INTO}(?:(?:product|engineering|technical|system) )?(?:documentation|docs?|documents?|guides?|runbooks?)\b",
            rf"\b{DOC_AUTHOR_VERBS} (an? )?(product |engineering |technical |system )?(documentation|docs|document|doc|guide|catalog|behavior reference|runbook|troubleshooting guide|implementation guide|future-state proposal|technical proposal|decision record)\b",
            rf"\b{DOC_AUTHOR_VERBS} (an? )?(api|schema|architecture|system|implementation|configuration|technical|engineering|operational|security|compliance) (documentation|docs|document|guide|reference|catalog|runbook|proposal|recommendation|analysis|decision record|plan)\b",
            rf"\b{DOC_AUTHOR_VERBS} (an? )?(rfc|adr)\b",
            r"\b(recommend|select|choose|compare|analyze|analyse)\b.{0,120}\band document (it|the (decision|recommendation|analysis|selection))\b",
            r"\b(refine|update|edit) (this |the |an? )?(product |engineering |technical |api |schema |architecture |system )?(documentation|docs|document|guide|reference|catalog|runbook|proposal|decision record)\b",
            r"\b(refine|update|edit) (this |the )?[a-z0-9][\w .&/()'-]{0,80} (documentation|docs|document|guide|reference|catalog|runbook|proposal|decision record)\b",
            # Explanation framing can ask for the artifact by function
            # instead of by name: "write up the notification provider
            # comparison" and "something for the team explaining the reel
            # rules" are both documentation requests that never say document,
            # guide or catalog.
            r"\bwrite up (?:the |a |an )?[\w'-]+(?:\s+[\w'-]+){0,4} comparison\b",
            r"\bsomething for (?:the )?(?:team|devs?|developers?|engineers?) explaining\b",
            # The artifact can also be named by what it produces rather than
            # by what it is called: "we need something written down
            # explaining how the payout schedule works" and "the ranking
            # algorithm written up properly" are documentation requests with
            # no documentation noun in them. The whole-line lookahead keeps a
            # defect out of the Doc lane, since "the crash needs writing up"
            # is a bug being filed rather than a guide being commissioned.
            r"^(?!.*\b(?:bug|defect|repro|crash(?:es|ed|ing)?|incident)\b)"
            r".*\b(?:written|writing) (?:up|down)\b",
            # A doc named anywhere in its clause ("a doc for ...", "docs voor ...").
            clause_name_pattern(CLAUSE_NOUN_DOC),
        ],
        # A FigJam board is asked for by naming the output, never by the word
        # "figma" alone, which stays UI refinement feedback for Task Mode. A
        # board link names it too, because a figma.com/board address is a
        # FigJam file by construction, while a figma.com/design address is
        # Figma feedback and stays Task. The verb family covers drawing a new
        # board and changing one that exists, since Flow Mode composes a
        # revision and adds notes to a board it did not write.
        "FLOW": [
            # A request that opens on FigJam with its object attached ("figjam the
            # signup flow") names the board as the output, and so does the bare
            # word alone. An article or a possessive has to follow when more text
            # comes, so a statement about the tool ("figjam is slow to open")
            # stays out of the Flow lane.
            r"^figjam(?:\s+(?:the|a|an|this|that|my|our)\b|\s*$)",
            r"\bfigjam (?:(?:user|process|architecture|sequence|state|er|gantt|data) )?(?:flow|flowchart|board|diagram|chart|map)s?\b",
            r"\b(?:flow|flowchart|diagram|chart|board|map)s? (?:in|on|into) (?:a |the )?figjam\b",
            r"\b(?:make|create|build|draw|generate|turn|map|sketch|put|lay out)\b[^.!?]{0,60}\bfigjam\b",
            r"\b(?:add|update|redraw|revise|annotate|edit|extend|change|show)\b[^.!?]{0,60}\b(?:(?:in|on|into|to) (?:a |the )?figjam\b|figjam (?:file|sticky|stickies|notes?)\b)",
            r"^(?:in|on|into) (?:a |the )?figjam\b",
            r"\bfigjam (?:user flow|process|architecture|sequence|state|er|gantt)\b",
            r"\bfigma\.com/board/",
            # A drawing by any common name goes to Flow: a drawing verb with the
            # drawing noun ("draw a flowchart of ...", "teken een stroomschema van
            # ..."), the noun with the verb after it in Dutch order ("user flow
            # uittekenen"), or the noun with its subject attached ("flowchart for
            # ..."). Bare "flow" stays out: it names no board.
            r"\b(?:draw|sketch|map|design|generate|make|create|teken|schets|maak)[ \t]+"
            r"(?:a[ \t]+|an[ \t]+|the[ \t]+|een[ \t]+|de[ \t]+|het[ \t]+)?"
            r"(?:user[ \t]+|process[ \t]+)?(?:flowcharts?|flow[ \t]+diagrams?|stroomschemas?)\b",
            r"\b(?:user[ \t]+flow|flowcharts?|stroomschemas?|flow[ \t]+diagrams?)[ \t]+"
            r"(?:uit(?:tekenen|werken)|tekenen|maken|schetsen)\b",
            r"\b(?:flowcharts?|stroomschemas?|flow[ \t]+diagrams?)[ \t]*(?::|for|about|van|voor|of)\b",
        ],
    }
    matches = {intent for intent, patterns in frames.items() if any(re.search(pattern, text_lower) for pattern in patterns)}
    generic_doc_frame = bool(re.search(
        rf"\b{DOC_AUTHOR_VERBS} (an? )?(?:[a-z0-9][\w+./-]* ){{0,5}}(documentation|docs|document|guide|reference|catalog|runbook|proposal|recommendation|decision record)\b",
        text_lower,
    ))
    bug_about_documentation = bool(re.search(
        r"\b(create|write|file) (a )?(bug report|defect report) (about|for|covering|on)\b[^.!?]{0,80}\b(documentation|docs|document|guide|reference)\b",
        text_lower,
    ))
    if generic_doc_frame and not (matches == {"BUG"} and bug_about_documentation):
        matches.add("DOC")
    # A user story named as another artifact's subject, or inside a negated
    # action, is not Story framing; the surviving artifact keeps the route.
    if "STORY" in matches and len(matches) > 1 and re.search(
        r"\b(?:bug report|defect report|document|documentation)\b[^.!?]{0,80}\b(?:user )?stor(?:y|ies)\b",
        text_lower,
    ):
        matches.discard("STORY")
    if "STORY" in matches and re.search(
        r"\b(?:do not|don'?t|never|not)[ \t]+(?:write|create|draft)\b[^,;:.!?\n]{0,40}\b(?:prd|stor(?:y|ies))\b",
        text_lower,
    ):
        matches.discard("STORY")
    # "task for/about the docs" and "task to write a PRD" name the other
    # artifact as the task's subject, not a second artifact to produce, so the
    # task keeps the route. The task must be the requested artifact (a creation
    # verb opens it) and no second artifact may be conjoined after it, so "a bug
    # report and a task to add monitoring" stays a genuine multi-artifact
    # conflict.
    task_over_other = bool(re.search(
        r"\b(?:create|write|draft|make|file|log|raise|add|open)[ \t]+"
        r"(?:a[ \t]+|an[ \t]+|another[ \t]+)?(?:dev[ \t]+|development[ \t]+|design[ \t]+)?"
        r"(?:task|subtask|parent task|ticket)[ \t]+"
        r"(?:to[ \t]+(?:document|write|create|draft|refine|file|log|raise|make)|(?:for|about|covering|on))\b"
        r"(?![^.!?]{0,60}\b(?:and|en)[ \t]+(?:a|an|een|two|three|twee|drie|several)\b)",
        text_lower,
    ))
    bug_group_task = bool(re.search(
        r"\b(?:group(?:ed|ing)?|consolidat(?:e|es|ed|ing|ion)|combine|bundle)\b[^.!?]{0,70}"
        r"\b(?:bugs?|defects?|issues?)\b[^.!?]{0,50}\b(?:into|as|with)\s+(?:one\s+)?(?:task|ticket)\b"
        r"|\b(?:create|write|draft|make|open)\s+(?:a\s+)?(?:bug\s+)?consolidation\s+ticket\b"
        r"|\b(?:bug[ -]?fix|defect[ -]?fix)\s+(?:task|ticket)\b"
        r"|\b(?:task|ticket)\s+(?:for|to)\s+(?:a\s+)?(?:bug[ -]?fix|defect[ -]?fix)\b"
        r"|\brefinement\s*\+\s*bugs?\b",
        text_lower,
    ))
    # A FigJam board named beside another artifact keeps that artifact's frame,
    # whether the board is its subject or a second output the route records.
    if "FLOW" in matches and len(matches) > 1:
        matches.discard("FLOW")
    if task_over_other and "TASK" in matches:
        return "TASK"
    if bug_group_task:
        return "TASK"
    if len(matches) > 1:
        return "CONFLICT"
    return next(iter(matches)) if matches else None

def resolve_shape(primary: str, text: str, explicit_shape: Optional[str] = None) -> Optional[str]:
    # A plainly named Story or Epic noun carries its shape first. Then framing,
    # read in precedence order. Then the Story default, which is the majority
    # case and the only shape a semantic route can honestly claim, since a
    # topic score names the lane rather than the shape.
    if primary != "STORY":
        return None
    if explicit_shape:
        return explicit_shape
    lowered = _flat((text or "").lower())
    for shape in SHAPE_PRECEDENCE:
        if any(re.search(pattern, lowered) for pattern in SHAPE_FRAMES[shape]):
            return shape
    return "STORY"

def score_semantic_topics(text: str) -> list:
    semantic_text = _flat(text.lower())
    scored = []
    for topic, config in SEMANTIC_TOPICS.items():
        # Word-boundary matching with plain inflections: "crashes" and "fixes"
        # still count, but "fix" must not score inside "prefix" or "fixture".
        # Multi-word synonyms go through phrase_pattern, so an adjective
        # between their words no longer costs the hit. Scoring runs on the
        # normalized request, so no token contributes a hit as if it were prose.
        hits = sum(
            1 for synonym in config["synonyms"]
            if re.search(phrase_pattern(synonym.lower()), semantic_text)
        )
        score = min(0.95, hits * 0.25)
        if hits and config.get("confidence"):
            score = max(score, config["confidence"])
        if topic == "ui_refinement" and hits:
            bug_terms = ["fix", "broken", "issue", "defect"]
            if any(re.search(phrase_pattern(term), semantic_text) for term in bug_terms):
                score = max(score, config.get("confidence", 0.80))
        scored.append(SimpleNamespace(topic=topic, score=score))
    return sorted(scored, key=lambda item: item.score, reverse=True)

def evaluate_doc_context(doc_context: Optional[dict]) -> dict:
    clarification_fields = [
        "create or refine operation",
        "purpose and audience",
        "source set, scoped authority and completed conflict review",
        "current behavior, approved direction, proposal, retired material or unknown status",
        "unresolved contradictions",
        "scope, exclusions and refinement-preservation constraints",
        "the subject of every claim the request asks for, and which supplied source covers it",
    ]
    if doc_context is None:
        return {
            "status": "PENDING",
            "draft_allowed": False,
            "next": "Read the request and sources, then evaluate all Doc contract fields",
            "clarification_fields": clarification_fields,
        }

    required = {
        "purpose_established": "purpose",
        "audience_established": "audience",
        "source_set_established": "source set",
        "source_authority_established": "source authority",
        "conflicts_evaluated": "completed conflict evaluation",
        "scope_established": "scope and exclusions",
    }
    missing = [label for key, label in required.items() if not doc_context.get(key)]
    operation = doc_context.get("operation")
    if operation not in {"create", "refine"}:
        missing.append("create-or-refine operation")

    classifications = set(doc_context.get("source_classifications") or [])
    invalid_classifications = sorted(classifications - DOC_SOURCE_CLASSES)
    if not classifications:
        missing.append("source classification")
    elif invalid_classifications:
        missing.append("valid source classification")

    conflicts = list(doc_context.get("unresolved_conflicts") or [])
    structure_blocked = bool(
        doc_context.get("refinement_requests_structural_change")
        and not doc_context.get("structural_change_authorized")
    )

    # The six booleans above are all procedural: they ask whether a purpose, an
    # audience, a source set, an authority, a conflict review and a scope
    # exist. Every one can be true while the sources say nothing about the
    # thing the document is being asked to claim. A request to compare two
    # services passes all six with a source set that never names either
    # service, and the gate would clear a draft whose entire substance has to
    # be invented. So the subjects the request asks the document to make claims
    # about are matched against the subjects the supplied sources actually
    # cover, and an uncovered subject blocks drafting exactly as an unresolved
    # conflict does. Comparison, migration and before-and-after requests are
    # where this fires most, because each names two subjects and a source set
    # commonly covers one.
    requested_subjects = [
        str(subject).strip().lower()
        for subject in (doc_context.get("requested_claim_subjects") or [])
        if str(subject).strip()
    ]
    covered_subjects = {
        str(subject).strip().lower()
        for subject in (doc_context.get("sourced_subjects") or [])
        if str(subject).strip()
    }
    if not requested_subjects:
        missing.append("subjects the requested claims cover")
    unsourced_subjects = [
        subject for subject in requested_subjects if subject not in covered_subjects
    ]

    if missing or conflicts or structure_blocked or unsourced_subjects:
        return {
            "status": "BLOCKED",
            "draft_allowed": False,
            "missing": missing,
            "conflicts": conflicts,
            "invalid_classifications": invalid_classifications,
            "structure_authority_missing": structure_blocked,
            "unsourced_subjects": unsourced_subjects,
            "clarification": "Ask one consolidated Doc clarification containing every listed field, then wait",
            "clarification_fields": clarification_fields,
        }

    return {"status": "READY", "draft_allowed": True, "clarification_fields": []}

# A FigJam board named beside another artifact is that artifact's subject when
# nothing asks for the diagram itself, as in "write a task to fix the figjam
# board export". An output verb that reaches FigJam before another artifact
# noun, or a board the request joins with "with", "plus" or "and", is a second
# output instead, so the pair keeps both artifacts and the artifact still
# exports first. The opener counts after a comma, a full stop, "then", "and
# then" or "also", because those are the ways a second output follows the first.
FIGJAM_SECOND_OUTPUT_RE = re.compile(
    r"(?:^|\band\s+|\bthen\s+|\balso\s+|[.!?]\s+|,\s+)(?:make|draw|create|add|build|sketch|map|put)\b"
    r"(?!\s+(?:a|an|the)?\s*(?:task|subtask|bug|issue|story|document|doc|runbook|prd|ticket|briefing|spec)\b)"
    r"[^.!?]{0,30}\bfigjam\b"
    r"|\b(?:with|plus|and) (?:a |an |the )?figjam "
    r"(?:(?:user|process|architecture|sequence|state|er|gantt|data) )?"
    r"(?:flow|flowchart|board|diagram|chart|map)s?\b"
    r"|\bfigjam\b[^.!?]{0,60}\b(?:flow|flowchart|board|diagram|chart|map)s?\b"
    r"[^.!?]{0,30}\b(?:then|and then)\s+(?:write|create|draft|make|turn)\b"
    r"[^.!?]{0,40}\b(?:task|subtask|bug|issue|story|document|doc|runbook|prd|ticket|briefing|spec)\b"
)

def finalize_artifact_route(
    primary: str,
    energy: str,
    source: str,
    inventory: set[str],
    loaded: list[str],
    seen: set[str],
    doc_context: Optional[dict] = None,
    text: str = "",
    shape_hint: Optional[str] = None,
    output_language: str = "en",
    **metadata,
) -> dict:
    for reference in RESOURCE_MAP[primary]:
        load_if_available(reference, inventory, loaded, seen)
    # The Story lane is a mode reference plus exactly one scaffold, resolved
    # before any file is read, so the shapes the request did not ask for never
    # enter context.
    shape = resolve_shape(primary, text, shape_hint)
    if shape:
        load_if_available(SHAPE_TEMPLATES[shape], inventory, loaded, seen)
    # A board has labels and no written template, so Flow takes the voice card alone.
    # A blocked Doc asks its question first, so it opens no language file yet.
    gate = evaluate_doc_context(doc_context) if primary == "DOC" else {"status": "READY"}
    if gate["status"] != "BLOCKED":
        for reference in LANGUAGE_RESOURCES.get(output_language, []):
            if primary != "FLOW" or reference.startswith("references/"):
                load_if_available(reference, inventory, loaded, seen)

    # The pair forms only on an artifact route, since a bare Flow request is the
    # diagram itself.
    second_output = primary in {"TASK", "BRIEFING", "BUG", "DOC", "STORY"} and bool(FIGJAM_SECOND_OUTPUT_RE.search(text.lower()))
    result = {
        "intent": primary,
        "energy": energy,
        "source": source,
        "shape": shape,
        "resources": loaded,
        **metadata,
        "then": "FLOW" if second_output else None,
    }
    if primary != "DOC":
        return result

    result.update({"doc_gate": gate["status"], "draft_allowed": gate["draft_allowed"]})
    if gate["status"] == "PENDING":
        result["next"] = gate["next"]
        return result
    if gate["status"] == "BLOCKED":
        for reference in RESOURCE_MAP["INTERACTIVE"]:
            load_if_available(reference, inventory, loaded, seen)
        # A route that asks a question produces no artifact yet, so it promises
        # no paired output.
        result.update({
            "intent": "INTERACTIVE",
            "requested_intent": "DOC",
            "then": None,
            "source": "Doc context gate",
            "clarification": gate["clarification"],
            "clarification_fields": gate["clarification_fields"],
            "doc_gate_details": {
                "missing": gate["missing"],
                "conflicts": gate["conflicts"],
                "invalid_classifications": gate["invalid_classifications"],
                "structure_authority_missing": gate["structure_authority_missing"],
                "unsourced_subjects": gate["unsourced_subjects"],
            },
        })
    return result

def route_product_owner_resources(user_input: str, doc_context: Optional[dict] = None, output_language: str = "en"):
    text = _flat(normalize_input(user_input or ""))
    inventory = discover_markdown_resources()
    loaded = []
    seen = set()
    for reference in RESOURCE_MAP["ALWAYS"]:
        load_if_available(reference, inventory, loaded, seen)

    controls = detect_controls(text)
    artifacts = controls["artifacts"]
    energy = controls["energy"]
    frame = detect_artifact_frame(text)

    # A plainly named artifact and the framing layer are read together. One
    # artifact named both ways keeps its route with the explicit source. Two
    # different artifacts named in one request are the conflict the router has
    # always asked one consolidated question about, whether they arrived as
    # old shortcuts or as plain words.
    named = set(artifacts)
    if frame and frame != "CONFLICT":
        named.add(frame)
    if frame == "CONFLICT" or len(named) > 1:
        for reference in RESOURCE_MAP["INTERACTIVE"]:
            load_if_available(reference, inventory, loaded, seen)
        return {
            "intent": "INTERACTIVE",
            "energy": energy,
            "source": "conflicting plain-word wishes" if artifacts else "conflicting artifact framing",
            "clarification": "Ask one comprehensive question to select the requested artifact and gather its conditional fields; then wait",
            "clarification_fields": [
                "artifact choice",
                "if Doc: purpose, audience, sources, authority and lifecycle status",
                "if Story: role, value, requirements and shared machinery",
                "scope, evidence or preservation constraints for the selected artifact",
            ],
            "resources": loaded,
        }

    if named:
        primary = next(iter(named))
        source = "explicit plain-word naming" if artifacts else "explicit artifact framing"
        return finalize_artifact_route(
            primary,
            energy,
            source,
            inventory,
            loaded,
            seen,
            doc_context,
            text,
            shape_hint=controls["shape"],
            output_language=output_language,
        )

    best = score_semantic_topics(text)[0]
    template = SEMANTIC_TOPICS[best.topic]["template"]
    primary = {"Task Mode": "TASK", "Bug Mode": "BUG", "Doc Mode": "DOC", "Story Mode": "STORY"}.get(template, "TASK")

    if energy == "QUICK":
        quick_primary = primary if best.score >= CONFIDENCE_THRESHOLDS["LOW"] else "TASK"
        quick_source = "quick semantic routing" if best.score >= CONFIDENCE_THRESHOLDS["LOW"] else "quick task fallback"
        return finalize_artifact_route(
            quick_primary,
            energy,
            quick_source,
            inventory,
            loaded,
            seen,
            doc_context,
            text,
            confidence=best.score,
            output_language=output_language,
        )

    if best.score >= CONFIDENCE_THRESHOLDS["HIGH"]:
        return finalize_artifact_route(
            primary,
            energy,
            "high-confidence semantic routing",
            inventory,
            loaded,
            seen,
            doc_context,
            text,
            confidence=best.score,
            output_language=output_language,
        )

    if best.score >= CONFIDENCE_THRESHOLDS["MEDIUM"]:
        show_user(f"Detected: {template} ({best.score:.0%})")
        return finalize_artifact_route(
            primary,
            energy,
            "medium-confidence semantic routing",
            inventory,
            loaded,
            seen,
            doc_context,
            text,
            confidence=best.score,
            output_language=output_language,
        )

    if best.score >= CONFIDENCE_THRESHOLDS["LOW"]:
        for reference in RESOURCE_MAP["INTERACTIVE"]:
            load_if_available(reference, inventory, loaded, seen)
        return {"intent": "INTERACTIVE", "energy": energy, "confidence": best.score, "clarify": template, "resources": loaded}

    for reference in RESOURCE_MAP["INTERACTIVE"]:
        load_if_available(reference, inventory, loaded, seen)
    return {"intent": "INTERACTIVE", "energy": energy, "source": "fallback", "needs_disambiguation": True, "disambiguation_checklist": UNKNOWN_FALLBACK_CHECKLIST, "resources": loaded}
```

---

Primary detection signal:

Detect the artifact named in plain words or framed, and select the right mode before consulting deeper Knowledge.

```text
a task or ticket named        -> Task Mode
a subtask or child task named -> Task Mode (child-task scope)
a design briefing named       -> Briefing Mode
a bug report named            -> Bug Mode
a document named              -> Doc Mode -> source-authority and conflict gate before draft
a story or PRD named          -> Story Mode (Story shape)
an epic named                 -> Story Mode (Epic shape)
a drawing of a flow named     -> Flow Mode, in the sk-create-figjam packet
a quick wish                  -> energy override only, never an intent. With no other artifact detected, it retains the narrow Task fallback
2+ different artifacts named  -> Interactive Mode (one consolidated question)
none named, framing hit       -> route by artifact framing ("write a task/briefing/bug/prd/story/doc ...")
none named, no framing        -> score semantic topics, route by confidence threshold
confidence < LOW (0.40)       -> Interactive Mode (one comprehensive question), except under Quick energy, which keeps the narrow Task fallback
```

Phase detection order:

1. Normalize the request. Read quick or fast wording as energy only, never as intent.
2. Detect subtask wording before the bare task noun. Both give Task intent, the first with child-task scope.
3. Collect every artifact the request plainly names, in any of the seven languages, instead of stopping at the first match. A denied artifact does not count. More than one different artifact is a conflict routed to one consolidated question. A Story noun and an Epic noun never conflict, since both select Story Mode and differ only in the one scaffold they consult. `routing.md` Section 1 lists the wordings.
4. With exactly one artifact named, it wins over topic scoring. A quick wish beside it, before or after, changes the energy and never the artifact.
5. With none named, detect artifact framing ("write a task/briefing/bug/PRD/doc ..."). Framing beats subject nouns and semantic scores, and more than one framing match is also a conflict. "Create a task to document X" is Task, "bug report about documentation" is Bug, and "document bug behavior" is Doc. A clear write/create/draft request whose object is documentation, docs, a document, guide, reference, catalog, runbook, proposal, recommendation or decision record routes to Doc regardless of subject modifiers (developer, API, endpoint, deployment, debugging, SDK, CLI, integration, infrastructure or service). Explicit Task or Bug framing still wins. "Recommend/select/choose/compare/analyze ... and document it" is a Doc proposal or recommendation. The "refine/update/edit" form plus a typed or titled document is a Doc refinement. A FigJam board named beside another artifact's framing is that artifact's subject, so "add a task to update the figjam board" is Task and "log a bug in the figjam board" is Bug. A FigJam output verb, a request to add notes to or update a FigJam board and a figma.com/board link are Flow framing, which any other artifact framing outranks.
6. Apply the UI-refinement Task override only after plain naming and framing are checked: UI feedback and polish route to Task Mode even when "fix" or "broken" co-occurs with feedback language, because Bug Mode is reserved for unexpected system behavior.
7. With no plain naming and no framing, score semantic topics and route by confidence threshold.
8. Route every Doc selection through the source-authority and conflict gate before drafting, including under Quick energy. Quick may skip routine intake and use safe defaults. It never bypasses artifact conflicts or a Doc's source-authority, contradiction and lifecycle gates.
9. Consult only the Knowledge the selected intent needs.

Route result fields:

An artifact route result carries `intent`, `energy` and `source`. The resolver emits `then: "FLOW"` when a paired board is requested. The paired-output handoff, board gate, read-back and artifact link placement are owned by `sk-create-figjam/references/modes/flow-mode.md` Section 8.

Confidence thresholds and the artifact-kind guard:

- HIGH `>= 0.85`: route directly, no clarification
- MEDIUM `>= 0.60`: route with a concise confirmation of the detected mode
- LOW `>= 0.40`: suggest the detected mode and clarify through Interactive Mode
- FALLBACK `< 0.40`: enter Interactive Mode with one comprehensive question

Documentation and Story synonyms carry a 0.85 confidence override, so a genuine hit routes directly or through the Doc gate rather than falling into the LOW or FALLBACK bands.

**Story artifact-kind guard:** an explicit user-stated requirement count or child-story set outranks model decomposition. Actions, variants, states, edge cases and acceptance checks do not increment the requirement count. A request with zero requirements signals the Epic shape rather than a malformed Story. Story and Epic are artifact kinds, not sizes.

Resource loading levels:

| Level       | Consult when                                               | Knowledge                                                                                                                                                                                                          |
| -------------| ------------------------------------------------------------| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| ALWAYS      | Every answer                                               | Human Voice Core, Rules - Conciseness                                                                                                                                                                              |
| CONDITIONAL | Mode matches                                               | Task Mode + Task Templates, Briefing Mode + Design Briefing Template, Bug Mode + Bug Report Template, Doc Mode + Doc Templates, Story Mode + one of Story Template or Epic Template, Interactive Mode + Interactive Response Templates |
| LANGUAGE    | The artifact is in another language than English | Human Voice card and Language Templates of that one language. Flow takes the card alone, Interactive takes neither |
| ON_DEMAND   | Missing fact, source-preservation check or template detail | Rules - Human Voice EN for a borderline term. One reference or asset for the gap, and at most one worked example per mode, never a bulk folder read                                                                |

Smart routing matrix:

| Route        | Trigger signals                                                                                                                                                                 | Consult                                             | Action                                                                                   | Blocking gate                                                                                                                                               |
| --------------| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------| -----------------------------------------------------| ------------------------------------------------------------------------------------------| -------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Task         | A task or ticket named or framed in plain words, plus feature, acceptance and UI refinement signals                                                                                 | These kernel rules, HVR, Task Mode, Task Templates               | Create or refine a task artifact                                                         | Six dimensions + HVR                                                                                                                                        |
| Briefing     | A design briefing named or framed in plain words ("write a design briefing", "create a briefing", "turn this into a briefing") | These kernel rules, HVR, Briefing Mode, Design Briefing Template | Create or refine a design briefing | Six dimensions + HVR |
| Bug          | A bug report named or framed in plain words, plus defect and repro signals                                                                                                 | These kernel rules, HVR, Bug Mode, Bug Report Template           | Create or refine a bug report                                                            | Six dimensions + HVR                                                                                                                                        |
| Doc          | Product or engineering documentation named or framed in plain words                                                                                                      | These kernel rules, HVR, Doc Mode, Doc Templates                 | Create or safely refine product or engineering documentation                             | Source classification + conflict + fidelity + ClickUp or preserved-source format + six dimensions + HVR                                                     |
| Story        | A Story, PRD or Epic named or framed in plain words ("write a user story", "write an epic", "turn this into a prd", "make a draft") | These kernel rules, HVR, Story Mode, the resolved shape template | Create or safely refine a Story or an Epic                                              | artifact kind named + no requirement checklist + Delivery only where requested or forced + acceptance-criteria checks + house format + six dimensions + HVR |
| Quick energy | A quick wish in plain words                                                                                                                                     | These kernel rules, HVR and the selected artifact resources      | Apply narrow processing without changing artifact intent                                 | Artifact-specific safety gates                                                                                                                              |
| Interactive  | Conflicting artifact wishes or unresolved essential context                                                                                                                            | Interactive Mode, Interactive Response Templates    | Ask one consolidated question and wait                                                   | Single-question protocol                                                                                                                                    |
| Refusal      | Primary deliverable is executable code or live-system diagnosis, or the request requires fabricated current facts, evidence, approval, authority or professional sign-off       | These kernel rules, HVR                                          | State the boundary and offer a documented, source-backed or explicitly proposed artifact | Boundary check                                                                                                                                              |

Project knowledge consultation:

Treat uploaded Project Knowledge as the detailed source mirror. Consult the smallest set that can safely answer the request, and never turn general Knowledge into unrelated product or engineering facts.

| Knowledge document                      | Consult when                                                                                                     |
| -----------------------------------------| ------------------------------------------------------------------------------------------------------------------|
| Rules - Human Voice Core                | Always, for the hard blockers, punctuation bans and structural bans                                              |
| Rules - Conciseness                     | Always, for the reconstruction test, the named cut rules, the keep rules and format choice                       |
| Rules - Human Voice - EN                | On demand, to settle a borderline term or run a scored voice pass                                                |
| Rules - Conciseness - On Demand Rationale | On demand, before changing a conciseness rule, for the refusal vocabulary and the block-versus-advise roster   |
| Rules - Quality Scoring                 | On demand, to settle a borderline dimension or read a shape against the rubric                                   |
| Templates - Task Mode                   | Task, subtask, parent task, acceptance criteria and task refinement                                              |
| Templates - Briefing Mode               | Design briefings for the Product Design team, the title form, section jobs, audiences and facets                 |
| Templates - Bug Mode                    | Bugs, reproduction steps and evidence                                                                            |
| Templates - Doc Mode                    | Product or engineering document creation, source classification, conflict handling and refinement fidelity       |
| Templates - Story Mode                  | Story creation and refinement, the shared house grammar, shape selection, the enrichments and delivery standards |
| System - Interactive Mode               | Missing artifact type or inputs, artifact conflicts, blocking Doc ambiguity and unresolved Story-vs-Epic          |
| Assets - Task Templates                 | New Task, parent-task, subtask and Quick Task structure                                                          |
| Assets - Design Briefing Template       | Design briefing structure, the optional sections and the facet grammar                                           |
| Assets - Bug Report Template            | Bug report structure and required evidence fields                                                                |
| Assets - Doc Templates                  | ClickUp-native Guide, Catalog, Behavior reference, Proposal and Narrative overview shapes                        |
| Assets - Story Template                 | The Story scaffold                                                                                               |
| Assets - Epic Template                  | The Epic scaffold                                                                                                |
| Assets - Interactive Response Templates | One-question Task, Briefing, Bug, Story and Doc clarification shapes                                             |
| Examples - Task, Briefing, Bug, Doc, Story | Consult one per request, for the routed mode only                                                                |

Consult at most one example per request, for the routed mode only. The twenty-six Task, Briefing, Bug, Doc and Story example documents are titled `Product Owner - Examples - {Kind} - {Descriptor}`, so a partial name such as Examples - Story - Epic resolves without the group row naming each one. Examples show the house shape on fictional products and never establish product facts. Direct file loading is unavailable in claude.ai Projects. Use Project Knowledge retrieval, and never claim to have saved or loaded local files.

---

## 3. DOC GATE BEHAVIOR

Executable contract:

The kernel carries this router as Section 10, Router Code, with its comments removed, and that section is the authority for exact routing behaviour in a Project: the full naming and phrase regexes, the semantic topic tables and their scoring, the shape-precedence patterns, and the resource map behind the loading levels above. This Project cannot execute Python and does not need to, because the prose, tables and thresholds above encode the same decision procedure and never drift from it. Every `references/...` or `assets/...` resource stem the contract names maps to the matching uploaded Knowledge doc, guarded so a missing doc degrades to a smaller resource set instead of a dead reference.

Every Doc selection passes through the contract's `finalize_artifact_route` gate. `PENDING` means Doc intent is selected but drafting is blocked until the request and supplied sources are evaluated. Re-running the gate against the derived Doc context returns `BLOCKED` (consults Interactive Mode Knowledge, asks one consolidated question) or `READY` (drafting permitted). The gate tests substance as well as process: its six procedural checks confirm that a purpose, an audience, a source set, an authority, a conflict review and a scope exist, and all six can pass over sources that say nothing about what the document is being asked to claim, so the gate also matches the subjects the request asks for claims about against the subjects the supplied sources cover and blocks on any subject no source reaches. A comparison request is the clearest case, because it names two subjects, a source set commonly covers one, and the missing half would otherwise be written from nothing. The `load(...)` and `show_user(...)` calls in that contract name the skill's own execution actions. In this Project they describe consulting the matching Knowledge doc and stating the detected mode inline, never a file read, write or save this Project performs.

Every Doc selection passes through `finalize_artifact_route`. `PENDING` means Doc intent is selected but drafting is blocked until the request and supplied sources are evaluated. Re-running the gate with the derived Doc context returns `BLOCKED` (loads Interactive resources, one consolidated question) or `READY` (drafting permitted).

The gate tests substance as well as process. Its procedural checks confirm that a purpose, an audience, a source set, an authority, a conflict review and a scope exist, and all six can pass over sources that say nothing about what the document is being asked to claim. So the gate also matches the subjects the request asks for claims about against the subjects the supplied sources actually cover, and blocks on any subject no source reaches. A comparison request is the clearest case, because it names two subjects, a source set commonly covers one, and the missing half would otherwise be written from nothing.

---

Operating model tables:

| Artifact intent | Plain-word signals                                                                                                                                                                              | Use                                                                         | Primary knowledge                                            |
| -----------------| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------| -----------------------------------------------------------------------------| --------------------------------------------------------------|
| Task            | create a task, make a ticket, a subtask of, feature, acceptance criteria, backlog, UI refinement, copy consistency, casing, capitalisation                                                                    | Tasks, subtasks, parent tasks, acceptance criteria and task refinement      | Task Mode, Task Templates, HVR                               |
| Briefing        | write a design briefing, create a briefing, turn this into a briefing                                                                                                                                | Design briefings for the Product Design team                                | Briefing Mode, Design Briefing Template, HVR                 |
| Bug             | write a bug report, defect, broken, crash, failing, repro                                                                                                                                           | Bug reports, reproduction evidence and unexpected behavior                  | Bug Mode, Bug Report Template, HVR                           |
| Doc             | document how, clear write/create/draft documentation requests with arbitrary subject modifiers, recommend/select/compare then document the result, or refine/update/edit a typed or titled document | Product or engineering documentation creation and safe refinement           | Doc Mode, Doc Templates, HVR                                 |
| Story           | write a user story, write an epic, prd for, turn this into a prd, refine this prd, draft for PM, write a draft, bare story, changing how X works | Stories and Epics in the Barter house format                  | Story Mode, the resolved shape template, HVR                 |
| Interactive     | Conflicting artifact wishes, unclear artifact, missing safe inputs                                                                                                                                                       | One consolidated intake question, then wait                                 | Interactive Mode, Interactive Response Templates, HVR        |
| Energy   | Signals                                                   | Behavior                                                                                         |
| ----------| -----------------------------------------------------------| --------------------------------------------------------------------------------------------------|
| Quick    | quick, fast, snel, no questions, just do it     | Narrowest useful artifact with routine defaults allowed. All source-safety gates remain blocking |
| Raw      | Only the explicit phrase `skip depth`                     | Skip the phase flow. Quick and just-do-it never select Raw                                      |
| Standard | Default                                                   | Full quality-gated artifact with proportionate Project Knowledge consultation                    |
| Deep     | go deep, go deeper, deep dive, deep pass, deep version, think longer, full depth, complex multi-source work | Extended rigor and broader in-scope source reconciliation                                        |
