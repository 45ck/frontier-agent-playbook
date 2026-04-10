#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACK_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

rm -rf "${PACK_ROOT}/.agents/skills" "${PACK_ROOT}/.claude/skills" "${PACK_ROOT}/.claude/agents" "${PACK_ROOT}/.codex/agents"
mkdir -p "${PACK_ROOT}/.agents/skills" "${PACK_ROOT}/.claude/skills" "${PACK_ROOT}/.claude/agents" "${PACK_ROOT}/.codex/agents"

while IFS= read -r -d '' skill_dir; do
  skill_name="$(basename "$skill_dir")"
  mkdir -p "${PACK_ROOT}/.agents/skills/${skill_name}" "${PACK_ROOT}/.claude/skills/${skill_name}"
  cp -R "${skill_dir}/." "${PACK_ROOT}/.agents/skills/${skill_name}/"
  cp "${skill_dir}/SKILL.md" "${PACK_ROOT}/.claude/skills/${skill_name}/SKILL.md"
  if [[ -f "${skill_dir}/reference.md" ]]; then
    cp "${skill_dir}/reference.md" "${PACK_ROOT}/.claude/skills/${skill_name}/reference.md"
  fi
done < <(find "${PACK_ROOT}/skills" -mindepth 1 -maxdepth 1 -type d -print0)

cp -R "${PACK_ROOT}/agents/claude/." "${PACK_ROOT}/.claude/agents/"
cp -R "${PACK_ROOT}/agents/codex/." "${PACK_ROOT}/.codex/agents/"

echo "Packaged mirrors rebuilt."

