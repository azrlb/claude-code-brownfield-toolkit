#!/bin/bash
##############################################################################
# Claude Code Global Toolkit Bootstrap
# Run once on Linux. Sets up autonomous brownfield enforcement,
# semantic code search, persistent agent memory, and project init.
#
# Usage: chmod +x setup-claude-toolkit.sh && ./setup-claude-toolkit.sh
##############################################################################

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=========================================="
echo "  Claude Code Global Toolkit Setup"
echo "=========================================="

# ── 1. Prerequisites Check ──────────────────────────────────────────────────
echo ""
echo "[1/7] Checking prerequisites..."

# Check Node.js
if ! command -v node &> /dev/null; then
    echo "  ✗ Node.js not found. Installing via nvm..."
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
    nvm install --lts
else
    echo "  ✓ Node.js $(node --version)"
fi

# Check Python
if ! command -v python3 &> /dev/null; then
    echo "  ✗ Python3 not found. Please install: sudo apt install python3 python3-pip"
    exit 1
else
    echo "  ✓ Python $(python3 --version)"
fi

# Check uv/uvx for code-memory
if ! command -v uvx &> /dev/null; then
    echo "  Installing uv (Python package runner)..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.local/bin:$PATH"
    if command -v uvx &> /dev/null; then
        echo "  ✓ uv installed"
    else
        echo "  ⚠ uv installed but uvx not in PATH yet."
        echo "    Run: source ~/.bashrc   then re-run this script"
        echo "    Or add to PATH: export PATH=\"\$HOME/.local/bin:\$PATH\""
    fi
else
    echo "  ✓ uvx available"
fi

# Check tmux (needed for Agent Teams)
if ! command -v tmux &> /dev/null; then
    echo "  Installing tmux (required for Agent Teams)..."
    sudo apt install -y tmux
else
    echo "  ✓ tmux installed"
fi

# Check Claude Code
if ! command -v claude &> /dev/null; then
    echo "  ⚠ Claude Code CLI not found in PATH."
    echo "    If it's installed, make sure it's in your PATH."
    echo "    To install: npm install -g @anthropic-ai/claude-code"
    echo ""
    read -p "  Continue anyway? (y/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
else
    echo "  ✓ Claude Code CLI found"
fi

# ── 2. Create Directory Structure ───────────────────────────────────────────
echo ""
echo "[2/7] Creating directory structure..."

mkdir -p ~/.claude/agents
mkdir -p ~/.claude/commands
mkdir -p ~/.claude/agent-memory/brownfield-enforcer
mkdir -p ~/.claude/agent-memory/pattern-librarian

echo "  ✓ ~/.claude/agents/"
echo "  ✓ ~/.claude/commands/"
echo "  ✓ ~/.claude/agent-memory/"

# ── 3. Install Agents ──────────────────────────────────────────────────────
echo ""
echo "[3/7] Installing agents..."

cp "$SCRIPT_DIR/agents/brownfield-enforcer.md" ~/.claude/agents/
cp "$SCRIPT_DIR/agents/pattern-librarian.md" ~/.claude/agents/
cp "$SCRIPT_DIR/agents/session-resumer.md" ~/.claude/agents/

echo "  ✓ brownfield-enforcer"
echo "  ✓ pattern-librarian"
echo "  ✓ session-resumer"

# ── 4. Install Slash Commands ──────────────────────────────────────────────
echo ""
echo "[4/7] Installing slash commands..."

cp "$SCRIPT_DIR/commands/init-project.md" ~/.claude/commands/
cp "$SCRIPT_DIR/commands/new-project.md" ~/.claude/commands/
cp "$SCRIPT_DIR/commands/resume.md" ~/.claude/commands/
cp "$SCRIPT_DIR/commands/catalog.md" ~/.claude/commands/

echo "  ✓ /init-project"
echo "  ✓ /new-project"
echo "  ✓ /resume"
echo "  ✓ /catalog"

# ── 5. Install Global CLAUDE.md ───────────────────────────────────────────
echo ""
echo "[5/7] Installing global CLAUDE.md..."

# Backup existing if present
if [ -f ~/.claude/CLAUDE.md ]; then
    cp ~/.claude/CLAUDE.md ~/.claude/CLAUDE.md.backup.$(date +%Y%m%d_%H%M%S)
    echo "  ✓ Existing CLAUDE.md backed up"
fi

