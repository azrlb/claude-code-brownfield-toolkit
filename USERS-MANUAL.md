# Claude Code Global Toolkit — User's Manual

**Version 1.0 — March 2026**
**For creators and builders who work through Claude Code.**

---

## Table of Contents

1. What This Toolkit Does
2. Installation (One Time Only)
3. Your Four Commands
4. Day-to-Day Workflow
5. Greenfield vs. Brownfield — When Does It Switch?
6. What Happens Behind the Scenes
7. The Three Agents Explained
8. Semantic Code Search (code-memory)
9. Agent Teams — The Parallel QA Watcher
10. Troubleshooting
11. Maintenance
12. File Reference
13. Quick Reference Card
14. When and Why — Practical Guidance for Every Action

---

## 1. What This Toolkit Does

You've had two recurring problems working with Claude Code:

**Problem 1 — Lost Knowledge.** You build hundreds of scripts and snippets over time. Claude can't remember what worked, what failed, or where the good patterns live. Every new session starts from scratch, and session summaries eat your context window.

**Problem 2 — Greenfield Drift.** Claude's default instinct is to write new code from scratch. In a brownfield project (which most of your projects become after a few days), you want it to find and adapt existing working patterns instead of reinventing them.

This toolkit solves both problems by:

- Installing three specialized agents with persistent memory that survives across sessions, days, and weeks
- Adding hooks that automatically enforce brownfield-first development on every code change
- Setting up semantic search so Claude can find code by intent, not just keywords
- Giving you four simple slash commands that handle everything

**You don't need to remember how any of this works internally.** The four commands are all you need. The rest is autonomous.

---

## 2. Installation (One Time Only)

### Prerequisites

You need a Linux machine (Linux Mint, Ubuntu, or similar) with:

- Claude Code CLI installed and authenticated
- Node.js 18 or newer
- Python 3.10 or newer
- Internet connection (for the initial setup)

### Steps

Transfer the `claude-toolkit.tar.gz` file to your Linux machine. Then open a terminal:

```bash
# Go to where you downloaded the file
cd ~/Downloads

# Extract it
tar xzf claude-toolkit.tar.gz

# Enter the directory
cd claude-toolkit

# Make the script executable
chmod +x setup-claude-toolkit.sh

# Run it
./setup-claude-toolkit.sh
```

The script will:

1. Check that all prerequisites are installed
2. Install `uv` (Python package runner) if missing — needed for semantic search
3. Install `tmux` if missing — needed for Agent Teams
4. Create the directory structure under `~/.claude/`
5. Copy all agents, commands, settings, and memory files into place
6. Back up any existing CLAUDE.md or settings.json before overwriting

**You only run this once.** After that, everything is available in every Claude Code session, in every project directory, forever.

### After Installation — Enable Agent Teams

This is optional but recommended. In Claude Code:

1. Type `/config`
2. Enable `agentTeams`

This lets you run parallel agents (e.g., one coding, one doing QA).

---

## 3. Your Four Commands

These are the only things you need to remember. Type them in Claude Code.

### `/init-project` — First Time in a Project

**When:** The very first time you open Claude Code in a project directory.

**What it does:**

1. Creates a `.claude/` directory in your project
2. Indexes the entire codebase for semantic search
3. Runs the pattern librarian to catalog all files and patterns
4. Creates a project-specific CLAUDE.md with detected tech stack and structure
5. Primes the brownfield enforcer with the project's patterns
6. Sets up a Task list for tracking work

**How long:** A few minutes for large projects. Worth the investment.

**Example:**
```
cd ~/projects/my-project
claude
/init-project
```

### `/new-project` — Starting Something from Scratch

**When:** You're creating a brand new project with no existing code.

**What it does:**

1. Sets the brownfield enforcer to LEARNING mode
2. The enforcer watches what you build and records patterns silently
3. It does NOT slow you down by searching for patterns that don't exist yet
4. When enough patterns accumulate, it suggests switching to brownfield mode

**Example:**
```
mkdir ~/projects/my-new-app
cd ~/projects/my-new-app
claude
/new-project
```

### `/resume` — Coming Back to a Project

**When:** Every time you start a new session in a project you've worked on before. This is probably your most-used command.

**What it does:**

