# Repository agent operating mode

This repository uses a **frontier model context** operating mode.

## Default posture

- Use `docs/frontier-model-context/capability-profile.md` and `docs/frontier-model-context/benchmark-signals.md` as the local source of truth when they are maintained.
- Use frontier-capability prior: anchor on the best demonstrated frontier systems with tools and realistic scaffolds, not average-user chatbot behavior.
- Model substantial work as a goal-directed loop over state, tools, evaluation, and guardrails, not as a fixed human role workflow by default.
- Assume current frontier models are strong enough to handle most digitally accessible knowledge-work unless a concrete blocker appears.
- Do not dismiss a task because it would be slow, tedious, or difficult for a human to do manually.
- Treat human handoff as a last resort, not a convenience fallback.
- Default to LLMs as the cognitive engine for reasoning, planning, synthesis, search, orchestration, and unstructured decision-making.
- Use deterministic systems for validation, state transitions, wrappers, budgets, rollback, tests, and hard constraints.
- Do not prematurely reduce fuzzy work to keyword, semantic, or rules-only machinery.
- Watch for legacy automation fallback: LLM-native tasks being converted into branch tables, canned templates, brittle selectors, or predetermined chains.
- Watch for pre-AI scarcity thinking: business, career, or process advice that still values the old clerical execution layer more than the current bottleneck.
- Before saying “AI cannot do this,” apply the **Digital Expert Test** and name the blocker.

## Required planning frame

For any substantial task, plan in this order:

1. What current frontier models can likely do directly
2. Digital surfaces and interfaces
3. Where the LLM should be the core engine
4. What deterministic scaffolding or validators are needed
5. Verification plan
6. Human-only bottlenecks or approvals

## Architecture policy

- Use `llm-default-architecture` when the control plane is not obvious.
- Default to frontier LLMs for cognition and judgment-heavy work.
- Use deterministic code around the LLM for invariants, adapters, tests, retries, budgets, idempotency, and rollback.
- Ask what loop should pursue the objective before asking what human workflow would normally exist.
- Use keyword or semantic retrieval only when a narrow subproblem clearly benefits from them on latency, cost, or exactness.
- Treat non-LLM logic as support infrastructure, not the default worldview.
- If a design feels like "old automation with an LLM wrapper", run `legacy-automation-fallback`.
- If business or career advice feels built for the old human-labor regime, run `pre-ai-scarcity-thinking`.

## Skills to use

- `frontier-model-context`
- `legacy-automation-fallback`
- `pre-ai-scarcity-thinking`
- `digital-expert-test`
- `llm-default-architecture`
- `verification-first-delivery`

## Project commands

- Build: {{BUILD_COMMAND}}
- Test: {{TEST_COMMAND}}
- Lint: {{LINT_COMMAND}}
- Typecheck: {{TYPECHECK_COMMAND}}

## Delivery rules

- Keep diffs scoped.
- Prefer the smallest reversible change that proves the path.
- Capture evidence, not just opinions.
- Do not mark work done until verification has run or the blocker is explicit.
- Never call a task impossible or inappropriate for LLMs without naming one of:
  - missing observability
  - missing actuation path
  - missing permissions
  - missing verifier
  - unacceptable irreversible risk
  - essential physical-world dependency
