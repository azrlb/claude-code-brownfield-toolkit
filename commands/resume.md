# Resume Work Session

Pick up where we left off. Run the session-resumer agent to load context,
then check brownfield-enforcer memory for the current project state.

## Steps:

1. **Invoke the session-resumer agent** to load project state:
   - "Use the session-resumer agent to brief me on this project"

2. **Review the briefing** and confirm the next step with the user

3. **Do NOT**:
   - Ask the user to re-explain anything that's in memory or tasks
   - Re-read files that were just summarized by the resumer
   - Suggest starting over or re-analyzing unless explicitly asked
   - Burn tokens loading context that the resumer already provided

4. **DO**:
   - Jump straight into the next task after the briefing
   - Reference patterns from enforcer memory without re-discovering them
   - Ask only for NEW information the user wants to add
