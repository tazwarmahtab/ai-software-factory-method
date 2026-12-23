#!/usr/bin/env bash
# Install this repo's git hooks: core.hooksPath -> .githooks, so every push
# runs the declared check locally (the free stand-in for CI, PLAYBOOK §7).
#
# core.hooksPath is repo config, so it also applies to this clone's other
# worktrees. Undo with: git config --unset core.hooksPath
set -euo pipefail
cd "$(dirname "$0")/.."

existing=$(git config --get core.hooksPath || true)
if [ -n "$existing" ] && [ "$existing" != ".githooks" ]; then
  echo "warning: core.hooksPath was '$existing'; this replaces it." >&2
  echo "         restore with: git config core.hooksPath '$existing'" >&2
fi

if [ -f "$(git rev-parse --git-common-dir)/hooks/pre-push" ]; then
  echo "warning: .git/hooks/pre-push exists and stops running while core.hooksPath is set." >&2
  echo "         move its logic into .githooks/pre-push or restore core.hooksPath after pushing." >&2
fi

chmod +x .githooks/pre-push
git config core.hooksPath .githooks
echo "hooks installed: core.hooksPath=$(git config core.hooksPath) (pre-push runs the declared check)"
