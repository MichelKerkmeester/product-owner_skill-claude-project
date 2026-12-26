---
title: "Product Owner Task Templates"
description: "Copy/apply templates for Product Owner standalone tasks, parent tasks, subtasks, quick tasks and feedback tickets."
contextType: general
importance_tier: important
trigger_phrases:
  - "task templates"
  - "standalone task template"
  - "parent task template"
  - "subtask template"
  - "quick task template"
  - "feedback ticket template"
version: 0.17.0.13
---

# Product Owner Task Templates

Copy/apply templates for Product Owner task deliverables.

- **Loading Condition:** CONDITIONAL, with `references/modes/task-mode.md` whenever Task intent is selected
- **Purpose:** Provides the canonical task, parent task, subtask, quick task and feedback ticket scaffolds a new task artifact is copied from
- **Scope:** The five task shapes, the sections each one requires and the two requirement-section patterns
- **Output Path:** `export/[###] - task-[description].md`, or the existing task filename on a source sync

---

## 1. OVERVIEW

### Purpose

Provides reusable markdown scaffolds for standalone tasks, parent tasks, subtasks, quick tasks and feedback tickets.

### Usage

Load this asset with Task Mode. Copy the matching template, remove optional sections that do not apply and preserve source structure when the user asks for sync or refinement.

---

## 2. CANONICAL TASK TEMPLATE

Worked example: [`examples/task/task-example-ui-refinement.md`](../examples/task/task-example-ui-refinement.md) shows the full task shape applied to design-parity work, with functional scope protected and accessibility verification included.

```markdown
# {Team} - {App} - {Area} - {Detail}

## About

* * *

{One or two short paragraphs describing the task, why it matters and what outcome it should create.}

#### **Open questions**

* * *

- {Question the task leaves open}

#### **References**

* * *

Flows

- [{Flow name}](figma-url)

Page

- [{Page name}](figma-url)

Components

- [{Component name}](figma-url)

#### **Epic**

* * *

- `{Epic name}`

#### **Story**

* * *

- [{Story H1}](<[###] - Story-[description].md>)

#### **Parent task**

* * *

- [{Parent task title}](url)

#### **Related tasks**

* * *

- [{Related task title}](url)

#### **Related tickets**

* * *

- [{Related ticket}](url)

##   

## Requirements

* * *

1\. **{Item Title}**

* * *

{1-2 short paragraphs describing the expected outcome and why it matters.}

**Checklist**

- [] {Actionable requirement}
- [] {Actionable requirement}

**User Story**

- **Given:** {context}
- **When:** {action}
- **Then:** {outcome}

2\. **{Item Title}**

* * *

{1-2 short paragraphs describing the expected outcome and why it matters.}

**{State} State**

* * *

{Part}

- [] {Actionable requirement}
- [] {Actionable requirement}

{Part}

- [] {Actionable requirement}

**{Next State} State**

* * *

{Part}

- [] {Actionable requirement}

```

A task built around component surfaces opens each section on a bold area heading in place of a numbered title. The rest of the section keeps the same shape:

```markdown
## Requirements

* * *

### **{Area} - {Surface} - {Part}**

* * *

{Short description of the surface and what it does.}

**Checklist**

- [] {Actionable requirement}
- [] {Actionable requirement}

### **{Area} - {Surface} - {Next Part}**

* * *

{Short description.}

**{Part}**

* * *

{Sub-part}

- [] {Actionable requirement}

{Sub-part}

- [] {Actionable requirement}

```

### Notes For Use

- Title the task by the rule in `AGENTS.md`, Artifact Titles. A task or subtask leads with its team and a parent task with its app. A team the source does not name is asked for or left out
- The task uses `* * *` as its divider, never `---`. A divider goes under `## About`, under `## Requirements`, under each context heading, under each section title and under each bold state label, and nowhere else. No divider separates one requirement section from the next
- Context blocks are `#### **{Name}**` headings, each with a divider. Remove any block that does not apply. `Open questions` holds what the task leaves open, one question per bullet, and names who decides when it is not plain
- A `##   ` spacer heading always sits on the line above `## Requirements`, so the context blocks and the requirements read apart in ClickUp
- Open each requirement section in one of two ways. A numbered bold title, `1\. **{Title}**`, suits a behavior sequence, such as pin, view and unpin. A bold area heading, `### **{Area} - {Surface} - {Part}**` with ` - ` between the parts, suits a task built around component surfaces, such as a header in its collapsed and expanded states. Keep one way per task
- A section with one part sets its items under `**Checklist**`. A section with more than one part replaces that label with a bold label per state or part, such as `**Collapsed State**` and `**Expanded State**`, each with a divider, and a plain-text sub-label above each checklist, such as `Header`, `Chat Info` or `Usage`
- If the user provides source content, preserve it and only normalize what the user asked to normalize
- When the task shares behavior with sibling tasks, add `Related tasks`
- A parent task, related task, ticket or epic that was named but not linked keeps its own bullet as backticked plain text, `` - `{Task title}` ``, the same shape `#### **Epic**` uses above. Never fabricate a URL to complete the link, and never move a named parent into About prose because no link was supplied
- A Task in a Story bundle follows the task path and Story-link contract in Story Mode Section 7. Omit `#### **Story**` for a task that belongs to no Story
- Do not end a newly authored or rewritten bullet item with a full stop

---

## 3. PARENT TASK TEMPLATE

Use this when one parent task coordinates several subtasks.

