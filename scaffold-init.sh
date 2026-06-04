#!/usr/bin/env bash
set -euo pipefail

# spec-driven-scaffold init script
# Prompts for project details, substitutes {{TOKENS}}, cleans up scaffold files.

echo "=== spec-driven-scaffold init ==="
echo ""

# Prompt for values
read -rp "Project name (human-readable, e.g. 'Acme Widgets'): " PROJECT_NAME
read -rp "Project slug (kebab-case, e.g. 'acme-widgets'): " PROJECT_SLUG
read -rp "One-line description: " PROJECT_DESCRIPTION
read -rp "Author email (for notifications): " AUTHOR_EMAIL
read -rp "Tech stack (free text, e.g. 'Python + FastAPI + Postgres'): " STACK

if [[ -z "$PROJECT_NAME" || -z "$PROJECT_SLUG" ]]; then
  echo "Error: project name and slug are required."
  exit 1
fi

# Export so perl can access via $ENV{}
export PROJECT_NAME PROJECT_SLUG PROJECT_DESCRIPTION AUTHOR_EMAIL STACK

echo ""
echo "Substituting tokens..."

# Find all tracked text files (exclude .git, binary files, and this script's temp state)
# Use perl for portable in-place editing (works on macOS + Linux without sed -i differences)
find . -type f \
  -not -path './.git/*' \
  -not -path './node_modules/*' \
  -not -name '*.png' \
  -not -name '*.jpg' \
  -not -name '*.ico' \
  -not -name '*.woff*' \
  -not -name 'scaffold-init.sh' \
  -print0 | while IFS= read -r -d '' file; do
    perl -pi -e "
      s/\Q{{PROJECT_NAME}}\E/$ENV{PROJECT_NAME}/g;
      s/\Q{{PROJECT_SLUG}}\E/$ENV{PROJECT_SLUG}/g;
      s/\Q{{PROJECT_DESCRIPTION}}\E/$ENV{PROJECT_DESCRIPTION}/g;
      s/\Q{{AUTHOR_EMAIL}}\E/$ENV{AUTHOR_EMAIL}/g;
      s/\Q{{STACK}}\E/$ENV{STACK}/g;
    " "$file" 2>/dev/null || true
done

echo "Renaming README.tpl.md -> README.md..."
if [[ -f "README.tpl.md" ]]; then
  mv README.tpl.md README.md
fi

echo "Cleaning up scaffold files..."
rm -f SCAFFOLD.md

echo "Staging changes..."
git add -A

echo ""
echo "Done! Next steps:"
echo "  1. Run 'openspec init' to generate OpenSpec commands/skills"
echo "  2. Run '/init' in Claude Code to generate CLAUDE.md"
echo "  3. Review and commit the changes"
echo ""

# Self-delete
rm -f "$0"
