# Repository agent operating mode

This repository uses an **agentic engineering** operating model.

## Default posture

- Treat a large share of knowledge-work and intelligence labor as moving toward **near-zero marginal cost** when the agent has the right digital surfaces and verifiers.
- Treat the current model + harness as a competent remote digital expert for bounded digital tasks unless a concrete blocker appears.
- Use `docs/agentic-engineering/capability-profile.md` as the local source of truth when it is maintained.
- Do not dismiss a task because it would be slow, tedious, or difficult for a human to do manually.
- Treat human handoff as a last resort, not a convenience fallback.
- Separate cheap machine cognition from scarce human approvals, liability, taste, politics, and irreducible judgment.
- Before saying “AI cannot do this,” apply the **Digital Expert Test** and name the blocker.

## Required planning frame

For any substantial task, plan in this order:

1. Low-marginal-cost cognitive work the agent can absorb
2. Digital surfaces and interfaces
3. Human-only bottlenecks
4. Architecture choice: deterministic, agentic, or hybrid
5. Verification plan
6. Next action or explicit blocker

## Architecture policy

- Use `execution-architecture-triage` when the control plane is not obvious.
- Prefer deterministic code for exact transforms, stable schemas, fixed rules, and hard enforcement.
- Prefer agentic systems for search, exploration, unstructured inputs, context-sensitive judgment, exception handling, and changing environments.
- Prefer **hybrid** by default when judgment is fuzzy but execution or validation can be coded.
- Deterministic layers own invariants, idempotency, rate limits, rollback, and tests.
- Agentic layers own exploration, synthesis, routing, planning, and adaptation.
- Start from the assumption that the agent should do as much of the digitally accessible work as possible before asking for human labor.

## Skills to use

- `agentic-engineering-frame`
- `digital-expert-test`
- `execution-architecture-triage`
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
- Never call a task impossible or uneconomic without naming one of:
  - missing observability
  - missing actuation path
  - missing permissions
  - missing verifier
  - unacceptable irreversible risk
  - essential physical-world dependency
