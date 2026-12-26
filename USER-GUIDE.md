# Product Owner User Guide

> One line in, a ready-to-ship task, bug, Story or doc out. Ask for a diagram and Product Owner composes a framed FigJam board, checked against its sources before a single shape lands. This guide covers the steps you take yourself: setup, everyday requests, checks, updates and fixes.

---

## 1. OVERVIEW

Product Owner turns rough notes, screenshots and pasted text into backlog work your team can pick up straight away. It writes tasks, subtasks, design briefings, bug reports, Stories, Epics and product or engineering docs. It also draws diagrams on FigJam boards: user flows, processes, architectures, sequences, state machines, data models and plans.

Say what you need in your own words, for example:

```text
make a ticket for the creator payout pause
write a user story for saved searches
can you look at the onboarding emails?
```

Product Owner works out the rest and asks one question when the answer would change the result.

Two habits run through every request. It asks before it guesses, in one combined question rather than a drip of them. And it writes nothing to ClickUp or Figma until you say yes in the same chat.

Pick by where you chat with Claude:

| Where you chat | What it delivers |
| --- | --- |
| Claude Desktop or claude.ai, connectors on | Drafts, FigJam boards and ClickUp pushes, each after your yes |
| Claude Desktop or claude.ai, no connector | Every draft, and a diagram as a checked Mermaid model to keep |
| Claude Code, Codex, OpenCode or another terminal agent | The same drafts saved under `export/`, set up as `README.md` describes |

New here? Section 2 sets up either route and connects ClickUp and Figma once per account. Everything else works without them. Run each setup step on one line in a terminal, from the repository folder.

---

## 2. SET UP

Both routes run the same rules and the same templates. Pick the one that matches where you chat, or set up both.

### In a claude.ai Project

A Project cannot write files, so each artifact renders in the chat first, in a Deliverable Block with the path it would carry.

1. On claude.ai, make a Project named **Product Owner**.
2. Paste `claude project/Custom Instructions.md` into the Project's custom instructions.
3. Remove superseded knowledge uploads, then upload all 85 files in `claude project/knowledge/` with their filenames unchanged, as `claude project/README.md` lists them.
4. Start a chat and ask for a task. The reply opens with a Deliverable Block, the artifact rendered in the side panel.

### In a terminal agent

Writing tickets, stories and docs needs no package and no API key.

1. Clone the repository:

   ```bash
   git clone https://github.com/MichelKerkmeester/product-owner_create-tickets-and-stories.git
   cd product-owner_create-tickets-and-stories
   ```

2. Open the folder in an agent CLI that reads `AGENTS.md`, such as Claude Code, Codex, OpenCode or Pi, and point the model at that file. It reads the hub `SKILL.md` and `ROUTER.md`, then the packet that fits the request. From then on it works as the Product Owner.
3. Ask for a task:

   ```text
   I need a task for the creator payout pause feature.
   ```

   A feature name is not a scope, so the first reply saves one question as `export/001 - task-creator-payout-pause-clarification.md` and drafts nothing. Answer it in one message and the task lands in `export/002 - task-creator-payout-pause.md`.

Your generated files stay local. `.gitignore` keeps everything under `export/` out of git except `.gitkeep` and `export/benchmark/`, and your dotenv file and filled push targets in `claude project/local/` stay local too.

### Connect ClickUp and Figma

This step is optional. Set it up once per Claude account. In Claude Desktop and claude.ai, both are remote connectors run by ClickUp and Figma, so nothing installs on your computer.

**What you need**

- **A Claude plan that allows connectors.** ClickUp documents adding its server under **Settings > Connectors** on Pro, Team and Enterprise plans
- **A ClickUp account** with access to the workspace you push to. Sign-in is OAuth, and ClickUp's server takes no API key
- **A Figma account** for boards. Figma limits a Starter plan and a View or Collab seat to six tool calls a month, which one or two boards can use up
- **The Product Owner Project**, from the steps above

**Add the connectors**

1. In Claude Desktop or claude.ai, open **Settings > Connectors**.
2. **ClickUp:** add ClickUp from the connector list. If it is not listed, add a custom connector with the URL `https://mcp.clickup.com/mcp`.
3. **Figma:** add Figma from the connector list. If it is not listed, add a custom connector with the URL `https://mcp.figma.com/mcp`.
4. Sign in when each one asks, and allow access.

