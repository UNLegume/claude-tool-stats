#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.claude/bin"
SCRIPT_NAME="claude-tool-stats"

echo "Installing ${SCRIPT_NAME}..."

# Create bin directory if it doesn't exist
mkdir -p "$BIN_DIR"

# Copy script
cp "$SCRIPT_DIR/$SCRIPT_NAME" "$BIN_DIR/$SCRIPT_NAME"
chmod +x "$BIN_DIR/$SCRIPT_NAME"

echo "Installed to: $BIN_DIR/$SCRIPT_NAME"

# Check PATH
if echo "$PATH" | tr ':' '\n' | grep -qx "$BIN_DIR"; then
    echo "PATH is configured correctly."
else
    echo ""
    echo "WARNING: $BIN_DIR is not in your PATH."
    echo "Add the following line to your shell config (~/.zshrc or ~/.bashrc):"
    echo ""
    echo "  export PATH=\"\$HOME/.claude/bin:\$PATH\""
    echo ""
fi

echo "Done. Use /tool-stats in Claude Code to run the command."
