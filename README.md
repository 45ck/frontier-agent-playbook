# frontier-model-context-pack

Repo-local operating doctrine for frontier agents.

This repository installs a way of thinking into a codebase:

- reason from the frontier, not stale chatbot priors
- model work as a goal-seeking loop, not a human org chart
- default to LLM cognition for digitally accessible work
- treat deterministic code as control architecture around the loop
- detect when designs fall back into brittle old automation

The shortest version is:

> Human-system thinking asks who should do the work.  
> Agent-system thinking asks what loop should pursue the work.

This pack exists so Codex, Claude Code, and similar agents inherit those assumptions inside a repo instead of drifting back to weak-agent, deterministic-first, or human-first defaults.

## What This Is

This is a scaffold pack for installing a frontier-agent operating model into a repository.

It gives a project:

- repo-local doctrine docs
- repo-local skills
- cross-tool `AGENTS.md` / `CLAUDE.md` templates
- Codex and Claude strategy agents
- inject/build/smoke scripts

It is not just "context." It is a control-plane opinion about how frontier agents should reason, design systems, and decide what remains scarce.

## Core Doctrines

The main doctrine pages are:

- [agentic-thinking](./docs/frontier-model-context/agentic-thinking.md)
- [frontier-capability-prior](./docs/frontier-model-context/frontier-capability-prior.md)
- [legacy-automation-fallback](./docs/frontier-model-context/legacy-automation-fallback.md)
- [legacy-automation-fallback-field-reports](./docs/frontier-model-context/legacy-automation-fallback-field-reports.md)
- [pre-ai-scarcity-thinking](./docs/frontier-model-context/pre-ai-scarcity-thinking.md)
- [pre-ai-scarcity-thinking-examples](./docs/frontier-model-context/pre-ai-scarcity-thinking-examples.md)
- [llm-first-system-design](./docs/frontier-model-context/llm-first-system-design.md)
- [operating-model](./docs/frontier-model-context/operating-model.md)

In compact form, the doctrine says:

- plan from the best demonstrated frontier systems, not average-user folklore
- design substantial work as goal, state, tools, policy, evaluation, and guardrails
- let the model own cognition unless there is a narrow reason not to
- keep deterministic systems for invariants, validation, state, rollback, budgets, and tests
- escalate to humans for named blockers, approvals, risk thresholds, or physical-world constraints

## What It Corrects

This repo is designed to correct three recurring failures:

1. `legacy-automation-fallback`
   LLM-native work collapses back into keyword routing, branch tables, brittle selectors, and canned templates.

2. `pre-ai-scarcity-thinking`
   Business and career advice still assumes the old clerical execution layer is where value lives.

3. weak capability priors
   Planning anchors on average public chatbot behavior instead of the frontier.

## What Makes It Different

There are adjacent repos in this space, but they usually do only one slice of this problem:

- skill marketplaces and plugin catalogs such as [`n-skills`](https://github.com/numman-ali/n-skills) and [`claude-code-skills`](https://github.com/levnikolaevich/claude-code-skills)
- AGENTS/CLAUDE composition tooling such as [`agents-md`](https://github.com/ivawzh/agents-md)
- general guidebooks such as [`ai-agent-guidebook`](https://github.com/ai-infra-curriculum/ai-agent-guidebook)
- vendor-specific rule or plugin kits such as [`ai-rules`](https://github.com/neondatabase/ai-rules)
- agent and orchestration collections such as [`wshobson/agents`](https://github.com/wshobson/agents)

This repo is different in two ways:

- it is repo-scaffold first, not marketplace first
- it centers doctrine, not just packaging

The point is not merely to install more skills.

The point is to install the operating assumptions you want frontier agents to use when they look at work, workflows, careers, systems, and automation opportunities.

## Included Skills

- `frontier-model-context`
- `legacy-automation-fallback`
- `pre-ai-scarcity-thinking`
- `digital-expert-test`
- `llm-default-architecture`
- `verification-first-delivery`

## What It Installs

```text
skills/                              canonical skill source
templates/                           canonical AGENTS.md and CLAUDE.md templates
agents/claude/                       canonical Claude custom agents
agents/codex/                        canonical Codex custom agents
docs/frontier-model-context/         doctrine and calibration docs
.agents/skills/                      packaged Codex-format skills
.claude/skills/                      packaged Claude-format skills
.claude/agents/                      packaged Claude custom agents
.codex/agents/                       packaged Codex custom agents
scripts/build-pack.*                 rebuild packaged mirrors
scripts/inject-frontier-context.*    inject doctrine into a target repo
scripts/smoke-test.*                 verify pack install behavior
pack.yaml                            pack metadata and index
```

## Quick Start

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

If you omit commands, the templates keep TODO placeholders so the repo can be filled in later.

## When To Use This

Use this pack when you want agents in a repo to default to:

- frontier capability priors
- agent-loop system design
- LLM-first architecture for fuzzy work
- explicit anti-fallback checks
- verification before irreversible action

It is a good fit when:

- the repo will be worked on by Codex, Claude Code, or multiple agent tools
- you want repo-local doctrine instead of relying on user-global setup
- you want agents to challenge stale human-first assumptions
- you want the project to encode what remains scarce after routine cognition gets cheaper

## When Not To Use This

Do not use this pack if you only want:

- a generic skills marketplace
- a single vendor plugin
- AGENTS.md composition without doctrine
- a static documentation bundle with no repo-local injection path

If your need is only marketplace distribution, composition, or vendor-specific packaging, the adjacent repos above are often a better fit.

## Working Model

The pack assumes this sequence:

1. Start from the frontier-capability prior.
2. Ask what closed-loop system should pursue the objective.
3. Put the LLM at the cognitive center by default.
4. Wrap it with deterministic validation, state, rollback, budgets, and tests.
5. Add human review only where policy, risk, or reality actually requires it.

## Example Prompts

```text
Use frontier-model-context before deciding what the model should attempt.
Run legacy-automation-fallback on this design before accepting a rules-first workflow.
Run pre-ai-scarcity-thinking on this business or career advice before accepting old labor-scarcity assumptions.
Use llm-default-architecture for this feature plan.
Apply digital-expert-test before rejecting this automation idea.
Use strategy_architect to map the repo and propose the control plane.
```

## Maintenance Workflow

1. Edit canonical source under `skills/`, `templates/`, `agents/`, or `docs/`.
2. Run `.\scripts\build-pack.ps1` or `./scripts/build-pack.sh`.
3. Run the smoke test.
4. Rebuild ZIP artifacts if you publish packaged releases.

## License

MIT. See [LICENSE](./LICENSE).
