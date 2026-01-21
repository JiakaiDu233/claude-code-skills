#!/bin/bash
# Claude Code Skills 安装脚本

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$HOME/.claude/skills"

echo "Installing Claude Code Skills..."

# 创建目录
mkdir -p "$SKILLS_DIR"

# 复制 skills
cp -r "$SCRIPT_DIR/skills/prd" "$SKILLS_DIR/"
cp -r "$SCRIPT_DIR/skills/ralph" "$SKILLS_DIR/"

echo "Done! Skills installed to $SKILLS_DIR"
echo ""
echo "Installed skills:"
ls -1 "$SKILLS_DIR"
echo ""
echo "You can now use /prd and /ralph in Claude Code."