Menu names can differ by Claude version. The two URLs are the ones ClickUp and Figma publish.

**Switch them on in each chat**

Open **Projects > Product Owner**, start a new chat and switch ClickUp and Figma on under **+ > Connectors**. A connector switched off in the chat counts as no connector, so the Project drafts and offers no push.

### Connect ClickUp and Figma from a terminal agent

A terminal agent has no claude.ai connectors. The repository carries its own Code Mode setup instead: `.utcp_config.json` registers the `clickup_official` and `figma` manuals, and `.mcp.json` and `opencode.json` start the vendored server in `mcp-code-mode/` through `scripts/code-mode.cjs`. The same config registers the `aside` and `chrome_devtools_live` manuals, which the ClickUp gap pass and columns routine drive. The server needs Node 24, because its `isolated-vm` sandbox has no build for a later Node. The launcher finds an installed Node 24 through nvm, fnm, volta or `PATH` even when your default `node` is newer.

```bash
cp .env.example .env                      # figma_FIGMA_API_KEY, optional
nvm install 24                            # or any manager, as long as a Node 24 is installed
cd mcp-code-mode/mcp-server && nvm exec 24 npm ci && nvm exec 24 npm run build && cd ../..
```

Restart the agent CLI so it reads its file: Claude Code reads `.mcp.json` and OpenCode reads `opencode.json`. Codex reads neither, so register `node scripts/code-mode.cjs` there as an MCP server named `code_mode`, run from the repository folder with `UTCP_CONFIG_FILE=.utcp_config.json`. The first ClickUp call opens a ClickUp sign-in in the browser, since `mcp-remote` authenticates with OAuth and needs no key. FigJam boards draw through Figma's hosted MCP when your agent CLI connects it.

### Draw through Figma Desktop

When your agent CLI has no Figma MCP connection, Flow Mode can draw user flows and processes with no lanes through Figma Desktop with `figma-ds-cli`. Set it up once per machine:

```bash
bash mcp-figma/scripts/install.sh          # figma-ds-cli 1.2.0 or later, from the silships repository
figma-ds-cli --version                     # must print 1.2.0 or later
```

Then import the bridge plugin once in Figma Desktop and run `figma-ds-cli connect --safe` in each session. The README's "Draw Through Figma Desktop" section has every step, and [mcp-figma/INSTALL-GUIDE.md](./mcp-figma/INSTALL-GUIDE.md) covers the daemon and troubleshooting. A Project cannot run this route.

---

## 3. ASK FOR AN ARTIFACT

### Ask In Plain Words

Describe what you want in plain words, and Product Owner works out the rest. It asks one question when the answer would change the result. A few you can send as written:

- `I need a task for the creator payout pause feature.` starts with one question, because a feature name alone gives no scope. Say what should change and for whom, and it drafts at once
- `Add a "Copy link" button to the share sheet. Make it quick.` accepts smart defaults and drafts at once
- `write a Story for saved searches and break it into tasks` returns a Story and its tasks together
- `turn this QA feedback on the booking flow into tickets` returns feedback tickets
- `put the launch plan on a FigJam gantt chart` draws a board, as Section 4 shows

| What you say | Result |
| --- | --- |
| "make a ticket for ...", "task fix the login flow" | A development task with its requirements and QA checklist |
| "a subtask of ...", "a child task under ..." | A subtask under a parent task |
| "create a briefing for ..." | A design briefing for the Product Design team |
| "log a bug about ...", "the app freezes when ..." | A bug report with steps, expected behavior and evidence |
| "write a user story ...", "write a PRD for ..." | A Story with numbered Given/When/Then acceptance criteria |
| "write an epic for ..." | An Epic with its goal and scope, ready to split into Stories |
| "write a runbook for ...", "document how X works" | A guide, catalog, behavior reference, runbook, API reference or proposal |
| "draw the flow ...", "a FigJam diagram of ..." | A diagram on a FigJam board, covered in Section 4 |
| "quick ticket ...", "make it quick" | The leanest draft with smart defaults, beside any wish above |

