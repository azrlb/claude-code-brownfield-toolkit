# Catalog Project Patterns

Run the pattern-librarian agent on the current project directory to
update the pattern catalog.

## When to use:
- After major changes or refactors
- When you've been away from a project for a while
- When you feel the agent is losing track of what's current
- Periodically as a maintenance task

## Steps:

1. **Invoke the pattern-librarian agent**:
   - "Use the pattern-librarian agent to re-catalog this project"

2. The librarian will:
   - Scan all files and categorize them (CURRENT/LEGACY/EXPERIMENTAL)
   - Identify new patterns since last catalog
   - Update its persistent memory with findings
   - Report a summary of changes since last catalog

3. **Also update the brownfield enforcer**:
   - "Use the brownfield-enforcer agent to review the updated catalog
     and refresh its pattern knowledge"

4. **Re-index the semantic search** if code-memory is available:
   - Run `index_codebase` to pick up new/changed files
