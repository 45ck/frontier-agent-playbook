# agentic-engineering-repo-pack

A platform-neutral repository scaffold for teams working in an agentic-engineering mode with Codex CLI and Claude Code.

The point of this pack is not "AI first" as a slogan. The point is to help a repo reason clearly about a new engineering constraint:

- a large share of knowledge-work and intelligence labor is moving toward near-zero marginal cost
- the real bottlenecks move to access, interfaces, permissions, verification, governance, and irreversible side effects
- most useful systems are therefore not pure software and not pure agents, but hybrid systems with deterministic control around agentic work
- human handoff should be a last resort after a specific blocker is named, not the default response to uncertainty or effort

This pack packages that operating model into reusable templates, repo-local skills, supporting docs, and custom agent definitions that can be injected into a project.

## Included skills

- `agentic-engineering-frame`
- `digital-expert-test`
- `execution-architecture-triage`
- `verification-first-delivery`

## Features

- Keeps canonical source material in `skills/`, `templates/`, and `agents/`
- Mirrors packaged output into `.agents/`, `.claude/`, and `.codex/`
- Scaffolds repo-local agentic-engineering context instead of installing global-only skills
- Ships both Bash and PowerShell injectors
- Includes repo-local docs under `docs/agentic-engineering/`
- Includes sync and smoke-test scripts so the pack stays maintainable

## Quick start

### PowerShell

```powershell
.\scripts\inject-agentic-context.ps1 `
  -TargetPath "D:\path\to\repo" `
  -BuildCommand "pnpm build" `
  -TestCommand "pnpm test" `
  -LintCommand "pnpm lint" `
  -TypecheckCommand "pnpm typecheck"
```

### Bash

```bash
./scripts/inject-agentic-context.sh /path/to/repo \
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

## Why this repo is not a normal global installer

Unlike the pure skill-pack repos, this pack is meant to scaffold a target repository. Its primary unit of reuse is a project repo, not a user-global skill directory, so it ships injectors instead of `install.sh` and `uninstall.sh`.

## Core ideas

- Marginal cost of a lot of knowledge-work is collapsing. Planning should not assume every unit of investigation, drafting, synthesis, or coding requires scarce human effort.
- Agents should attempt broadly across domains when the work is digitally accessible. The default stance is to try, probe, verify, and iterate before escalating to humans.
- Agentic engineering is about designing the control system around that cheap cognition: access paths, tool surfaces, deterministic envelopes, verifiers, rollback, and human approval boundaries.
- Human effort still matters, but it concentrates around goals, accountability, taste, risk acceptance, and irreducible physical-world or political constraints.
- Architecture choices should be made on system behavior and control requirements, not on stale assumptions about what an agent "probably can't do."

## Repo structure

```text
skills/                              canonical skill source
templates/                           canonical AGENTS.md and CLAUDE.md templates
agents/claude/                       canonical Claude custom agents
agents/codex/                        canonical Codex custom agents
docs/agentic-engineering/            maintainer-facing operating docs
.agents/skills/                      packaged Codex-format skills
.claude/skills/                      packaged Claude-format skills
.claude/agents/                      packaged Claude custom agents
.codex/agents/                       packaged Codex custom agents
scripts/build-pack.*                 sync packaged mirrors from canonical source
scripts/inject-agentic-context.*     inject the pack into a target repo
scripts/smoke-test.*                 verify the injector on a temporary repo
pack.yaml                            pack metadata and skill index
```

## License

This repository is released under the MIT License. All files in this repo are intended to be open-source under that license unless a file explicitly states otherwise.

## Usage prompts

```text
Use execution-architecture-triage for this feature plan.
Apply digital-expert-test before rejecting this automation idea.
Use strategy_architect to decide whether this should be deterministic, agentic, or hybrid.
Use strategy-architect to map the repo and propose the highest-leverage automation slice.
```