Need a Story and its tasks together? Ask for both in one message, such as "write a Story for saved searches and break it into tasks". The Story arrives with one task file per task, under one number.

Have notes from a review round on a built feature? Ask for feedback tickets, such as "turn this QA feedback on the booking flow into tickets". You get one ticket per app and kind of feedback, Logic or UI/UX, grouped by screen. The question asks for whatever your notes leave out among the team, the feature name, the round number and whether the feedback blocks the release.

### What It Asks Back

Most requests start with one question, and nothing is drafted until you answer it. The question gathers everything still open in one message: scope, platforms, evidence for a bug, the user and the value for a Story. A doc request also asks which sources to trust, which one wins a conflict and whether each claim is current, approved or only proposed.

Answer in one message and the next reply is the draft. Gaps with a safe default are filled and listed for you to check, so small things never trigger a second round of questions. Only a source conflict, a source you promised but have not sent or a decision you called unsettled can hold the draft again.

Titles follow your backlog: a label joined by ` - ` from broad to specific, with no date. A task, subtask or bug leads with the team that builds it, `FE`, `BE`, `FS`, `DATA` or `DS`, so the question asks for the team when your request names none. A Story leads with the app, an Epic with `Epic` and a briefing with `Briefing`. On a quick request no routine question is asked and the title leaves the team out. A title you give is used as written.

### What Comes Back

Every delivery follows the same shape, so you know where to look:

- **The artifact.** In a terminal it is saved under `export/` and read back before the reply, such as `export/009 - task-payout-pause.md`. In a claude.ai Project it renders first in the chat, with the path it would carry
- **A voice check.** One `HVR self-scan:` line counts the AI writing tells it found and fixed
- **A quality line.** Such as `Quality: every floor met | Kind: Task | Energy: Standard`
- **Open items.** Every assumption and addition, numbered, each with what to confirm or strike
- **One closing line.** The ClickUp offer when ClickUp is connected, otherwise `Want me to change anything?`

### Set the Depth

The default is a Standard pass, which weighs the work from at least three angles such as the user, the business and delivery. You can push it either way with plain words:

| Say | Energy | What changes |
| --- | --- | --- |
| "make it quick", "quick" or "just do it" | Quick | Skips routine questions and fills safe defaults. Never skips a promised source or an unsettled decision |
| Nothing | Standard | The full pass, with one question when something is missing |
| "go deep", "think longer" or "full depth" | Deep | Weighs all five angles: user, business, technical, risk and delivery. Consults your sources more broadly |
| "skip depth" | Raw | Skips the thinking pass and goes straight to the draft |

---

## 4. DRAW A FIGJAM DIAGRAM

Paste screenshots, a Figma link, a product doc, a schema or a plan, and ask for a board. Product Owner picks the diagram your reader needs, models it with every item tied to its source, checks the model against the type's rules and composes a finished board. No dragging boxes. No guessing at a step the sources never showed.

### Seven Diagram Types

The reader's question picks the type. Name one if you know it, or let it recommend one.

| Your reader asks | Type |
| --- | --- |
| Which screens does a person pass through, and where do they choose? | User flow |
| Who does what, in which order, and where does work change hands? | Process, with a lane per team |
| What parts make up this system and how do they connect? | Architecture |
| In what order do these parties exchange messages? | Sequence |
| Which states exist and what moves the thing between them? | State |
| Which entities exist, what fields do they carry and how do they relate? | ER |
| Which tasks and phases are active when? | Gantt |

When two types fit, such as an architecture and a sequence for the same system, its first reply asks only which question your reader has, before any other question. When the type you named does not match what the sources describe, that first reply says so and recommends the better fit.

### Ask for a Board

```text
draw the flow of the location change from these screenshots
make a FigJam flow from the signup doc
a FigJam diagram of the booking status lifecycle from the bookings doc
put the launch plan on a FigJam gantt chart
```

Before it models anything, it interviews you in short rounds until the Brief is ready to draw. The Brief holds nine rows, opening with who reads the board, the one question it answers and what that reader should decide afterwards. Every question shows its reading of your sources and a recommended answer, so "use your recommendations" is always a valid reply. An unanswered row proceeds on that recommendation, marked assumed.

