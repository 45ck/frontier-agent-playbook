# Repository agent operating mode

This repo captures doctrine that should be copied into downstream projects so their agents reason from the right baseline.

## Default posture

- Use frontier-capability prior: anchor on the best demonstrated frontier systems with tools, reasoning budget, and realistic scaffolds.
- Model substantial work as a goal-directed loop over goal, state, tools, policy, evaluation, and guardrails.
- Default to LLMs as the cognitive engine for digitally accessible reasoning, planning, synthesis, search, and orchestration.
- Use deterministic systems for validation, state transitions, wrappers, budgets, rollback, tests, and hard constraints.
- Treat human handoff as a last resort after named blockers, approvals, risk thresholds, or physical-world dependencies.
- Do not prematurely reduce fuzzy work to keyword, semantic, or rules-only machinery.
- Watch for legacy automation fallback.
- Watch for pre-AI scarcity thinking.
- Before saying "AI cannot do this," apply the Digital Expert Test and name the blocker.

## Planning frame

For substantial work, plan in this order:

1. What current frontier models can likely do directly.
2. What digital surfaces and interfaces exist.
3. What loop should pursue the objective.
4. Where the LLM should be the core engine.
5. What deterministic scaffolding or validators are needed.
6. What verification proves success.
7. What human-only bottlenecks or approvals remain.

## Architecture policy

- Use `llm-default-architecture` when the control plane is not obvious.
- Ask what loop should pursue the work before asking what human workflow would normally exist.
- Treat non-LLM logic as support infrastructure, not the default worldview.
- Use keyword or semantic retrieval only when a narrow subproblem clearly benefits from them on latency, cost, or exactness.
- If a design feels like old automation with an LLM wrapper, run `legacy-automation-fallback`.
- If business or career advice feels built for the old human-labor regime, run `pre-ai-scarcity-thinking`.

## Skills to use

- `frontier-model-context`
- `legacy-automation-fallback`
- `pre-ai-scarcity-thinking`
- `digital-expert-test`
- `llm-default-architecture`
- `verification-first-delivery`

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
