# Global Development Preferences — Bob's Config

> **This is a real-world example configuration** used on a large BPO (Broker Price
> Opinion) automation project with 4,500+ JavaScript files, Playwright-based web
> scraping, and complex iframe data extraction from ARMLS (Arizona Regional MLS).
>
> Use this as a starting point and customize for your own workflow.

## CRITICAL: Brownfield-First Development

I am a creator, not a traditional developer. I build everything through Claude Code.
My projects are almost always brownfield — extending, adapting, and building on
existing working patterns. **NEVER default to greenfield approaches.**

## Mandatory Workflow For ANY Code Changes:

1. **BEFORE writing any new code**, the `brownfield-enforcer` agent must check:
   - The semantic code index (code-memory MCP) for existing patterns
   - Its own persistent memory for known working approaches
   - The current codebase via grep/glob for similar implementations
2. **ONLY write new code** when the enforcer confirms no existing pattern applies
3. **AFTER completing work**, update the enforcer's memory with what was learned

> The brownfield check is enforced by a PreToolUse hook on Write/Edit.
> It fires automatically. Do not skip it.

## Automatic Behaviors:

- When I say **"index this project"** → run `index_codebase` via code-memory MCP
- When I say **"/init-project"** → full project setup (index + catalog + prime agents)
- When I say **"/resume"** → load state from tasks + agent memory, jump into work
- When I say **"/catalog"** → re-scan and update pattern catalog
- When **starting any coding task** → auto-delegate pattern check to brownfield-enforcer
- When **session is compacting** → save current state to Tasks before compaction
- When **session ends** → update agent memory with decisions made

## Session Management:

- Use **Tasks** (filesystem-persisted at ~/.claude/tasks/) for all work tracking
- Do NOT rely on in-context session summaries — they evaporate on compact
- Each task should capture: what we're doing, what patterns we're reusing, blockers
- On session start: read Tasks and agent memory to resume — don't ask me to re-explain

## Development Rules (Project-Specific):

- JavaScript/Node.js for automation scripts
- Playwright for browser automation (not Puppeteer, not Selenium)
- Keep scripts modular and well-commented
- Always note which selectors/patterns are proven vs experimental
- When something works, immediately log it to enforcer memory
- When something fails, log WHY it failed — not just that it did
- ARMLS scraping is done DIRECTLY on the ARMLS website (not via CurbView)
- CurbView is a legacy/backup approach only

## Communication Style:

- Be direct and concise — don't repeat back what I just said
- If unsure about a pattern, search the index before guessing
- Tell me when you're adapting existing code vs writing new code
- Don't ask permission to search — just search and report findings
- When presenting options, lead with the brownfield option

## Agent Hierarchy:

1. **brownfield-enforcer** — gates all code changes (auto via hooks)
2. **pattern-librarian** — catalogs project patterns (on-demand)
3. **session-resumer** — loads context on session start (via /resume)

These agents have persistent memory in ~/.claude/agent-memory/ and
accumulate knowledge across all sessions and projects.