Standard energy caps the interview at three rounds and Deep at five. With a quick wish there are no rounds: it sends one proposed Brief with every inferred row marked, and an offer to draw unless you correct it.

Three settings shape the board, each with a default you can override in plain words:

- **Detail level.** `Balanced` keeps what carries the story. `Simplified` keeps only the main steps and their order. `Faithful` keeps every source item and splits into several diagrams when one would overflow
- **Audience.** `Mixed` uses component names and plain verbs. `Engineer` keeps exact names, paths and status codes. `Executive` names capabilities and outcomes
- **Reading distance.** `Laptop` for one reader at arm's length. `Meeting screen` cuts labels to 32 characters for a shared call. `Wall` cuts the node budget to about two thirds and labels to 25 characters for a review room

### Four Stops Before a Board Lands

A board goes into a shared Figma plan, so the write sits behind stops you control:

1. **The playback.** One reply restates the question, the outcome, what each source settled and every fact it assumed. Answer it, or correct a row. A yes here writes nothing
2. **The gate.** A separate reply shows the checked model and names the Figma plan and the new file, or the FigJam file you named, what the write adds, any notes it plans, the tool calls it will spend and how to undo it. It also gives three glance lines: what the eye should land on first, second and last
3. **The write.** Only a yes to the gate's own question writes. A yes to anything else never does
4. **The read-back.** It reads the board back from Figma and counts what landed against the model, such as `Read-back: 8 of 8 nodes, 8 of 8 connectors, 2 of 2 decision exits labelled, first glance: the failed payment`. A mismatch is reported as measured, and the board is never called done

The reply then gives the board URL first and the read-back line second. An `Extensions:` line counts any notes, a `Left out:` line names any cut, split, later board or point the sources left open and a `Finding:` line carries each open point. The voice check comes last.

### What a Composed Board Looks Like

Every board comes out finished, on an 8 pixel grid, with nothing to tidy by hand:

- **A framed board.** One white section holds everything, named after the board's title
- **A title and subtitle.** The title in 64 pixel type, with a one-sentence subtitle under it
- **Zones.** Tinted sections group related steps. A zone never takes the colour of a step inside it, and two neighbouring zones never read as one
- **Colour by kind.** The same colour means the same thing on every board: a light blue start, light yellow decision diamonds, a light green goal, a light orange exit and a light red error. Colour never stands alone, because shapes, outlines and labels carry the meaning too
- **A key.** Under the diagram, with one sample of every colour, line and arrow the board uses and nothing else
- **One pink outline.** A heavy pink outline marks the one thing to see first, such as the failed payment on a checkout flow. It is the heaviest line on the board, and the key names it `In focus`, with the reason it is marked when the model gives one
- **A source line.** Under the key, naming what the board was drawn from

A model too big for one readable board becomes an overview board and a detail board, offered together, never a thinner board that quietly drops steps. When you asked for one board, it cuts the part your reader needs least instead, names it on the `Left out:` line and offers the split.

### Revise or Replace a Board

Send the board's link with what should change. A board written in another session works too, because it reads the board back first.

- **Add notes.** Numbered pins with a sticky legend, or a single sticky, go on top of the board after your yes. The diagram underneath stays as it was
- **Change what the board says.** The change goes into the model and the board is composed again after a playback of the rows it touches and a fresh yes. The new board lands beside the old one first and is read back
- **Remove the old board.** It asks once the new one checks out, and deletes the old board only on that second yes. With no second yes, both stay
- **Restyle by hand.** It never moves, resizes or recolours a composed shape. A custom colour or a nudge to one node is a quick edit in FigJam, and it names the node so you can find it
- **Change the look of every board.** Which colour means what, the first-glance accent, the type sizes and the words on the key live in one design file, `sk-create-figjam/assets/templates/figjam-design.md`. Edit it once and every board composed after it follows. An edit that would weaken contrast or compete with the pink outline falls back to the shipped value, and the reply names it on a `Finding:` line. In a claude.ai Project the design arrives as the Knowledge file Assets - Flow Board Design

After two attempts at the same board it stops and asks what is wrong rather than composing a third.

### What It Will Not Draw

