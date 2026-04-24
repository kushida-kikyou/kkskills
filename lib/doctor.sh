#!/bin/bash

CONFIG_FILE="$HOME/.kkskills/config"
PROJECT_DIR=${1:-$(pwd)}

echo "🩺 kkskills doctor"
echo ""

# ===== 1. 检查 config =====
if [ ! -f "$CONFIG_FILE" ]; then
  echo "❌ Config not found"
  echo "👉 Run: kkskills init --path <skills-dir>"
  exit 1
fi

source "$CONFIG_FILE"

if [ -z "$SKILLS_PATH" ]; then
  echo "❌ SKILLS_PATH not set in config"
  exit 1
fi

echo "📁 Skills path: $SKILLS_PATH"

# ===== 2. 检查路径存在 =====
if [ ! -d "$SKILLS_PATH" ]; then
  echo "❌ Skills path does not exist"
  echo "👉 Fix: kkskills init --path <valid-path>"
  exit 1
fi

echo "✅ Skills path exists"
echo ""

# ===== 3. 检查项目 symlink =====
TARGETS=(".codex/skills" ".claude/skills")

HAS_ISSUE=0

for TARGET in "${TARGETS[@]}"; do
  TARGET_DIR="$PROJECT_DIR/$TARGET"

  if [ ! -d "$TARGET_DIR" ]; then
    continue
  fi

  echo "📂 Checking $TARGET_DIR"

  for LINK in "$TARGET_DIR"/*; do
    if [ ! -L "$LINK" ]; then
      continue
    fi

    SKILL_NAME=$(basename "$LINK")
    REAL_PATH=$(readlink "$LINK")

    # 判断是否存在
    if [ ! -e "$REAL_PATH" ]; then
      echo "  ❌ Broken link: $SKILL_NAME"
      HAS_ISSUE=1
      continue
    fi

    # 判断是否指向当前 skills 目录
    EXPECTED_PATH="$SKILLS_PATH/$SKILL_NAME"

    if [ "$REAL_PATH" != "$EXPECTED_PATH" ]; then
      echo "  ⚠️  Mismatch: $SKILL_NAME"
      echo "     current: $REAL_PATH"
      echo "     expect : $EXPECTED_PATH"
      HAS_ISSUE=1
    else
      echo "  ✅ OK: $SKILL_NAME"
    fi
  done

  echo ""
done

# ===== 4. 总结 =====
if [ "$HAS_ISSUE" -eq 1 ]; then
  echo "⚠️ Issues detected"
  echo "👉 Try: kkskills link"
else
  echo "🎉 All good!"
fi