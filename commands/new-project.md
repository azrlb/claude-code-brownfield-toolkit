# Start Greenfield Project

This is a NEW project being built from scratch. Adjust toolkit behavior:

## Modified Behavior:

1. **Brownfield enforcer**: Still runs but operates in **learning mode**:
   - Does NOT block or slow down code writing
   - Instead of searching for existing patterns first, it **records** new
     patterns as they're created
   - Still logs everything to memory — building the knowledge base from
     the start so it's ready when this project becomes brownfield

2. **Pattern librarian**: Runs as normal via /init-project, but focuses on:
   - Cataloging the structure as it's built
   - Noting architectural decisions in real-time
   - Tracking which approaches are chosen over alternatives

3. **Session management**: Works identically — Tasks, memory, /resume all
   function the same way

## To activate:

Create a `.claude/CLAUDE.md` in this project with:

```markdown
# Project: [name]
## Status: GREENFIELD (new project)
## Brownfield Enforcer Mode: LEARNING

This is a new project. The brownfield enforcer should:
- Record patterns as they're created (don't search for existing ones)
- After the first major milestone, switch to ENFORCING mode
- Log all architectural decisions to memory from day one

When this project has a working foundation, update this status to:
## Status: BROWNFIELD
## Brownfield Enforcer Mode: ENFORCING
```

The enforcer reads the project CLAUDE.md and adjusts its behavior based
on the mode. When you're ready to switch to brownfield protection, just
change LEARNING to ENFORCING (or ask Claude to do it).

## What this means practically:

- Day 1-3: Write freely, enforcer just learns and logs
- Day 4+: You (or Claude) flip the switch, enforcer starts protecting
- The transition is seamless because it's been learning the whole time
