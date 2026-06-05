#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${HOME}/.claude/skills/data-viz-pro"
mkdir -p "${TARGET_DIR}"
cp -R "$(dirname "$0")/.."/* "${TARGET_DIR}/"
echo "Installed data-viz-pro skill to ${TARGET_DIR}"
echo "Use it in Claude Code with: /data-viz-pro"