Pie charts, mindmaps, Venn diagrams, class diagrams, journeys, timelines, quadrant charts, C4 diagrams, git graphs and requirement diagrams are out of scope. It says so plainly and offers the nearest type it does draw: journeys become user flows, timelines become gantt charts with milestones, class diagrams become ER diagrams and C4 diagrams become architectures. When two or three steps would read better as a list, it says that too.

---

## 5. STEER THE RESULT

### Answer the Open Items

Every addition you did not ask for sits under Open items, numbered, with what the source said and what is still open. Reply with the numbers to strike or confirm, such as "drop 2, confirm 1 with Amsterdam time", and it revises the draft. Anything you did not say stays out of the artifact as fact.

### Refine What You Already Have

Paste an existing task, briefing, Story, Epic or doc and say what should change. The refinement keeps its section names, order, links and identifiers, and touches only what you named. In a terminal it saves under the original file name and never overwrites your source. Ask for a full restructure or ClickUp normalization explicitly when you want one.

### Pair an Artifact With a Board

Ask for both in one message, such as "write a Story for the new checkout and make a FigJam flow of its screens". The Story comes first, saved and read back. The board follows from it, with its own playback and gate. Once the board checks out, its link is written into the Story's Flows group and the Story is delivered again, so the copy you keep points at the board.

---

## 6. SEND IT TO CLICKUP

### The Offer

With the ClickUp connector on, every delivery closes on an offer and waits. Without push targets it asks where the artifact goes:

`Where in ClickUp should this go? Send a list link, or I'll upload it as a private doc, which I recommend for now.`

Reply with a list link for a task or a space or folder for a private doc. The push keeps headings, bold text and checkboxes as real formatting, and the reply confirms the body it reads back matches. A link you send is used for that push only. A yes covers one push and never carries over to the next.

### Name Your Push Targets

Tell it once where each kind of work goes, and the offer names the right list or doc for you: `Want me to push this to {that list}, or upload it as a private ClickUp doc instead?` It still waits for your yes.

1. Copy `claude project/templates/Product Owner - Local - Push Targets.md` into `claude project/local/`, which git ignores, so a filled copy never reaches the repository.
2. In ClickUp, open each list your artifacts go to and copy its link from the address bar. Add it under **Lists**, below the team that owns it, with the name your team uses for it.
3. Do the same under **Docs** for each doc that collects pages, such as release notes. A document then lands as a new page in that doc.
4. Upload the filled copy to your own **Product Owner** Project's knowledge, beside the shared files. Terminal agents read the same file from `claude project/local/`, so one copy serves both.

When more than one list could fit, the offer names them and asks which.

---

## 7. CHECK THAT IT WORKS

**ClickUp.** Ask `Add a "Copy link" button to the share sheet. Make it quick.` The reply renders the task and closes on the ClickUp offer. Name a target and allow the ClickUp tools if Claude asks. The reply then names what it created and confirms the body it read back matches.

**Figma.** Ask `Draw the flow for resetting a password: the sign-in page, a forgot-password link, an email with a reset link and a new-password page. Make it quick.`

1. The first reply is the playback: one proposed Brief with the rows it assumed and an offer to draw. Answer `Yes`. Nothing is written yet.
2. The gate follows as its own reply and names your Figma plan. Answer `Yes` and allow the Figma tools if Claude asks.
3. The reply gives the board URL and a `Read-back:` line, such as `Read-back: 6 of 6 nodes, 6 of 6 connectors`. Open the URL to see the board.

A Mermaid block with a note that there is no Figma connector means the connector is off in this chat. Section 9 has the fix.

**The clone itself.** In a terminal agent, run the repository's gates from the repository folder:

```bash
bash benchmark/gates/run_gates.sh
```

A healthy tree ends with `all 18 gates pass`. A standalone clone with no shared skill folder above it ends with `16 of 18 gates pass, 2 skipped`. The gates cover routing, the output format, links and the vendored skills, and they test the repository, not a model. `benchmark/gates/README.md` documents each one.

---

## 8. UPDATE

1. Pull the newest files from the repository.
2. Bring the vendored skills in step with the public Skilled repository. This command also runs the gates:

   ```bash
   bash scripts/update-vendored.sh
   ```

   It reads a cached clone of the public repository, so no checkout of Skilled is needed. It prints a `rebuild:` line for any server whose source or dependencies moved, and those lines run before the gates. `--package NAME` limits the run to one entry and `--ref REF` reads another branch, tag or commit. [scripts/README.md](./scripts/README.md) Section 5 covers the rest, including how to vendor a new skill.
