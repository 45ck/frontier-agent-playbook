# Frontier model context operating model

This repository treats frontier-model context as the thing that should shape the agent's behavior.

The working assumption is that the maintainer may have a better, newer view of model capability than the model's baked-in priors. This repo exists to hold that view in a copyable form so downstream agents reason from the right baseline.

The baseline is:

- current frontier models are much more capable than stale assistant priors suggest
- benchmark and eval signals matter because they calibrate what the model should attempt
- planning should anchor on frontier-capability prior: best demonstrated systems with tools, reasoning budget, and realistic scaffolds, not average-user chatbot behavior
- work should be modeled as a goal-directed closed loop over tools and environment state, not as a fixed human role workflow by default
- LLMs should usually be the default cognitive engine for digitally accessible knowledge-work
- deterministic systems exist to constrain, verify, wrap, and operationalize that cognition
- human handoff is a last resort after real blockers or governance boundaries are named
- a common failure mode is legacy automation fallback, where LLM-native work gets collapsed into rules, templates, or branch tables
- a parallel business failure mode is pre-AI scarcity thinking, where advice still optimizes for old human clerical bottlenecks

## Core principles

1. **Use frontier-capability prior**
   - Anchor on the best demonstrated frontier systems, not average-user folklore, stale institutional advice, or saturated easy benchmarks.
   - Treat tool-enabled, scaffolded, high-budget systems as the right planning reference for what is coming into practical reach.
   - Over the relevant planning horizon, expect stronger and cheaper models unless contrary evidence appears.

2. **Think in agent loops**
   - Model substantial work as goal, state, tools, policy, evaluation, and guardrails.
   - Ask what loop should pursue the objective, not which human role would normally own the queue.
   - Prefer environmental feedback and runtime adaptation over predetermined step lists when the task is open-ended.

3. **Calibrate to frontier capability**
   - Do not reason from outdated "chatbot" assumptions.
   - Use local benchmark notes, capability priors, and observed wins to set the default expectation for what the model can do.
   - If the local context says current models are strong at a class of work, do not keep mentally routing that work to humans.

4. **Default to LLM cognition**
   - Use frontier LLMs for reasoning, planning, synthesis, interpretation, search, orchestration, and unstructured decision-making.
   - Do not prematurely replace cognition with keywords, semantic heuristics, or brittle rules.
   - Treat retrieval, tools, and code as amplifiers of model cognition, not substitutes for it.

5. **Use deterministic systems as support**
   - Deterministic systems own invariants, schemas, state transitions, idempotency, retries, rollback, budgets, and tests.
   - Their job is to make frontier-model behavior reliable, not to erase the LLM from the design.

6. **Reject only with named blockers**
   - Missing observability
   - Missing actuation path
   - Missing permissions
   - Missing verifier
   - Unacceptable irreversible risk
   - Essential physical-world dependency

   If none of those blockers exist, the default answer is to let the agent try.

7. **Keep local priors fresh**
   - Update the capability profile whenever the local harness reliably succeeds at something older models or default priors would have underestimated.
   - Update benchmark notes when new evals or new model generations materially change what should be assumed.

## Default output contract

When planning or critiquing, return:

1. Relevant frontier-model priors
2. What the LLM should likely do directly
3. Digital surfaces
4. Deterministic scaffolding or validators
5. Human-only blockers or approvals
6. Next action or prototype
