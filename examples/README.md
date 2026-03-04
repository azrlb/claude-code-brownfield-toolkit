# Example Configurations

## Bob's Config — BPO Automation Project

A real-world configuration used on a large brownfield project:

- **4,500+ JavaScript files** spanning months of development
- **Playwright-based web scraping** from ARMLS (Arizona Regional MLS)
- **Complex iframe data extraction** requiring proven selector patterns
- **Multiple abandoned approaches** that need to be tracked so they aren't repeated
- **Daily sessions** with frequent autocompacts losing critical context

### What's Different From the Defaults:

The `CLAUDE.md` includes:
- JavaScript/Node.js and Playwright as primary stack
- Explicit note that ARMLS direct scraping is current (not CurbView backup)
- Project-specific rules about selector documentation

### Using This Example:

To use Bob's config as your starting point:

```bash
# After running setup-claude-toolkit.sh, copy the example CLAUDE.md
cp examples/bobs-config/CLAUDE.md ~/.claude/CLAUDE.md

# Then edit it with your own project details
nano ~/.claude/CLAUDE.md
```

---

**Have a config you'd like to share?** Open a PR with your setup in
`examples/your-name-config/` — help others learn from real-world usage.
