#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACK_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
TEMP_ROOT="$(mktemp -d)"
TARGET_REPO="${TEMP_ROOT}/target-repo"

trap 'rm -rf "${TEMP_ROOT}"' EXIT

"${SCRIPT_DIR}/build-pack.sh"
mkdir -p "${TARGET_REPO}"
git -C "${TARGET_REPO}" init >/dev/null
"${SCRIPT_DIR}/inject-agentic-context.sh" "${TARGET_REPO}" \
  --build "npm run build" \
  --test "npm test" \
  --lint "npm run lint" \
  --typecheck "npm run typecheck"

test -f "${TARGET_REPO}/AGENTS.md"
test -f "${TARGET_REPO}/CLAUDE.md"
test -f "${TARGET_REPO}/docs/agentic-engineering/operating-model.md"
test -f "${TARGET_REPO}/.agents/skills/agentic-engineering-frame/SKILL.md"
test -f "${TARGET_REPO}/.claude/agents/strategy-architect.md"
test -f "${TARGET_REPO}/.codex/agents/strategy_architect.toml"
grep -q "Build: npm run build" "${TARGET_REPO}/AGENTS.md"

echo "Smoke test passed."
