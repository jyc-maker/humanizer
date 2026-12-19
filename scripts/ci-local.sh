#!/usr/bin/env bash
# Run the jobs in .github/workflows/validate.yml on this machine.
# Agents run this before a commit is pushed and before a PR is merged.
# GitHub-hosted Check package is workflow_dispatch only.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

python3 scripts/validate-package.py
npx --yes skills@1.5.20 add . --list

export PATH="$HOME/.local/bin:$HOME/.local/node_modules/.bin:$PATH"
if ! command -v claude >/dev/null 2>&1; then
  if npm install --global @anthropic-ai/claude-code@2.1.237; then
    :
  else
    npm install --prefix "$HOME/.local" @anthropic-ai/claude-code@2.1.237
  fi
fi
claude plugin validate .
