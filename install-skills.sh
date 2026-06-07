#!/bin/bash
# ============================================================
# Instalador de Skills para Claude Code
# Criado automaticamente — 96 skills do skills.sh
# ============================================================
#
# USO:
#   chmod +x install-skills.sh
#   ./install-skills.sh
#
# O script cria a pasta ~/.claude/skills/ e copia todas as skills.
# Depois disso, o Claude Code vai encontrá-las automaticamente.
# ============================================================

set -e

SKILLS_DIR="$HOME/.claude/skills"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🔧 Criando pasta de skills em: $SKILLS_DIR"
mkdir -p "$SKILLS_DIR"

SKILLS=(
  ab-testing
  ads
  agent-browser
  ai-seo
  analytics
  audit
  azure-compute
  azure-cost
  azure-kubernetes
  azure-messaging
  bolder
  brainstorming
  browser-use
  canvas-design
  cavecrew
  caveman
  caveman-commit
  caveman-compress
  caveman-help
  caveman-review
  caveman-stats
  churn-prevention
  cold-email
  content-strategy
  copy-editing
  copywriting
  cro
  critique
  delight
  design-taste-frontend
  diagnose
  dispatching-parallel-agents
  distill
  emails
  emil-design-eng
  executing-plans
  extract-design-system
  finishing-a-development-branch
  firebase-app-hosting-basics
  firebase-auth-basics
  firebase-basics
  firebase-hosting-basics
  frontend-design
  full-output-enforcement
  gpt-taste
  grill-me
  grill-with-docs
  gsap
  handoff
  high-end-visual-design
  hyperframes
  impeccable
  improve-codebase-architecture
  industrial-brutalist-ui
  launch
  lead-magnets
  marketing-ideas
  marketing-psychology
  mcp-builder
  microsoft-foundry
  minimalist-ui
  next-best-practices
  onboarding
  paywalls
  polish
  popups
  pricing
  programmatic-seo
  prototype
  quieter
  receiving-code-review
  redesign-existing-projects
  referrals
  requesting-code-review
  seo-audit
  setup-matt-pocock-skills
  shadcn
  social
  stitch-design-taste
  subagent-driven-development
  supabase
  supabase-postgres-best-practices
  systematic-debugging
  tdd
  test-driven-development
  to-issues
  to-prd
  triage
  using-git-worktrees
  using-superpowers
  verification-before-completion
  web-design-guidelines
  webapp-testing
  website-to-hyperframes
  write-a-skill
  writing-plans
  writing-skills
  zoom-out
)

COPIED=0
FAILED=0

for skill in "${SKILLS[@]}"; do
  SRC="$SCRIPT_DIR/$skill/SKILL.md"
  DEST="$SKILLS_DIR/$skill"

  if [ -f "$SRC" ]; then
    mkdir -p "$DEST"
    cp "$SRC" "$DEST/SKILL.md"
    echo "  ✅ $skill"
    ((COPIED++))
  else
    echo "  ⚠️  $skill — SKILL.md não encontrado em $SRC"
    ((FAILED++))
  fi
done

echo ""
echo "============================================"
echo "✅ $COPIED skills instaladas em $SKILLS_DIR"
[ $FAILED -gt 0 ] && echo "⚠️  $FAILED skills não encontradas"
echo ""
echo "Reinicie o Claude Code para carregar as skills."
echo "============================================"
