#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACK_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
TEMPLATES_DIR="${PACK_ROOT}/templates"
DOCS_DIR="${PACK_ROOT}/docs"
AGENTS_DIR="${PACK_ROOT}/.agents"
CLAUDE_DIR="${PACK_ROOT}/.claude"
CODEX_DIR="${PACK_ROOT}/.codex"

TARGET_INPUT="${1:-.}"
shift || true

BUILD_CMD='TODO: set build command'
TEST_CMD='TODO: set test command'
LINT_CMD='TODO: set lint command'
TYPECHECK_CMD='TODO: set typecheck command'
FORCE='0'

while [[ $# -gt 0 ]]; do
  case "$1" in
    --build)
      BUILD_CMD="$2"; shift 2 ;;
    --test)
      TEST_CMD="$2"; shift 2 ;;
    --lint)
      LINT_CMD="$2"; shift 2 ;;
    --typecheck)
      TYPECHECK_CMD="$2"; shift 2 ;;
    --force)
      FORCE='1'; shift ;;
    *)
      echo "Unknown option: $1" >&2
      exit 1 ;;
  esac
done

if [[ -d "$TARGET_INPUT/.git" ]]; then
  TARGET_REPO="$TARGET_INPUT"
elif git -C "$TARGET_INPUT" rev-parse --show-toplevel >/dev/null 2>&1; then
  TARGET_REPO="$(git -C "$TARGET_INPUT" rev-parse --show-toplevel)"
else
  TARGET_REPO="$(cd "$TARGET_INPUT" && pwd)"
fi

timestamp="$(date +%Y%m%d-%H%M%S)"
BACKUP_ROOT="${TARGET_REPO}/.frontier-model-context-pack-backups/${timestamp}"
made_backup_dir='0'

ensure_backup_dir() {
  if [[ "$made_backup_dir" == '0' ]]; then
    mkdir -p "$BACKUP_ROOT"
    made_backup_dir='1'
  fi
}

backup_file() {
  local rel="$1"
  local src="${TARGET_REPO}/${rel}"
  if [[ -f "$src" ]]; then
    ensure_backup_dir
    mkdir -p "${BACKUP_ROOT}/$(dirname "$rel")"
    cp "$src" "${BACKUP_ROOT}/${rel}"
  fi
}

render_template() {
  local src="$1"
  local dest="$2"
  python3 - "$src" "$dest" "$BUILD_CMD" "$TEST_CMD" "$LINT_CMD" "$TYPECHECK_CMD" <<'PY'
from pathlib import Path
import sys

src, dest, build_cmd, test_cmd, lint_cmd, typecheck_cmd = sys.argv[1:]
text = Path(src).read_text(encoding='utf-8')
text = text.replace('{{BUILD_COMMAND}}', build_cmd)
text = text.replace('{{TEST_COMMAND}}', test_cmd)
text = text.replace('{{LINT_COMMAND}}', lint_cmd)
text = text.replace('{{TYPECHECK_COMMAND}}', typecheck_cmd)
Path(dest).parent.mkdir(parents=True, exist_ok=True)
Path(dest).write_text(text, encoding='utf-8')
PY
}

copy_tree() {
  local src="$1"
  local dest="$2"
  mkdir -p "$dest"
  while IFS= read -r -d '' file; do
    local rel="${file#${src}/}"
    local target="${dest}/${rel}"
    if [[ -f "$target" && "$FORCE" != '1' ]]; then
      # Leave existing files in place unless --force is set.
      continue
    fi
    if [[ -f "$target" ]]; then
      backup_file "${target#${TARGET_REPO}/}"
    fi
    mkdir -p "$(dirname "$target")"
    cp "$file" "$target"
  done < <(find "$src" -type f -print0)
}

append_managed_block_if_missing() {
  local file="$1"
  local begin_marker="$2"
  local end_marker="$3"
  local block="$4"
  if [[ ! -f "$file" ]]; then
    return
  fi
  if grep -q "$begin_marker" "$file"; then
    return
  fi
  backup_file "${file#${TARGET_REPO}/}"
  {
    printf '\n%s\n' "$begin_marker"
    printf '%s\n' "$block"
    printf '%s\n' "$end_marker"
  } >> "$file"
}

