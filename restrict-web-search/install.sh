#!/bin/bash
# install.sh - Restrict Web Search 一键安装脚本 (Linux / macOS)

SKILL_NAME="restrict-web-search"
CLAUD_SKILLS_DIR="$HOME/.claude/skills"
SOURCE_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "正在安装 $SKILL_NAME ..."

# 创建目标目录
mkdir -p "$CLAUD_SKILLS_DIR"

# 复制文件
cp "$SOURCE_DIR/SKILL.md" "$CLAUD_SKILLS_DIR/$SKILL_NAME/SKILL.md"

echo "安装完成！请重启 Claude Code 使 Skill 生效。"
echo "目标位置: $CLAUD_SKILLS_DIR/$SKILL_NAME"
