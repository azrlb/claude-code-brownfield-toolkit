# Initialize New Project for Claude Toolkit

Set up this project directory for the full Claude Code brownfield toolkit.
Run this the FIRST TIME you work on any project.

## Steps to perform:

1. **Create project .claude/ directory** if it doesn't exist:
   ```bash
   mkdir -p .claude
   ```

2. **Index the codebase** using code-memory MCP if available:
   - Run `index_codebase` on the current directory
   - If code-memory is not available, note this and continue

3. **Invoke the pattern-librarian agent** to analyze the project:
   - "Use the pattern-librarian agent to analyze this project directory"
   - The librarian will scan, classify, and catalog all code patterns
   - It will save findings to its persistent memory

4. **Create a project-specific CLAUDE.md** with:
   - Tech stack detected by the librarian
   - Key directories and their purposes
   - Which code is CURRENT vs LEGACY
   - Reference to pattern catalog in librarian memory
   - Any project-specific development rules

5. **Initialize Tasks** for this project:
   - Create an initial task for "Project indexed and cataloged"
   - Note any immediate work items discovered during analysis

6. **Prime the brownfield enforcer** — invoke it once with:
   - "Use the brownfield-enforcer agent to review this project's key patterns
     and save them to memory for future reference"

7. **Report summary** of what was found:
   - Number of files analyzed
   - Number of patterns cataloged
   - Current vs legacy breakdown
   - Suggested first steps

This may take a few minutes for large projects. The investment pays off
immediately in all future sessions.
