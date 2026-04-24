#!/bin/bash

CONFIG_DIR="$HOME/.kkskills"
CONFIG_FILE="$CONFIG_DIR/config"

SKILLS_PATH=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --path)
      SKILLS_PATH="$2"
      shift 2
      ;;
    *)
      shift
      ;;
  esac
done

if [ -z "$SKILLS_PATH" ]; then
  echo "❌ Usage: kkskills init --path <skills-dir>"
  exit 1
fi

if [ ! -d "$SKILLS_PATH" ]; then
  echo "❌ Path does not exist: $SKILLS_PATH"
  exit 1
fi

mkdir -p "$CONFIG_DIR"

echo "SKILLS_PATH=$SKILLS_PATH" > "$CONFIG_FILE"

echo "✅ Initialized kkskills"
echo "📁 Skills path: $SKILLS_PATH"