cp "$SCRIPT_DIR/CLAUDE.md" ~/.claude/CLAUDE.md
echo "  ✓ ~/.claude/CLAUDE.md installed"

# Install User Manual
cp "$SCRIPT_DIR/USERS-MANUAL.md" ~/.claude/USERS-MANUAL.md
echo "  ✓ ~/.claude/USERS-MANUAL.md installed"

# ── 6. Install Settings (hooks + MCP) ─────────────────────────────────────
echo ""
echo "[6/7] Installing settings (hooks + MCP config)..."

# Merge with existing settings if present
if [ -f ~/.claude/settings.json ]; then
    cp ~/.claude/settings.json ~/.claude/settings.json.backup.$(date +%Y%m%d_%H%M%S)
    echo "  ✓ Existing settings.json backed up"
    echo "  ⚠ IMPORTANT: Review ~/.claude/settings.json"
    echo "    Your old settings were backed up. The new file has been installed."
    echo "    You may want to merge any custom settings from the backup."
fi

cp "$SCRIPT_DIR/settings.json" ~/.claude/settings.json
echo "  ✓ ~/.claude/settings.json installed"

# ── 7. Initialize Agent Memory ─────────────────────────────────────────────
echo ""
echo "[7/7] Initializing agent memory..."

# Only create if not already present (don't overwrite accumulated knowledge)
if [ ! -f ~/.claude/agent-memory/brownfield-enforcer/MEMORY.md ]; then
    cp "$SCRIPT_DIR/agent-memory/brownfield-enforcer-MEMORY.md" \
       ~/.claude/agent-memory/brownfield-enforcer/MEMORY.md
    echo "  ✓ Brownfield enforcer memory initialized"
else
    echo "  ✓ Brownfield enforcer memory already exists (preserved)"
fi

if [ ! -f ~/.claude/agent-memory/pattern-librarian/MEMORY.md ]; then
    cp "$SCRIPT_DIR/agent-memory/pattern-librarian-MEMORY.md" \
       ~/.claude/agent-memory/pattern-librarian/MEMORY.md
    echo "  ✓ Pattern librarian memory initialized"
else
    echo "  ✓ Pattern librarian memory already exists (preserved)"
fi

# ── Done ────────────────────────────────────────────────────────────────────
echo ""
echo "=========================================="
echo "  ✅ Setup Complete!"
echo "=========================================="
echo ""
echo "  What was installed:"
echo "  ├── ~/.claude/CLAUDE.md              (global dev preferences)"
echo "  ├── ~/.claude/USERS-MANUAL.md        (this toolkit's manual)"
echo "  ├── ~/.claude/settings.json          (hooks + MCP config)"
echo "  ├── ~/.claude/agents/"
echo "  │   ├── brownfield-enforcer.md       (auto pattern checker)"
echo "  │   ├── pattern-librarian.md         (codebase cataloger)"
echo "  │   └── session-resumer.md           (fast session reload)"
echo "  ├── ~/.claude/commands/"
echo "  │   ├── init-project.md              (type: /init-project)"
echo "  │   ├── new-project.md               (type: /new-project)"
echo "  │   ├── resume.md                    (type: /resume)"
echo "  │   └── catalog.md                   (type: /catalog)"
echo "  └── ~/.claude/agent-memory/"
echo "      ├── brownfield-enforcer/MEMORY.md"
echo "      └── pattern-librarian/MEMORY.md"
echo ""
echo "  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  QUICK START:"
echo "  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "  cd ~/your-project-directory"
echo "  claude"
echo "  /init-project          ← existing project, first time"
echo "  /new-project           ← brand new project from scratch"
echo "  /resume                ← returning to a project"
echo ""
echo "  Full manual: cat ~/.claude/USERS-MANUAL.md"
echo "  Or in Claude Code: \"show me the users manual\""
echo ""
echo "  The brownfield enforcer fires AUTOMATICALLY on every"
echo "  file write/edit. You don't need to remember anything."
echo ""
echo "  To enable Agent Teams (experimental):"
echo "  In Claude Code, run: /config"
echo "  Then enable 'agentTeams'"
echo ""
echo "  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  NEXT STEPS:"
echo "  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "  1. Enable Agent Teams in Claude Code settings"
echo "  2. cd into your BPO project"
echo "  3. Run: claude"
echo "  4. Type: /init-project"
echo "  5. This will index your codebase and catalog patterns"
echo ""