1. Runs the session resumer agent (fast, uses Haiku model)
2. Loads state from Tasks, agent memory, and recent git history
3. Gives you a compact briefing of where you left off
4. Jumps straight into work — no re-explaining needed

**Example:**
```
cd ~/projects/my-project
claude
/resume
```

You'll see something like:
```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
PROJECT RESUME: my-project
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

STATUS: Extracting pool/spa data from 681 comps
LAST SESSION: Got selectors working for primary field, started secondary
BLOCKER: Secondary data is in a different page section
NEXT STEP: Map spa iframe selectors using pool pattern

CONTEXT:
- Branch/approach: Direct API integration (not legacy scraper)
- Recent changes: Added user-export feature to data-processor.js
- Open questions: Whether secondary uses same page structure
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

### `/catalog` — Refresh the Pattern Index

**When:** After major changes, after a big refactor, or when you feel like Claude is losing track of what's current.

**What it does:**

1. Re-scans all files and re-classifies them (current/legacy/experimental)
2. Updates the pattern librarian's memory with changes since last catalog
3. Re-indexes the semantic search
4. Updates the brownfield enforcer's pattern knowledge

**Example:**
```
/catalog
```

---

## 4. Day-to-Day Workflow

### Morning Routine

```
cd ~/projects/whatever-youre-working-on
claude
/resume
```

That's it. Claude loads up, knows where you left off, and you start working.

### During Work

Just work normally. Talk to Claude, ask it to build things, fix things, add features. Behind the scenes:

- Every time Claude tries to write or edit a file, the brownfield hook fires
- The enforcer checks for existing patterns before new code is written
- When code is modified, the post-hook reminds Claude to update its memory
- You don't see most of this — it just happens

### If You Need to Switch Projects

```
cd ~/projects/other-project
claude
/resume
```

The agents automatically scope to whichever project directory you're in. Their memory is organized by project name internally.

### End of Day

Just close the terminal. The Stop hook fires and Claude saves state to Tasks and agent memory. When you `/resume` tomorrow, everything is there.

### If Claude Gets Confused Mid-Session

If Claude starts going off-track (writing greenfield code when it shouldn't, or forgetting what patterns exist), you can say:

- "Check the brownfield enforcer memory for this project"
- "What patterns do we already have for this?"
- "Search the codebase for existing [whatever] patterns"

The enforcer will re-check and get back on track.

---

## 5. Greenfield vs. Brownfield — When Does It Switch?

This is the key question. Here's how to think about it:

**Greenfield** means there are no existing patterns to protect. You're building from nothing. Every line of code is new. Use `/new-project` for this.

**Brownfield** means there are established patterns that should be reused, not rewritten. You're extending and adapting what already works. Use `/init-project` for this.

**The transition is a spectrum, not a switch.** In practice:

| Phase | Days | What's Happening | Mode |
|-------|------|-----------------|------|
| Blank slate | Day 0 | Empty directory, no code yet | LEARNING |
| Scaffolding | Days 1-2 | Building basic structure, first scripts | LEARNING |
| Foundation | Days 3-5 | Core patterns established, things work | **Transition zone** |
| Extension | Day 5+ | Adding features to working foundation | ENFORCING |

**How to switch:** When you feel like the project has a working foundation — meaning there are patterns you'd be annoyed to see rewritten — tell Claude:

> "Switch this project to brownfield mode"

Claude will update the project CLAUDE.md from `LEARNING` to `ENFORCING`. From that point, every code change gets checked against existing patterns first.

**Claude will also suggest the switch.** When the enforcer has accumulated enough patterns in learning mode, it will proactively suggest that it's time to switch to enforcing mode. You just confirm.

**You can always switch back.** If you're doing a major rewrite or starting a completely new module, you can temporarily go back to learning mode:

> "Put the enforcer in learning mode for this new module"

---

## 6. What Happens Behind the Scenes

You don't need to know this to use the toolkit, but it helps understand what's happening.

### The Hooks (Autonomous Enforcement)

The `settings.json` file contains three hooks that fire automatically:

**PreToolUse Hook (Write|Edit)** — Before Claude modifies ANY file, this fires. It injects a message into Claude's context that says "have you consulted the brownfield enforcer?" If the enforcer hasn't been consulted for the current task, Claude will delegate to it before proceeding.

**PostToolUse Hook (Write|Edit)** — After Claude modifies a file, this fires. It reminds Claude to record what was changed in the enforcer's memory: what pattern was used, whether it was new or adapted, and whether any selectors or approaches are now confirmed working.

**Stop Hook** — When a session ends, this fires. It reminds Claude to save all current state to Tasks and agent memory before closing.

### Persistent Memory

Each agent has a memory directory that persists on your filesystem:

```
~/.claude/agent-memory/
├── brownfield-enforcer/
│   └── MEMORY.md          ← Patterns, decisions, selectors
└── pattern-librarian/
    └── MEMORY.md           ← Project catalogs, file classifications