ensure_claude_import() {
  local file="$1"
  if [[ ! -f "$file" ]]; then
    return
  fi
  if grep -q '^@AGENTS\.md$' "$file"; then
    return
  fi
  backup_file "${file#${TARGET_REPO}/}"
  tmp="$(mktemp)"
  {
    printf '@AGENTS.md\n\n'
    cat "$file"
  } > "$tmp"
  mv "$tmp" "$file"
}

# Copy docs and packaged directories
copy_tree "${DOCS_DIR}" "${TARGET_REPO}/docs"
copy_tree "${AGENTS_DIR}" "${TARGET_REPO}/.agents"
copy_tree "${CLAUDE_DIR}/skills" "${TARGET_REPO}/.claude/skills"
copy_tree "${CLAUDE_DIR}/agents" "${TARGET_REPO}/.claude/agents"
copy_tree "${CODEX_DIR}/agents" "${TARGET_REPO}/.codex/agents"

# AGENTS.md
if [[ ! -f "${TARGET_REPO}/AGENTS.md" || "$FORCE" == '1' ]]; then
  if [[ -f "${TARGET_REPO}/AGENTS.md" ]]; then
    backup_file "AGENTS.md"
  fi
  render_template "${TEMPLATES_DIR}/AGENTS.md" "${TARGET_REPO}/AGENTS.md"
else
  append_managed_block_if_missing \
    "${TARGET_REPO}/AGENTS.md" \
    "<!-- BEGIN FRONTIER MODEL CONTEXT BLOCK -->" \
    "<!-- END FRONTIER MODEL CONTEXT BLOCK -->" \
"## Frontier model context operating mode

- Use \`docs/frontier-model-context/capability-profile.md\` and \`docs/frontier-model-context/benchmark-signals.md\` as the local source of truth when they are maintained.
- Before ruling out a task, apply the Digital Expert Test.
- Before settling on a system design, apply \`llm-default-architecture\`.
- Before accepting business or career advice, check for \`pre-ai-scarcity-thinking\`.
- Treat human handoff as a last resort after named blockers.
- Default to LLMs as the cognitive engine unless there is a narrow reason not to.
- Return: frontier-model priors, direct model work, digital surfaces, deterministic scaffolding, blockers, verification plan."
fi

# CLAUDE.md
if [[ ! -f "${TARGET_REPO}/CLAUDE.md" || "$FORCE" == '1' ]]; then
  if [[ -f "${TARGET_REPO}/CLAUDE.md" ]]; then
    backup_file "CLAUDE.md"
  fi
  render_template "${TEMPLATES_DIR}/CLAUDE.md" "${TARGET_REPO}/CLAUDE.md"
else
  ensure_claude_import "${TARGET_REPO}/CLAUDE.md"
  append_managed_block_if_missing \
    "${TARGET_REPO}/CLAUDE.md" \
    "<!-- BEGIN CLAUDE FRONTIER MODEL CONTEXT BLOCK -->" \
    "<!-- END CLAUDE FRONTIER MODEL CONTEXT BLOCK -->" \
"## Claude Code specifics

- Keep \`CLAUDE.md\` short and move procedures to \`.claude/skills/\`.
- Use \`.claude/agents/strategy-architect.md\` for architecture or repo-wide strategy work.
- Prefer deterministic validators or hooks over prose-only reminders when enforcement matters."
fi

cat <<EOF
Installed frontier model context pack into:

  ${TARGET_REPO}

Backups:
  ${BACKUP_ROOT}

Next steps:
  1. Update docs/frontier-model-context/capability-profile.md and benchmark-signals.md
  2. Fill any TODO commands left in AGENTS.md
  3. Try:
     - Use frontier-model-context before deciding what the model should attempt.
     - Run legacy-automation-fallback on this design before accepting a rules-first workflow.
     - Run pre-ai-scarcity-thinking on this advice before accepting old labor-scarcity assumptions.
     - Use llm-default-architecture for this task.
     - Apply digital-expert-test before rejecting this idea.
     - Use strategy_architect to map the repo and choose the control plane.
     - Use strategy-architect to plan the implementation with verification.
EOF
