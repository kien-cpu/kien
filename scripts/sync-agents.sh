#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="$REPO_ROOT/skills"
CLAUDE_TARGET="$HOME/.claude/skills"

mkdir -p "$CLAUDE_TARGET"
for skill_path in "$SKILLS_DIR"/*/; do
    skill_name="$(basename "$skill_path")"
    rm -rf "$CLAUDE_TARGET/$skill_name"
    cp -r "$skill_path" "$CLAUDE_TARGET/$skill_name"
    echo "[Claude/CLI] Synced: $skill_name"
done

BUNDLE_FILE="$REPO_ROOT/ALL_SKILLS_BUNDLE.md"
echo "# AI Workflow Skills Bundle" > "$BUNDLE_FILE"
for skill_md in "$SKILLS_DIR"/*/SKILL.md; do
    printf "
---

" >> "$BUNDLE_FILE"
    cat "$skill_md" >> "$BUNDLE_FILE"
done
echo "[Bundle] Generated: $BUNDLE_FILE"