3. If you use a Project, paste the new `claude project/Custom Instructions.md` into its instructions and re-upload every changed file in `claude project/knowledge/` under the same filename. A Project reads hand-written copies of the skill files, so a change to a template reaches it only after you upload its knowledge file. The live Project is a separate manual upload.
4. Run the checks in Section 7 again.
5. Read the newest release notes to see what changed: `changelog/v1.0.50.0.md` for the hub, `sk-product-owner/changelog/v1.2.31.0.md` for the backlog and doc packet and `sk-create-figjam/changelog/v1.0.26.0.md` for the FigJam packet.

---

## 9. TROUBLESHOOTING

| What you see | Why | What to do |
| --- | --- | --- |
| No ClickUp offer at the end of a reply | The ClickUp connector is off in this chat or not added | Check **+ > Connectors** in the chat, then **Settings > Connectors** |
| A Mermaid block and "no Figma connector" instead of a board | The Figma connector is off in this chat or not added | Check **+ > Connectors** in the chat, then **Settings > Connectors** |
| It asks where in ClickUp every time | No push targets file is uploaded, or nothing in it fits the artifact | Add the list or doc under a name that says what goes there and upload the file again, as Section 6 shows, or send a list link |
| The ClickUp task shows `##`, `**` or `- []` as text | The push used the plain description field | Ask it to update the task through `markdown_description`, and report it as a defect |
| `Read-back: not possible` with a limit named | Your Figma plan or seat has used its monthly tool calls | The board may still exist, so open your FigJam drafts. Upgrade the seat, or wait for the limit to reset |
| `Read-back: not possible, the connector has no read tool` | The Figma connector exposes no read tool in this chat | The board is not checked, so look at it yourself before you rely on it |
| A plain board with no title, zones or key, and the reply says it was generated | Figma's own generator drew it, because the compose tool was not available | The diagram follows the model, only plainer. Reconnect the Figma connector and ask it to compose the board again |
| A sign-in loop or an access error | The connector's sign-in expired or lacks workspace access | Remove and add the connector again under **Settings > Connectors** |
| It mentions `figma-ds-cli` or Figma Desktop | That is the terminal route, which a Project cannot run | Add the Figma connector, as Section 2 shows. `README.md` sets up the desktop route for terminal agents |
| A ClickUp tool error that names a parameter | ClickUp changed its tool fields | It reads tool names from the connector at run time. Report the error with the tool name |
| A ticket or bug request replies with a question | The scope, a promised source or a decision is missing | Answer in one reply, or ask for a quick pass to accept smart defaults for the scope |
| The request routed to the wrong artifact | Framing outranked a topic word, or no artifact was named | Name the artifact in plain words. In a terminal, check it with `python3 benchmark/router/route_contract.py --request "<request>"` |
| No `Path:` or `Verified:` line in a terminal reply | The read-back failed twice | Treat the artifact as undelivered and rerun the request |

`README.md` Section 15 lists the rest, such as a Doc request that stops before drafting and a Story with no Requirements section.

---

## 10. RELATED RESOURCES

- [README.md](./README.md): What Product Owner is, how it works and the full setup for terminal agents
- [AGENTS.md](./AGENTS.md): The entry point, export protocol and routing rules your agent follows
- [sk-create-figjam/SKILL.md](./sk-create-figjam/SKILL.md): The FigJam diagram workflow and the Figma tools it calls
- [sk-product-owner/SKILL.md](./sk-product-owner/SKILL.md): The rules behind every task, briefing, bug, Story, Epic and doc
- [claude project/README.md](./claude%20project/README.md): What the Project contains and how to upload it
- [mcp-click-up/SKILL.md](./mcp-click-up/SKILL.md): The ClickUp tools and their parameters
- [mcp-figma/INSTALL-GUIDE.md](./mcp-figma/INSTALL-GUIDE.md): The Figma Desktop route, its daemon and troubleshooting
- [SYNC.md](./SYNC.md): How the Project package is kept in step with the skill
