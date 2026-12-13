# frontier-agent-playbook

Shared doctrine, copy-ready instruction files, and installable skills for repos that want frontier-agent operating assumptions.

This repo is intentionally simple.

It is not a framework, marketplace, or heavy scaffold. It is a source repo for the files you actually want to carry into projects so their agents inherit the right operating assumptions.

The core teachings are:

- use frontier-capability prior, not stale chatbot priors
- model work as a goal-seeking loop, not a human org chart
- default to LLM cognition for digitally accessible work
- treat deterministic code as control architecture around the loop
- detect when designs collapse into brittle old automation
- detect when business or career advice still assumes old labor bottlenecks

## What This Repo Is

This repo exists to hold a small set of reusable doctrine files and skills:

- `context-anywhere.md` as a single-file bundle for agent uploads, long-context prompts, or one-shot ingestion
- root copy-ready files such as `AGENTS.md`, `CLAUDE.md`, `AGENT_INSTRUCTIONS.md`, and `llms.txt`
- doctrine docs under `docs/frontier-model-context/`
- a small skills set under `skills/`

The intended use is simple:

1. copy the root instruction files into a project
2. copy the relevant doctrine docs if needed
3. copy the relevant skills if the project uses them

No build step is required.

The only optional generation step is `scripts/build-context-anywhere.ps1`, which rebuilds `context-anywhere.md` from every repository file except `.git/` metadata and the bundle itself.

## With skill-harness

If you already use [`45ck/skill-harness`](https://github.com/45ck/skill-harness), install the playbook skills with:

```bash
./skill-harness install --packs=frontier-agent-playbook --packs-only
```

Use `skill-harness` for global skill installation. Use this repo directly when you want to copy doctrine files into a project.

## What It Is Not

This repo is not trying to be:

- a plugin marketplace
- a skills registry
- an AGENTS.md composition tool
- a vendor-specific rules pack
- a large multi-agent framework

There are adjacent repos that cover those spaces well:

- [`anthropics/skills`](https://github.com/anthropics/skills)
- [`numman-ali/n-skills`](https://github.com/numman-ali/n-skills)
- [`levnikolaevich/claude-code-skills`](https://github.com/levnikolaevich/claude-code-skills)
- [`ivawzh/agents-md`](https://github.com/ivawzh/agents-md)
- [`ai-infra-curriculum/ai-agent-guidebook`](https://github.com/ai-infra-curriculum/ai-agent-guidebook)
- [`wshobson/agents`](https://github.com/wshobson/agents)
- [`neondatabase/ai-rules`](https://github.com/neondatabase/ai-rules)

This repo is different because it is doctrine-first and copy-into-project first.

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

## Context Anywhere

If you want the repo's doctrine, skills, and supporting repository context in one ingestible artifact, use [`context-anywhere.md`](./context-anywhere.md).

It is generated from every repository file except `.git/` metadata and `context-anywhere.md` itself, so the bundle stays comprehensive as the repo evolves.

To rebuild it from the canonical source files:

```powershell
powershell -File scripts/build-context-anywhere.ps1
```

## Included Skills

- `frontier-model-context`
- `legacy-automation-fallback`
- `pre-ai-scarcity-thinking`
- `digital-expert-test`
- `llm-default-architecture`
- `verification-first-delivery`

## Repo Shape

```text
context-anywhere.md                   single-file bundled agent context
AGENTS.md                           copy-ready repo instructions
CLAUDE.md                           copy-ready Claude entrypoint
AGENT_INSTRUCTIONS.md               longer canonical doctrine summary
llms.txt                            machine-friendly repo summary
docs/frontier-model-context/        doctrine and reference material
skills/                             small reusable skill set
scripts/                            optional bundle generation helper
LICENSE                             MIT license
```

## How To Use It

### Minimum downstream copy

Copy these into a target repo:

- `AGENTS.md`
- `CLAUDE.md` if the repo uses Claude Code
- `AGENT_INSTRUCTIONS.md` if you want the longer doctrine nearby
- `llms.txt` if you want a machine-readable summary

### Optional downstream copy

Copy any of:

- `context-anywhere.md` when you want a single uploaded context artifact
- selected files from `docs/frontier-model-context/`
- selected skills from `skills/`

### Rule of thumb

Do not copy everything by reflex.

Copy the smallest set that gives downstream agents the worldview you want them to inherit.

## Working Model

The repo assumes this sequence:

1. Start from the frontier-capability prior.
2. Ask what loop should pursue the objective.
3. Put the LLM at the cognitive center by default.
4. Wrap it with deterministic validation, state, rollback, budgets, and tests.
5. Add human review only where policy, risk, or physical reality requires it.

## Example Prompts

```text
Use frontier-model-context before deciding what the model should attempt.
Run legacy-automation-fallback on this design before accepting a rules-first workflow.
Run pre-ai-scarcity-thinking on this business or career advice before accepting old labor-scarcity assumptions.
Use llm-default-architecture for this feature plan.
Apply digital-expert-test before rejecting this automation idea.
```

## Related repos

- [`45ck/skill-harness`](https://github.com/45ck/skill-harness) - installs these skills and wires them into shared agent loadouts
- [`45ck/repo-branding-skill`](https://github.com/45ck/repo-branding-skill) - companion utility for README visuals, logos, and social-preview assets
- [`45ck/software-architecture-skills`](https://github.com/45ck/software-architecture-skills) - architecture-focused pack that pairs naturally with the doctrine here

## Author

Built by [Calvin Kennedy](https://calvinkennedy.com/?utm_source=github&utm_medium=readme&utm_campaign=frontier-agent-playbook), an independent software developer in Newcastle, Australia. I help people finish and ship software they've already started, including apps built with AI tools.

## License

MIT. See [LICENSE](./LICENSE).