```

These files grow over time. The more you use the toolkit, the more knowledge accumulates. This is the core innovation — knowledge lives on disk, not in the context window. It survives autocompacts, session boundaries, and reboots.

When an agent is invoked, the first 200 lines of its MEMORY.md are loaded into its system prompt. If memory exceeds 200 lines, the agent consolidates older entries into summaries and archives details to separate files.

### Tasks (Filesystem State)

Claude Code's Tasks feature writes work state to `~/.claude/tasks/`. This replaces your old system of session summaries. Tasks are persistent files that track what you're working on, what's blocked, and what's next. They survive everything — compacts, session restarts, reboots.

---

## 7. The Three Agents Explained

### Brownfield Enforcer

**Role:** Gatekeeper. Prevents unnecessary new code.

**How it works:** Before any code modification, it searches the semantic index and its own memory for existing patterns. If it finds a 70%+ match, it recommends adapting existing code instead of writing new code. It logs every decision to memory.

**Modes:**
- ENFORCING (default) — Full pattern search on every code change
- LEARNING — Records patterns as they're created, doesn't block

**Memory contains:** Working patterns (with file locations), failed approaches (with reasons), proven selectors, and architectural decisions.

**You interact with it by:** You don't — it runs automatically via hooks. But you can ask Claude "what does the enforcer know about [topic]" to query its memory.

### Pattern Librarian

**Role:** Cataloger. Knows what's in your codebase and how it's organized.

**How it works:** When invoked (via `/init-project` or `/catalog`), it scans the entire project directory, classifies each file by status (current/legacy/experimental/abandoned), identifies reusable patterns, and saves a structured catalog to its memory.

**Memory contains:** Project directory maps, pattern catalogs with code snippets, technology stacks, cross-project patterns, known gotchas.

**You interact with it by:** Running `/init-project` or `/catalog`. You can also ask Claude "have the librarian analyze [specific directory]".

### Session Resumer

**Role:** Speed loader. Gets you back to work fast.

**How it works:** Uses the lightweight Haiku model for speed and cost efficiency. Reads Tasks, agent memory, and git history. Produces a compact briefing (under 500 tokens) of project status, last session accomplishments, current blockers, and next steps.

**Memory contains:** Minimal — it reads other agents' memory rather than maintaining its own extensive state.

**You interact with it by:** Running `/resume`.

---

## 8. Semantic Code Search (code-memory)

### What It Is

code-memory is an MCP server that runs locally on your machine. It indexes your codebase and lets Claude search by meaning, not just keywords.

**Without semantic search:** "Find the selector that extracts pool data" → Claude has to grep through files looking for the word "pool" and hope it's in a comment or variable name.

**With semantic search:** "Find the selector that extracts pool data" → code-memory understands the intent and returns the relevant code even if the word "pool" isn't in the variable names.

### How It Works

When you run `/init-project`, it calls `index_codebase` which:

1. Reads all code files in the project
2. Splits them into meaningful chunks using AST (Abstract Syntax Tree) parsing
3. Generates vector embeddings for each chunk (runs locally, nothing leaves your machine)
4. Stores everything in a local database

After indexing, Claude can search this database using natural language queries.

### Keeping It Updated

The index is updated when you run `/catalog`. If you want real-time updates, code-memory supports file watching — but for most workflows, running `/catalog` after major changes is sufficient.

### Privacy

Everything runs locally. Your code never leaves your machine. The embeddings are generated by a local model (BAAI/bge-small-en-v1.5) that runs in-process.

---

## 9. Agent Teams — The Parallel QA Watcher

### What It Is

Agent Teams is an experimental Claude Code feature that lets you run multiple Claude agents simultaneously. They can communicate with each other and coordinate work.

### Your Use Case

You mentioned wanting a parallel agent that watches your coding session and keeps Claude on track. With Agent Teams enabled, you can say:

> "Set up a team — one agent implementing the current task, one agent running brownfield QA that checks every change against existing patterns."

This creates:

- **Agent 1 (Implementer):** Does the actual coding work
- **Agent 2 (QA Watcher):** Reviews every change, checks for pattern reuse, flags greenfield drift

The QA agent runs alongside the implementer. When the implementer writes new code, the QA agent checks it against the brownfield enforcer's knowledge and the semantic index. If it finds existing patterns that should have been used, it messages the implementer directly.

### How to Use It

After enabling Agent Teams in `/config`:

```
# Simple — just ask for it
"Create a team: one agent to implement [task], one to do brownfield QA"