Worked example: [`examples/task/task-example-standard-feature.md`](../examples/task/task-example-standard-feature.md) shows shared feature scope stated once while independent child tasks retain their own implementation detail. A design token release ships as one ticket per app instead, shown in [`examples/task/task-example-ds-variables.md`](../examples/task/task-example-ds-variables.md) in the ClickUp format the team ships.

```markdown
# {App} - {Initiative} - {Area}

## About

* * *

{Short overview of the initiative and why the subtasks exist.}

#### **References**

* * *

Flows

- [{Flow name}](figma-url)

##   

## Requirements

* * *

1\. **{Subtask Name}**

* * *

[{Subtask Title}](url)

2\. **{Subtask Name}**

* * *

[{Subtask Title}](url)

3\. **{Subtask Name}**

* * *

[{Subtask Title}](url)

```

---

## 4. SUBTASK TEMPLATE

Use this when the work belongs to a larger parent task.

Worked example: [`examples/task/task-example-subtask.md`](../examples/task/task-example-subtask.md) shows a bounded child task that separates zero-result recovery from request failure without leaking permission state. Subtasks split by platform live in [`examples/task/task-example-ds-variables.md`](../examples/task/task-example-ds-variables.md): each carries only its own token file and the checks that file needs, under a parent that holds the shared change list.

```markdown
# {Team} - {App} - {Area} - {Detail}

## About

* * *

{1-2 short paragraphs describing this subtask's scope within the parent task.}

#### **References**

* * *

Components

- [{Component name}](figma-url)

##   

## Requirements

* * *

**{Item Title}**

* * *

{Short description.}

**Checklist**

- [] {Actionable requirement}
- [] {Actionable requirement}

```

---

## 5. QUICK TASK TEMPLATE

Use this for direct small updates when the request is explicit.

Worked example: [`examples/task/task-example-quick.md`](../examples/task/task-example-quick.md) shows exact replacement copy, a zero-day edge and an explicit no-layout-change boundary in the compact shape.

```markdown
# {Team} - {App} - {Area} - {Detail}

## About

* * *

{Brief explanation of the change and why it matters.}

##   

## Requirements

* * *

**{Item Title}**

* * *

{Short description.}

**Checklist**

- [] {Actionable requirement}
- [] {Actionable requirement}

```

Number the requirement sections that open on a bold title when there are two or more, written `1\. **{Title}**`, `2\. **{Title}**` in order. A single section takes no number: it opens on its bold title alone, `**{Title}**`, with the divider under it as usual, because a lone `1.` reads as the start of a list that never continues. The backslash before the full stop keeps ClickUp from reading each title as a new numbered list, which restarts every section at 1 because the divider under each title ends the list.


---

## 6. FEEDBACK TICKET TEMPLATE

Use this for one round of product review feedback on a feature, such as a design QA pass or an acceptance round. One ticket holds one app and one kind of feedback: `Logic` for behavior and flow, `UI/UX` for visual and interaction detail. A round that covers two apps and both kinds becomes four tickets, and an app or kind with no items gets no ticket.

Worked example: [`examples/task/task-example-feedback.md`](../examples/task/task-example-feedback.md) shows a UI/UX ticket with grouped items, a Code and Figma screenshot pair and a Code-only pair for an item with no Figma frame.

```markdown
# {Team} - {Feature} - Feedback #{Round} - {App}: {Logic | UI/UX}

## About

---

Feedback from Round #{Round} of product review on {Feature} ({App}).
{This feedback is release blocking. | This feedback is not release blocking.}

#### **References**

---

**Flows**

---

*   [{Flow name}](figma-url)

###   

## Feedback

---

### **{Screen or Area}**

---

1\. **{Item Title}**

---

{One or two sentences on what is wrong now, measured against Figma or the expected behavior.}

**Checklist**

- [] {Actionable fix}
- [] {Actionable fix}

Code
![]({built-screen screenshot url})

[Figma](figma-frame-url)
![]({figma frame screenshot url})

###   

### **{Next Screen or Area}**

---

2\. **{Item Title}**

---

**What happened?**

1. {Step}
2. {Step}
3. {What went wrong}

**Checklist**

- [] {Expected behavior, written as the fix}

Recording
[{recording url}]({recording url})
```

### Notes For Use

- The title names the team, the feature, the round, the app and the kind, in that order. The Barter Managed tickets read `BM - Chat Prompts MVP - Feedback #1 - Partner: UI/UX`
- About states the round and the feature in one line and whether the feedback blocks the release in a second line. Use the release line the requester gives, and ask when it is missing
- `#### **References**` is optional. Use it for the Figma flows the reviewer worked from, and close it with a `###   ` spacer heading
- `## Feedback` replaces `### Requirements`. Group items under `### **{Screen or Area}**` headings when the ticket covers more than one screen. A ticket with one area keeps its items flat
- Number items across the whole ticket, never per group, written `1\. **{Title}**` with the full stop escaped. A number the reviewer gave stays as given, gaps included
- A short description is optional. Write it when the checklist alone does not show what is wrong now
- Every item has a `**Checklist**`. Write each line as the fix or the expected result, never as the complaint. A reviewer's question stays a question when the decision is open, such as `Can the field validate the link format?`
- A Logic item may add `**What happened?**` with numbered steps, a `Note:` with bullets and a `Recording` link. A UI/UX item names the design token, component layer or value the fix needs, in backticks
- A screenshot pair is a `Code` line and a `Figma` line, each above its images, with the Figma frame link on the `Figma` label when the reviewer gave one. Keep the pair in that order. A doc page push sets the pair side by side in columns. Leave out a side with no screenshot, and never write a placeholder image
- Put `###   ` before each group heading after the first, so the groups read apart in ClickUp
