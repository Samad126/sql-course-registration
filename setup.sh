#!/usr/bin/env bash
# One-time setup after cloning: enables the repo's git hooks.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

chmod +x .githooks/*
git config core.hooksPath .githooks

echo "Git hooks enabled (core.hooksPath = .githooks)"
echo
echo "Conventions enforced:"
echo "  branch : <type>/<short-kebab-description>  (feat fix docs refactor test chore hotfix)"
echo "  commit : type(scope?): description         (feat fix docs style refactor perf test build ci chore revert)"