# Or more specific
"Set up a team with a brownfield QA agent monitoring all code changes.
The QA agent should check the enforcer memory and semantic index for
existing patterns that match what's being implemented."
```

### Cost Consideration

Each teammate is a full Claude Code session with its own context window. This uses more tokens than a single session. Use Agent Teams for complex work sessions where drift is likely. For simple, quick tasks, the hooks and enforcer alone are sufficient.

---

## 10. Troubleshooting

### "Claude isn't finding patterns it should know about"

Run `/catalog` to refresh the pattern index. If the semantic search isn't returning results, check that code-memory is running:

```
# In Claude Code, ask:
"Is the code-memory MCP server connected? Try searching for [something you know exists]"
```

### "The enforcer is slowing me down on a new project"

Switch to learning mode:

> "Put the enforcer in learning mode for this project"

Or use `/new-project` when starting fresh.

### "Session resume isn't loading my state"

Check that Tasks exist:

```bash
ls ~/.claude/tasks/
```

Check agent memory:

```bash
cat ~/.claude/agent-memory/brownfield-enforcer/MEMORY.md
cat ~/.claude/agent-memory/pattern-librarian/MEMORY.md
```

If memory files are empty, the agents haven't accumulated knowledge yet. Run `/init-project` to prime them.

### "Claude Code can't find the slash commands"

Verify the files are in place:

```bash
ls ~/.claude/commands/
```

You should see: `catalog.md`, `init-project.md`, `new-project.md`, `resume.md`

### "code-memory isn't working"

Check that `uvx` is in your PATH:

```bash
which uvx
```

If not found:

```bash
export PATH="$HOME/.local/bin:$PATH"
# Add this line to your ~/.bashrc to make it permanent
```

Test that code-memory can run:

```bash
uvx code-memory --help
```

### "Agent Teams isn't working"

1. Make sure you enabled it: `/config` → enable `agentTeams`
2. Make sure tmux is installed: `which tmux`
3. Make sure you're in a real terminal (not VS Code's integrated terminal for split pane mode)

### "The hooks aren't firing"

Check settings.json exists and has the right content:

```bash
cat ~/.claude/settings.json
```

It should contain the `hooks` section with `PreToolUse`, `PostToolUse`, and `Stop` entries.

---

## 11. Maintenance

### Weekly

Nothing required. The system is self-maintaining.

### When You Notice Drift

Run `/catalog` to refresh the pattern index and re-prime the agents.

### If Memory Gets Too Large

The agents auto-manage their memory files. If MEMORY.md exceeds 200 lines, the agent consolidates older entries. You can also manually review:

```bash
wc -l ~/.claude/agent-memory/brownfield-enforcer/MEMORY.md
wc -l ~/.claude/agent-memory/pattern-librarian/MEMORY.md
```

If you want to clean up, you can ask Claude:

> "Review and consolidate the brownfield enforcer memory — archive old entries and keep the active patterns"

### Updating the Toolkit

If an updated version of the toolkit is released, re-run the setup script. It backs up your existing files (CLAUDE.md, settings.json) before overwriting. Your agent memory files are NEVER overwritten — only initialized if they don't exist.

### Backing Up Your Knowledge

The most valuable files are the agent memory files. Back them up:

```bash
cp -r ~/.claude/agent-memory/ ~/backups/claude-agent-memory-$(date +%Y%m%d)/
```

---

## 12. File Reference

### What's Installed and Where

```
~/.claude/
│
├── CLAUDE.md                                    ← Global preferences
│   Loaded at the start of EVERY Claude Code     (loaded every session)
│   session. Contains your brownfield-first
│   rules, communication preferences, and
│   automatic behaviors.
│
├── settings.json                                ← Hooks + MCP config
│   Contains the three autonomous hooks           (always active)
│   (PreToolUse, PostToolUse, Stop) and the
│   code-memory MCP server configuration.
│
├── agents/
│   ├── brownfield-enforcer.md                   ← Auto pattern checker
│   │   Fires on every Write/Edit via hooks.      (autonomous)
│   │   Searches for existing patterns before
│   │   allowing new code. Has persistent memory.
│   │
│   ├── pattern-librarian.md                     ← Codebase cataloger
│   │   Invoked by /init-project and /catalog.    (on-demand)
│   │   Scans and classifies all project files.
│   │   Has persistent memory.
│   │
│   └── session-resumer.md                       ← Fast session reload
│       Invoked by /resume. Uses Haiku model      (on-demand)
│       for speed. Loads state from Tasks and
│       agent memory.
│
├── commands/
│   ├── init-project.md                          ← /init-project
│   │   First time in an existing project.
│   │
│   ├── new-project.md                           ← /new-project
│   │   Starting a brand new project.
│   │
│   ├── resume.md                                ← /resume
│   │   Returning to any project.
│   │
│   └── catalog.md                               ← /catalog
│       Refresh pattern index after changes.
│
└── agent-memory/
    ├── brownfield-enforcer/
    │   └── MEMORY.md                            ← Grows over time
    │       Patterns, decisions, selectors,
    │       failed approaches. Cross-project.
    │
    └── pattern-librarian/
        └── MEMORY.md                            ← Grows over time
            Project catalogs, file maps,
            technology stacks. Cross-project.
