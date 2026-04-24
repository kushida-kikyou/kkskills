#!/bin/bash

GLOBAL_SKILLS_DIR="$KKSKILLS_FINAL_PATH"

SKILL_NAME=$1
TARGET=$2
PROJECT_DIR=${3:-$(pwd)}

if [ -z "$SKILL_NAME" ] || [ -z "$TARGET" ]; then
  echo "Usage: kkskills add <skill-name> <target> [project-path]"
  exit 1
fi

SKILL_PATH="$GLOBAL_SKILLS_DIR/$SKILL_NAME"

if [ ! -d "$SKILL_PATH" ]; then
  echo "❌ Skill not found: $SKILL_NAME"
  echo "Expected at: $SKILL_PATH"
  exit 1
fi

TARGET_DIR="$PROJECT_DIR/.${TARGET}/skills"
mkdir -p "$TARGET_DIR"

LINK_PATH="$TARGET_DIR/$SKILL_NAME"

if [ -L "$LINK_PATH" ]; then
  echo "⚠️ Already linked: $LINK_PATH"
  exit 0
fi

if [ -e "$LINK_PATH" ]; then
  echo "❌ File exists and is not a symlink: $LINK_PATH"
  exit 1
fi

ln -s "$SKILL_PATH" "$LINK_PATH"

echo "✅ Linked $SKILL_NAME → .$TARGET"