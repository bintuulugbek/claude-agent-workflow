#!/usr/bin/env bash
# Ralph — ONE iteration (tracer bullet; no loop yet). See .claude/workflow.md §7.
# Assembles context (open issues + recent commits + the Ralph prompt) and runs a
# single AFK coding pass. Run from anywhere; it cd's to the repo root first.
#
#   ./ralph/once.sh
#
# afk.sh (the loop) comes later — only after one iteration is proven to work.
set -euo pipefail

# repo root = parent of this script's dir (ralph/ lives at repo root)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/.."

issues=$(cat issues/*.md 2>/dev/null || echo "No issues found")
commits=$(git log -n 5 --format="%H%n%ad%n%B---" --date=short 2>/dev/null || echo "No commits found")
prompt=$(cat ralph/prompt.md)

claude --permission-mode acceptEdits \
  "Previous commits:
$commits

Issues:
$issues

$prompt"
