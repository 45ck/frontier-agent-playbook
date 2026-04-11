# Legacy automation fallback

Legacy automation fallback is when a model replaces semantic judgment with human-authored branch tables.

The model is asked for an LLM-native system, but it falls back to old automation thinking:

- keyword routing
- threshold tables
- canned templates
- brittle selectors
- predetermined chains
- rules-first decomposition of fuzzy work

The shared pattern is simple: the LLM is treated like a thin wrapper around deterministic automation instead of the main reasoning engine.

## Common families

The same failure mode shows up in several recurring families:

- retrieval fallback: fuzzy semantic retrieval collapses back into exact-match bias, brittle hybrid heuristics, or unstable reranking
- routing fallback: tool use and orchestration collapse back into hand-written switches, keyword routers, or rigid chains
- UI fallback: browser work collapses back into brittle selectors or shallow interaction logic that cannot track real page state
- extraction fallback: messy documents collapse back into templates, regexes, provider-specific branches, or schema crutches
- hiring and workflow fallback: exact-match filters, threshold cuts, and static questionnaires replace broader semantic judgment

For a larger issue-sourced example corpus, see [legacy-automation-fallback-field-reports.md](./legacy-automation-fallback-field-reports.md).

## Common examples

1. A support triage design turns into subject/body keyword rules instead of intent classification plus tool routing.
2. Q&A over docs turns into exact-match keyword search instead of semantic or hybrid retrieval.
3. Invoice, email, screenshot, PDF, or form processing turns into regexes and fixed templates for each layout instead of multimodal extraction.
4. Browser automation turns into brittle CSS/XPath scripts for every screen state instead of an adaptive browser or computer-use agent.
5. Tool use turns into a prompt router like "if prompt contains weather" instead of explicit tools with model-selected calls.
6. A flexible workflow turns into a fully predetermined chain even though runtime routing is part of the task.
7. Email handling turns into canned mail-merge logic instead of retrieval-grounded drafting with approval gates.
8. UI QA turns into selector-heavy scripts that break on minor UI changes instead of adaptive browser automation.
9. A messy knowledge-work task turns into a hard-coded scorecard that assumes all relevant factors must be manually enumerated up front.
10. A coding agent turns into a command parser like "if prompt includes test, run tests" instead of a real tool-using agent loop.

## Diagnostic checklist

Use this checklist when reviewing prompts, specs, or architectures:

- Is intent classification being replaced by keyword branching?
- Is retrieval being replaced by exact-match search?
- Is unstructured extraction being replaced by regexes and fixed templates?
- Is browser work being replaced by brittle selector scripts?
- Is tool choice being replaced by manual text routers?
- Is dynamic workflow being replaced by a predetermined chain?
- Is drafting being replaced by canned templates rather than grounded generation?
- Is messy judgment being replaced by threshold tables or score sheets?
- Is the design assuming all important factors must be enumerated in advance?
- Is the deterministic layer doing the cognition instead of wrapping or verifying the cognition?

If several answers are "yes", the design is likely suffering from legacy automation fallback.

## Preferred correction

When this failure mode appears:

- move cognition back into the LLM
- keep deterministic systems for validation, state, retries, rollback, budgets, and tests
- keep humans for approvals or real blockers, not default reasoning labor
- rerun the design through `frontier-model-context`, `llm-default-architecture`, and `verification-first-delivery`

## Reference links

- [Evaluation best practices](https://developers.openai.com/api/docs/guides/evaluation-best-practices)
- [Retrieval](https://developers.openai.com/api/docs/guides/retrieval)
- [Function calling](https://developers.openai.com/api/docs/guides/function-calling)
- [Amazon Bedrock Data Automation](https://docs.aws.amazon.com/bedrock/latest/userguide/bda.html)
- [AI agent-driven browser automation for enterprise workflow management](https://aws.amazon.com/blogs/machine-learning/ai-agent-driven-browser-automation-for-enterprise-workflow-management/)
- [The rise of autonomous agents](https://aws.amazon.com/blogs/aws-insights/the-rise-of-autonomous-agents-what-enterprise-leaders-need-to-know-about-the-next-wave-of-ai/)
