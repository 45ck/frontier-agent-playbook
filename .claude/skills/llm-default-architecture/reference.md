# Reference

Architecture rule of thumb:

- LLM-first: most fuzzy, judgment-heavy, exploratory, or knowledge-intensive work
- Deterministic support: validation, state, retries, rollback, budgets, and hard constraints
- Pure deterministic: only when the problem is truly narrow, fixed, and simpler without an LLM core

Agentic framing:

- ask what loop should pursue the objective
- define goal, state, tools, policy, evaluation, and guardrails
- only fall back to a rigid workflow when the path is actually well-defined
