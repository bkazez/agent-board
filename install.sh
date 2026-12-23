#!/usr/bin/env bash
# Link `board` into ~/bin and optionally install the agent skill.
#
#   ./install.sh            # symlink bin/board into ~/bin/board
#   ./install.sh --skill    # also link skills/agent-board/SKILL.md into ~/.claude/skills/agent-board/
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/bin"
ln -sfn "$HERE/bin/board" "$HOME/bin/board"
echo "Linked ~/bin/board -> $HERE/bin/board"

if [ "${1:-}" = "--skill" ]; then
  mkdir -p "$HOME/.claude/skills/agent-board"
  ln -sfn "$HERE/skills/agent-board/SKILL.md" "$HOME/.claude/skills/agent-board/SKILL.md"
  echo "Linked ~/.claude/skills/agent-board/SKILL.md -> $HERE/skills/agent-board/SKILL.md"
fi
