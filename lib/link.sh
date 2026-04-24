#!/bin/bash

GLOBAL_SKILLS_DIR="$KKSKILLS_FINAL_PATH"
PROJECT_DIR=${1:-$(pwd)}

# 支持多个目标目录
TARGETS=(".codex/skills" ".claude/skills")

echo "🔄 Relinking skills using: $GLOBAL_SKILLS_DIR"
echo ""

for TARGET in "${TARGETS[@]}"; do
  TARGET_DIR="$PROJECT_DIR/$TARGET"

  if [ ! -d "$TARGET_DIR" ]; then
    continue
  fi

  echo "📂 Checking $TARGET_DIR"

  for LINK in "$TARGET_DIR"/*; do
    # 只处理 symlink
    if [ ! -L "$LINK" ]; then
      continue
    fi

    SKILL_NAME=$(basename "$LINK")
    NEW_PATH="$GLOBAL_SKILLS_DIR/$SKILL_NAME"

    if [ -d "$NEW_PATH" ]; then
      rm "$LINK"
      ln -s "$NEW_PATH" "$LINK"
      echo "  ✅ Relinked: $SKILL_NAME"
    else
      echo "  ⚠️  Not found, skipped: $SKILL_NAME"
    fi
  done

  echo ""
done

echo "✨ Done"