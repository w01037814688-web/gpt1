#!/bin/bash
set -euo pipefail

# Only run in Claude Code on the web
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Install dependencies when available
# Uncomment and adapt the relevant section for your project:

# --- Node.js ---
# if [ -f "$CLAUDE_PROJECT_DIR/package.json" ]; then
#   cd "$CLAUDE_PROJECT_DIR"
#   npm install
# fi

# --- Python ---
# if [ -f "$CLAUDE_PROJECT_DIR/requirements.txt" ]; then
#   pip install -r "$CLAUDE_PROJECT_DIR/requirements.txt"
# elif [ -f "$CLAUDE_PROJECT_DIR/pyproject.toml" ]; then
#   pip install -e "$CLAUDE_PROJECT_DIR"
# fi

# --- Go ---
# if [ -f "$CLAUDE_PROJECT_DIR/go.mod" ]; then
#   cd "$CLAUDE_PROJECT_DIR"
#   go mod download
# fi

# --- Rust ---
# if [ -f "$CLAUDE_PROJECT_DIR/Cargo.toml" ]; then
#   cd "$CLAUDE_PROJECT_DIR"
#   cargo fetch
# fi

echo "Session start hook completed."
