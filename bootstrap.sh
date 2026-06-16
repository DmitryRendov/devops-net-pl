#!/usr/bin/env bash
set -euo pipefail

# Create folders
mkdir -p .github/ISSUE_TEMPLATE .github/workflows
mkdir -p docs/product docs/architecture/adr docs/specs docs/runbooks

# Create empty placeholder files (you'll paste content from this message)
touch README.md ROADMAP.md LICENSE .gitignore .editorconfig
touch .github/copilot-instructions.md .github/pull_request_template.md
touch .github/ISSUE_TEMPLATE/feature.md
touch .github/ISSUE_TEMPLATE/bug.md
touch .github/ISSUE_TEMPLATE/chore.md
touch .github/workflows/ci.yml
touch docs/README.md
touch docs/product/vision.md docs/product/audience.md
touch docs/product/content-strategy.md docs/product/monetization.md
touch docs/architecture/overview.md
touch docs/architecture/adr/README.md
touch docs/architecture/adr/template.md
touch docs/architecture/adr/0001-record-architecture-decisions.md
touch docs/specs/README.md docs/runbooks/README.md

echo "✅ Skeleton created. Now paste file contents from the chat."
echo "Then: git init && git add . && git commit -m 'chore: bootstrap repo'"