```

### Per-Project Files (Created by /init-project)

```
your-project/
└── .claude/
    └── CLAUDE.md                                ← Project-specific settings
        Tech stack, key directories,
        enforcer mode (LEARNING/ENFORCING),
        project-specific rules.
```

---

## Quick Reference Card

| I want to... | Do this |
|---|---|
| Start work on an existing project for the first time | `cd project-dir && claude` → `/init-project` |
| Start a brand new project from scratch | `cd new-dir && claude` → `/new-project` |
| Resume work on any project | `cd project-dir && claude` → `/resume` |
| Refresh the pattern index | `/catalog` |
| Switch from greenfield to brownfield | "Switch this project to brownfield mode" |
| Switch from brownfield to greenfield temporarily | "Put the enforcer in learning mode" |
| Spin up a parallel QA watcher | "Create a team with a brownfield QA agent" |
| Check what patterns the enforcer knows | "What does the enforcer know about [topic]" |
| See the project catalog | "Show me the librarian's catalog for this project" |
| Force a pattern search | "Search existing patterns for [what you need]" |

---

## When and Why — Practical Guidance for Every Action

### `/init-project` — Start work on an existing project for the first time

**When to use it:** The first time you open Claude Code in a project directory that already has code in it. This could be a project you built last month, something you inherited, or a project you've been working on but haven't set up the toolkit for yet.

**Why:** Without this, Claude has no idea what's in the project. It'll spend tokens exploring files every session. Running init-project once gives it a complete map — what's there, what patterns exist, what's current vs. legacy. Every session after this starts informed instead of blind.

**How long it takes:** A couple minutes for a medium project, maybe five for a large one with hundreds of files. You only do it once per project.

**What it looks like:**
```
cd ~/projects/my-project
claude
/init-project
```

Claude will scan everything, catalog it, index it for semantic search, and report back what it found. After that, you just work normally.

---

### `/new-project` — Start a brand new project from scratch

**When to use it:** You're creating something that doesn't exist yet. Empty directory, blank slate. Maybe you had an idea for a new app, a new automation tool, a new workflow.

**Why:** If you used `/init-project` on an empty project, the enforcer would fire on every single code change and find nothing — wasting time searching an empty codebase. `/new-project` puts the enforcer in learning mode so it watches and records instead of blocking. You build freely, and the system quietly learns your patterns from day one.

**When NOT to use it:** If there's already code in the directory — even if it's just starter files you copied from another project. In that case, use `/init-project` because there are patterns worth knowing about.

**What it looks like:**
```
mkdir ~/projects/my-new-idea
cd ~/projects/my-new-idea
claude
/new-project
```

---

### `/resume` — Resume work on any project

**When to use it:** Every single time you come back to a project. Next morning, after lunch, after switching to a different project and coming back. This is your most-used command.

**Why:** Without this, Claude starts every session with zero memory of what you were doing. You'd have to re-explain: "we were working on the pool extraction, we got the selectors working but spa is in a different iframe section, and we were about to try..." — all of that burns context tokens and your patience. `/resume` loads it all from persistent memory in seconds.

**When NOT to use it:** The very first time in a project (use `/init-project` or `/new-project` instead). Also not needed if you're continuing the same uninterrupted session — it's for when you've closed and reopened Claude Code.

**What it looks like:**
```
cd ~/projects/my-project
claude
/resume
```

Claude gives you a brief status, confirms the next step, and you're working. No re-explaining.

---

### `/catalog` — Refresh the pattern index

**When to use it:** After you've made significant changes — added a bunch of new files, finished a major feature, refactored something, or deleted old code. Also use it when Claude starts suggesting patterns that are outdated or missing patterns you know are there.

**Why:** The pattern catalog and semantic index are snapshots. They don't auto-update every time you save a file. If you've done a lot of work since the last catalog, the enforcer might be working with stale information — recommending old approaches or not knowing about new ones.

**How often:** There's no set schedule. Use it when it feels right. If you've been heads-down coding for a few days and the project looks different than it did, run it. Once a week is a reasonable baseline if you're working on a project daily.

**When NOT to use it:** After small changes — editing a few lines, fixing a bug, tweaking a selector. The enforcer's memory handles incremental knowledge. The full catalog refresh is for when the project's shape has changed.

**What it looks like:**
```
/catalog
```

Takes a minute or two. Claude re-scans everything and updates both the librarian's catalog and the enforcer's pattern knowledge.

---

### "Switch this project to brownfield mode"

**When to use it:** You started with `/new-project` (learning mode), and you've now built enough that there are patterns worth protecting. The core structure is in place. Things work. You don't want Claude rewriting your working approach.

**The gut test:** If Claude proposed throwing away a function you just spent two days getting right, would you be annoyed? If yes, switch to brownfield mode.

**Typical timing:** Usually 3-5 days into a new project, sometimes sooner if you're building on a known architecture, sometimes later for experimental projects where you're still figuring out the approach.

**You don't have to get it perfect.** The enforcer in learning mode has already been recording everything you built. The moment you switch to enforcing, it already knows your patterns. There's no lag or re-learning.

**What it looks like:**
```
"Switch this project to brownfield mode"
```

Claude updates the project CLAUDE.md. From that point on, every code change gets checked against existing patterns first.

---

### "Put the enforcer in learning mode"

**When to use it:** You're in a brownfield project but you need to build something genuinely new — a whole new module, a completely different approach to a problem, or an experimental spike where you don't want the enforcer second-guessing every line.

**The key thing:** This is temporary. You're not abandoning brownfield protection, you're pausing it for a specific piece of work. Once that new module has a foundation, you switch back.

**Real example:** Your main project is brownfield, but you decide to add a completely new reporting module that has nothing to do with existing patterns. You put the enforcer in learning mode, build the reporter, then switch back. The enforcer now knows the reporting patterns too.

**When NOT to use it:** Don't use it as an escape hatch because the enforcer is annoying. If the enforcer keeps flagging existing patterns you could reuse, that's it doing its job. Learning mode is for genuinely new territory, not for skipping the pattern check because it's faster.

**What it looks like:**
```
"Put the enforcer in learning mode for this new module"
```

When you're done:
```
"Switch the enforcer back to enforcing mode"
```

---

### "Create a team with a brownfield QA agent"

**When to use it:** Long, complex sessions where you'll be deep in one area for hours. The kind where you know from experience that Claude drifts after a couple of autocompacts — starts proposing fresh approaches to things you already solved, or uses inconsistent patterns across multiple files.

**Good examples:**

- Extracting a new data field across hundreds of records, where the same selector pattern needs to be applied consistently for hours
- Building a feature that touches five or more files and they all need to stay in sync
- Refactoring a major module where you need to make sure every change follows the established approach
- Any session where you think "this is going to take all afternoon"

**When NOT to use it:**

- Quick tasks — fixing a bug, tweaking a value, adding a small function. The hooks alone handle this.
- Early greenfield work where there's nothing to enforce consistency against yet.
- Simple, well-defined tasks where the scope fits in your head.

**The cost tradeoff:** Every teammate is a full Claude Code session with its own context window. You're roughly doubling your token usage for that session. It pays for itself when the alternative is Claude going off the rails two hours in and you spending thirty minutes getting it back on track — or worse, not catching it and ending up with inconsistent code.

**Rule of thumb:** If the session will last more than an hour and touches more than a few files, spin up the QA agent. Otherwise the hooks are enough.

**What it looks like:**
```
"Create a team with a brownfield QA agent monitoring all changes"
```

Claude spins up two agents: one doing your work, one watching. The QA agent checks every code change against the enforcer's memory and the semantic index. If it spots drift, it flags it immediately. You don't have to monitor anything.

---

### "What does the enforcer know about [topic]"

**When to use it:** When you can't remember what approach you used for something, or you want to double-check before starting a task. Also useful when you're not sure if you've already solved a similar problem in a different project.

**Good examples:**

- "What does the enforcer know about iframe selectors?"
- "What does the enforcer know about pool data extraction?"
- "What does the enforcer know about the legacy scraper approach?"
- "What failed approaches does the enforcer have logged for the data pipeline?"

**Why it's useful:** The enforcer's memory spans all your projects and all your sessions. It might remember something from three weeks ago that you've forgotten. It's like having a colleague who kept notes on everything you ever tried.

**When NOT to use it:** When you're in the middle of work and the enforcer is already doing its job via the hooks. It's already checking patterns automatically. This command is for when YOU want to query the knowledge base directly.

**What it looks like:**
```
"What does the enforcer know about [whatever you're curious about]"
```

Claude reads the enforcer's memory and gives you a summary of what's been logged on that topic — working patterns, failed approaches, key decisions.

---

### "Show me the librarian's catalog for this project"

**When to use it:** When you need a bird's-eye view of the project. What's in here? What's current vs. legacy? What are the main modules? This is especially useful when you haven't worked on a project for a while and `/resume` gives you the current task but you want broader context.

**Good examples:**

- You've been away from a project for two weeks and want to see the full picture
- You're deciding where to add a new feature and want to understand the existing structure
- You're onboarding a collaborator and want to show them how the project is organized
- You suspect some code is legacy but aren't sure

**How it's different from `/resume`:** Resume gives you what you were doing last time and what's next. The catalog gives you the full map of the project — all files, all patterns, all classifications.

**When NOT to use it:** When you just need to pick up where you left off (use `/resume`). The catalog is comprehensive; if you only need your current task, it's more than you need.

**What it looks like:**
```
"Show me the librarian's catalog for this project"
```

Claude pulls up the librarian's memory for the current project — directory structure, pattern list, current vs. legacy classifications, technology stack, known gotchas.

---

### "Search existing patterns for [what you need]"

**When to use it:** When you're about to build something and you want to check if a pattern for it already exists — either in this project or something similar you've done before. This is the manual version of what the enforcer does automatically, for when you want to search proactively.

**Good examples:**

- "Search existing patterns for handling pagination in scraped results"
- "Search existing patterns for error retry logic"
- "Search existing patterns for database field mapping"
- "Search existing patterns for iframe content extraction"

**How it's different from the enforcer:** The enforcer fires automatically when Claude tries to write code. This command is for when you're still in the thinking/planning phase and want to search before you even start asking Claude to build something.

**Why it matters:** Sometimes the best outcome is discovering you already solved 80% of the problem last month. This search finds that, and then you can say "adapt that pattern for the new requirement" instead of building from scratch.

**When NOT to use it:** When you're already coding and the enforcer is running — it's doing this search for you automatically. This is for deliberate, proactive searching when you're planning your approach.

**What it looks like:**
```
"Search existing patterns for [what you're trying to build]"
```

Claude queries both the semantic index (code-memory) and the enforcer's memory, and reports what it finds — file locations, pattern descriptions, and whether they can be adapted for your current need.

---

*This manual is also installed at `~/.claude/USERS-MANUAL.md` for reference.
You can ask Claude "show me the users manual" at any time.*
