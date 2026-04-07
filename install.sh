#!/usr/bin/env bash
# install.sh — Install SEO & GEO skills into ~/.claude/skills/
# Usage: bash install.sh
# Requires: Claude Code CLI (claude.ai/code)

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$HOME/.claude/skills"

SKILLS=(
  "research/keyword-research"
  "research/competitor-analysis"
  "research/serp-analysis"
  "research/content-gap-analysis"
  "build/seo-content-writer"
  "build/geo-content-optimizer"
  "build/meta-tags-optimizer"
  "build/schema-markup-generator"
  "optimize/on-page-seo-auditor"
  "optimize/technical-seo-checker"
  "optimize/internal-linking-optimizer"
  "optimize/content-refresher"
  "monitor/rank-tracker"
  "monitor/backlink-analyzer"
  "monitor/performance-reporter"
  "monitor/alert-manager"
  "cross-cutting/content-quality-auditor"
  "cross-cutting/domain-authority-auditor"
  "cross-cutting/entity-optimizer"
  "cross-cutting/memory-management"
)

echo "Installing SEO & GEO skills to $SKILLS_DIR ..."
echo ""

for dir in "${SKILLS[@]}"; do
  slug="$(basename "$dir")"
  dest="$SKILLS_DIR/$slug"
  mkdir -p "$dest"
  cp "$REPO_DIR/$dir/SKILL.md" "$dest/SKILL.md"
  echo "  ✓ $slug"
done

echo ""
echo "Done. ${#SKILLS[@]} skills installed."
echo "Restart Claude Code to activate them."
