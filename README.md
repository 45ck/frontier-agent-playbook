# ai-first-repo-pack

A platform-neutral AI-first repository scaffold for Codex CLI and Claude Code. It packages reusable AI-first operating templates, repo-local skills, supporting docs, and custom agent definitions into a repo you can inject into existing projects.

## Included skills

- `ai-first-bottleneck`
- `digital-expert-test`
- `execution-architecture-triage`
- `verification-first-delivery`

## Features

- Keeps canonical source material in `skills/`, `templates/`, and `agents/`
- Mirrors packaged output into `.agents/`, `.claude/`, and `.codex/`
- Scaffolds repo-local AI-first operating context instead of installing global-only skills
- Ships both Bash and PowerShell injectors
- Includes repo-local docs under `docs/ai-first/`
- Includes sync and smoke-test scripts so the pack stays maintainable

## Quick start

### PowerShell

```powershell
.\scripts\inject-ai-first-context.ps1 `
  -TargetPath "D:\path\to\repo" `
  -BuildCommand "pnpm build" `
  -TestCommand "pnpm test" `
  -LintCommand "pnpm lint" `
  -TypecheckCommand "pnpm typecheck"
```

### Bash

```bash
./scripts/inject-ai-first-context.sh /path/to/repo \
  --build "pnpm build" \
  --test "pnpm test" \
  --lint "pnpm lint" \
  --typecheck "pnpm typecheck"
```

If you omit commands, the templates leave TODO placeholders in place.

## Workflow

1. Edit canonical source files under `skills/`, `templates/`, `agents/`, or `docs/`.
2. Run `.\scripts\build-pack.ps1` or `./scripts/build-pack.sh`.
3. Run the smoke test.
4. Inject the pack into a target repository.

## Repo structure

```text
skills/                              canonical skill source
templates/                           canonical AGENTS.md and CLAUDE.md templates
agents/claude/                       canonical Claude custom agents
agents/codex/                        canonical Codex custom agents
docs/ai-first/                       maintainer-facing operating docs
.agents/skills/                      packaged Codex-format skills
.claude/skills/                      packaged Claude-format skills
.claude/agents/                      packaged Claude custom agents
.codex/agents/                       packaged Codex custom agents
scripts/build-pack.*                 sync packaged mirrors from canonical source
scripts/inject-ai-first-context.*    inject the pack into a target repo
scripts/smoke-test.*                 verify the injector on a temporary repo
pack.yaml                            pack metadata and skill index
```

## Why this repo is not a normal global installer

Unlike the pure skill-pack repos, this pack is meant to scaffold a target repository. Its primary unit of reuse is a project repo, not a user-global skill directory, so it ships injectors instead of `install.sh` and `uninstall.sh`.

## License

This repository is released under the MIT License. All files in this repo are intended to be open-source under that license unless a file explicitly states otherwise.

## Usage prompts

```text
Use execution-architecture-triage for this feature plan.
Apply digital-expert-test before rejecting this automation idea.
Use strategy_architect to decide whether this should be deterministic, agentic, or hybrid.
Use strategy-architect to map the repo and propose the highest-leverage automation slice.
```
