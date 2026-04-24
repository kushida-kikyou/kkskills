#!/bin/bash

SKILL_NAME=$1
TARGET=$2
PROJECT_DIR=${3:-$(pwd)}

if [ -z "$SKILL_NAME" ] || [ -z "$TARGET" ]; then
  echo "Usage: kkskills remove <skill-name> <target> [project-path]"
  exit 1
fi

LINK_PATH="$PROJECT_DIR/.${TARGET}/skills/$SKILL_NAME"

if [ ! -L "$LINK_PATH" ]; then
  echo "❌ Not a symlink: $LINK_PATH"
  exit 1
fi

rm "$LINK_PATH"

echo "🗑 Removed $SKILL_NAME from .$TARGET"