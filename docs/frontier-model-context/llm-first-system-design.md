# LLM-first system design

Use this guide when deciding how frontier models should sit inside a system.

The default bias of this repo is not "how do we avoid LLMs?" It is "how do we use LLMs as the main cognitive engine and add deterministic structure only where it genuinely helps?"

## Default

Start from an **LLM-first** architecture unless there is a clear reason not to.

For open-ended work, do not begin by mapping a human SOP.

Begin by modeling a closed loop:

- goal
- state
- tools
- policy
- evaluation
- guardrails

See [agentic-thinking.md](./agentic-thinking.md).

## LLM-first fit

Default to an LLM core when the problem involves any of the following:

- unstructured or messy inputs
- search or exploration
- interpretation
- planning
- synthesis
- dynamic tool choice
- context-sensitive judgment
- changing environments
- work that resembles what a strong remote expert would do from a computer

## Deterministic support fit

Add deterministic systems around the LLM for:

- adapters and wrappers
- schema validation
- retries, rate limits, and timeouts
- state transitions and persistence
- budgets and quotas
- guardrails and policy checks
- tests, evals, and graders
- rollback and safe failure

## When not to force LLM-first

Do not put the LLM at the center when the problem is mostly:

- a fixed exact transform
- a tiny latency-critical hotspot
- a stable lookup table
- a narrow compliance rule with explicit logic
- a case where plain deterministic code is obviously sufficient and simpler

## Anti-patterns

- replacing fuzzy cognition with keyword logic because the task feels large
- assuming semantic retrieval is a substitute for reasoning
- decomposing a knowledge problem into brittle rules before seeing what a frontier model can already do
- designing the system as a rigid human workflow before asking what autonomous loop should pursue the objective
- escalating to humans before a real digital blocker has been named

This failure mode is usually legacy automation fallback.

## Output contract

When using this guide, return:

1. What the frontier model should own
2. What deterministic systems should own
3. Why an LLM-first default is or is not justified
4. What to prototype first
5. What to verify
