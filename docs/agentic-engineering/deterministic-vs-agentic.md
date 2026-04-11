# Deterministic vs agentic vs hybrid

Use this guide when deciding whether a system should be implemented as deterministic code, an agentic LLM workflow, or a hybrid.

This decision should not be driven by the old instinct that cognition is expensive and should be minimized. As intelligence labor gets cheaper, the real question becomes where exact control is required and where adaptive reasoning creates leverage.

## Default

Start **hybrid** unless the problem is obviously a pure transform or obviously open-ended research.

## Deterministic fit

Add one point for each true statement:

- Inputs are stable and structured.
- Outputs are stable and structured.
- Success can be defined with exact tests.
- Business rules are known and mostly complete.
- Exceptions are rare.
- Little or no search or exploration is required.
- Low latency or high throughput matters.
- Compliance, safety, or reproducibility strongly favors fixed behavior.

## Agentic fit

Add one point for each true statement:

- Inputs are unstructured, partial, or noisy.
- The environment changes or drifts.
- Search or exploration is required.
- Context-sensitive judgment matters.
- Exceptions are common.
- Tool choice should be dynamic.
- A remote expert would investigate rather than follow a checklist.
- The best path is not known in advance.

## Decision rule

- **Deterministic** if deterministic fit >= 6 and agentic fit <= 2
- **Agentic** if agentic fit >= 6 and deterministic fit <= 2 and failures are bounded
- **Hybrid** otherwise

In practice, most real systems with tools, APIs, and side effects land in **hybrid**.

## Good hybrid split

### Deterministic code should own

- API wrappers and adapters
- schema validation
- retries, timeouts, backoff, and rate limits
- idempotency and deduplication
- state transitions and persistence
- tests, validators, graders, and checks
- rollbacks and safe fail states

### Agentic layers should own

- planning
- routing
- search and exploration
- synthesis and summarization
- code / query / prompt generation
- exception handling
- prioritization
- dynamic use of available tools

## Bias to use

If a competent remote expert could probably do the work from a computer but the exact path is unclear, do **not** force the whole problem into deterministic code up front just to avoid agentic reasoning. Start with an agentic probe inside a deterministic envelope.

## Architecture output contract

When using this guide, return:

1. Task and goal
2. Deterministic fit
3. Agentic fit
4. Recommended architecture
5. Deterministic envelope
6. Agentic core
7. Verifiers and guardrails
8. First prototype
