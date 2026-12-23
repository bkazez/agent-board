#!/usr/bin/env bash
# Link `board` into ~/bin and optionally install the Claude Code / Antigravity skill.
#
#   ./install.sh            # symlink bin/board into ~/bin/board
#   ./install.sh --skill    # also link skill/SKILL.md into ~/.claude/skills/board/
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/bin"
ln -sfn "$HERE/bin/board" "$HOME/bin/board"
echo "Linked ~/bin/board -> $HERE/bin/board"

if [ "${1:-}" = "--skill" ]; then
  mkdir -p "$HOME/.claude/skills/board"
  ln -sfn "$HERE/skill/SKILL.md" "$HOME/.claude/skills/board/SKILL.md"
  echo "Linked ~/.claude/skills/board/SKILL.md -> $HERE/skill/SKILL.md"
fi
