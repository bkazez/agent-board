#!/usr/bin/env bash
# Link `board` into ~/.local/bin (override with BOARD_BIN_DIR) and optionally link the agent skill.
#
#   ./install.sh            # symlink bin/board into $BOARD_BIN_DIR/board (default ~/.local/bin)
#   ./install.sh --skill    # also link skills/agent-board/SKILL.md into ~/.claude/skills/agent-board/
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
BIN_DIR="${BOARD_BIN_DIR:-$HOME/.local/bin}"
mkdir -p "$BIN_DIR"
ln -sfn "$HERE/bin/board" "$BIN_DIR/board"
echo "Linked $BIN_DIR/board -> $HERE/bin/board"

if [ "${1:-}" = "--skill" ]; then
  mkdir -p "$HOME/.claude/skills/agent-board"
  ln -sfn "$HERE/skills/agent-board/SKILL.md" "$HOME/.claude/skills/agent-board/SKILL.md"
  echo "Linked ~/.claude/skills/agent-board/SKILL.md -> $HERE/skills/agent-board/SKILL.md"
fi
