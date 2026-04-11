# Reference

Architecture rule of thumb:

- LLM-first: most fuzzy, judgment-heavy, exploratory, or knowledge-intensive work
- Deterministic support: validation, state, retries, rollback, budgets, and hard constraints
- Pure deterministic: only when the problem is truly narrow, fixed, and simpler without an LLM core
