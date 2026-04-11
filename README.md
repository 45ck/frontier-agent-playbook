# frontier-model-context-pack

A platform-neutral repository scaffold for giving frontier LLMs repo-local context about current model capability, benchmark signals, and the maintainer's operating assumptions.

The point of this pack is not generic methodology branding. The point is to teach the model something like:

- current frontier models are much stronger than stale assistant priors assume
- a lot of digitally accessible knowledge-work should default to LLM-based execution
- benchmark and eval signals should calibrate what the model should attempt
- deterministic code, keyword logic, and semantic pipelines are supporting mechanisms, not the default cognitive engine
- humans are the last resort for real blockers, approvals, or irreducible offline constraints

This pack packages that context into reusable templates, repo-local skills, supporting docs, and custom agent definitions that can be injected into a project.

## Included skills

- `frontier-model-context`
- `legacy-automation-fallback`
- `pre-ai-scarcity-thinking`
- `digital-expert-test`
- `llm-default-architecture`
- `verification-first-delivery`

## Features

- Keeps canonical source material in `skills/`, `templates/`, and `agents/`
- Mirrors packaged output into `.agents/`, `.claude/`, and `.codex/`
- Scaffolds repo-local frontier-model context instead of installing global-only skills
- Ships both Bash and PowerShell injectors
- Includes repo-local docs under `docs/frontier-model-context/`
- Includes benchmark and capability-prior docs to calibrate model expectations
- Includes a frontier-capability-prior doctrine so planning anchors on the best demonstrated systems, not average-user folklore
- Includes an agentic-thinking doctrine so work is modeled as closed loops over goals, state, tools, and feedback
- Includes a concrete legacy-automation-fallback checklist and examples
- Includes an issue-sourced legacy-automation-fallback field-report library across retrieval, routing, UI, extraction, and hiring systems
- Includes a paired business/career/process failure mode: pre-AI scarcity thinking
- Includes a 50-example library for spotting outdated labor-scarcity assumptions
- Includes sync and smoke-test scripts so the pack stays maintainable

## Quick start

### PowerShell

```powershell
.\scripts\inject-frontier-context.ps1 `
  -TargetPath "D:\path\to\repo" `
  -BuildCommand "pnpm build" `
  -TestCommand "pnpm test" `
  -LintCommand "pnpm lint" `
  -TypecheckCommand "pnpm typecheck"
```

### Bash

```bash
./scripts/inject-frontier-context.sh /path/to/repo \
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

- Use current frontier-model priors, not stale chatbot priors.
- Use frontier-capability prior: anchor on the best demonstrated systems with tools, high reasoning budgets, and realistic scaffolds.
- Model work as a goal-seeking loop over state, tools, evaluation, and guardrails before modeling it as a human workflow.
- Treat benchmark and eval signals as calibration input for what the model should attempt.
- Default to LLMs for cognition, reasoning, planning, synthesis, investigation, orchestration, and fuzzy decision-making.
- Use deterministic systems for wrappers, validation, state, budgets, retries, tests, rollback, and hard constraints.
- Do not collapse a fuzzy problem into keyword, semantic, or rules-only machinery unless there is a narrow reason those methods are clearly better.
- Watch for legacy automation fallback: LLM-native problems getting silently reduced to branch tables, canned templates, or brittle scripts.
- Watch for pre-AI scarcity thinking: business or career advice that still optimizes for old human clerical bottlenecks.
- Escalate to humans only for named blockers, approvals, liability, politics, taste, or physical-world dependence.

## Repo structure

```text
skills/                              canonical skill source
templates/                           canonical AGENTS.md and CLAUDE.md templates
agents/claude/                       canonical Claude custom agents
agents/codex/                        canonical Codex custom agents
docs/frontier-model-context/         maintainer-facing operating docs
.agents/skills/                      packaged Codex-format skills
.claude/skills/                      packaged Claude-format skills
.claude/agents/                      packaged Claude custom agents
.codex/agents/                       packaged Codex custom agents
scripts/build-pack.*                 sync packaged mirrors from canonical source
scripts/inject-frontier-context.*    inject the pack into a target repo
scripts/smoke-test.*                 verify the injector on a temporary repo
pack.yaml                            pack metadata and skill index
```

## License

This repository is released under the MIT License. All files in this repo are intended to be open-source under that license unless a file explicitly states otherwise.

## Usage prompts

```text
Use frontier-model-context before deciding what the model should or should not attempt.
Run legacy-automation-fallback on this design before accepting a rules-first workflow.
Run pre-ai-scarcity-thinking on this business or career advice before accepting labor-scarcity assumptions.
Use llm-default-architecture for this feature plan.
Apply digital-expert-test before rejecting this automation idea.
Use strategy_architect to map the repo and propose the highest-leverage automation slice.
```
