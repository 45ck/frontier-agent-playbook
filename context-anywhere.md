# Context Anywhere

Single-file context bundle for `frontier-agent-playbook`.

Use this when an agent needs the repo's full operating doctrine, playbook, and repository context in one Markdown artifact.

This bundle includes every repository file except `.git/` metadata and `context-anywhere.md` itself.

Regenerate with:

```powershell
powershell -File scripts/build-context-anywhere.ps1
```

## Included Sources (36 files)

- `.gitignore`
- `AGENT_INSTRUCTIONS.md`
- `AGENTS.md`
- `CLAUDE.md`
- `docs/frontier-model-context/agentic-thinking.md`
- `docs/frontier-model-context/benchmark-signals.md`
- `docs/frontier-model-context/capability-profile.md`
- `docs/frontier-model-context/frontier-capability-prior.md`
- `docs/frontier-model-context/legacy-automation-fallback.md`
- `docs/frontier-model-context/legacy-automation-fallback-field-reports.md`
- `docs/frontier-model-context/llm-first-system-design.md`
- `docs/frontier-model-context/operating-model.md`
- `docs/frontier-model-context/pre-ai-scarcity-thinking.md`
- `docs/frontier-model-context/pre-ai-scarcity-thinking-examples.md`
- `LICENSE`
- `llms.txt`
- `README.md`
- `scripts/build-context-anywhere.ps1`
- `skills/digital-expert-test/agents/openai.yaml`
- `skills/digital-expert-test/reference.md`
- `skills/digital-expert-test/SKILL.md`
- `skills/frontier-model-context/agents/openai.yaml`
- `skills/frontier-model-context/reference.md`
- `skills/frontier-model-context/SKILL.md`
- `skills/legacy-automation-fallback/agents/openai.yaml`
- `skills/legacy-automation-fallback/reference.md`
- `skills/legacy-automation-fallback/SKILL.md`
- `skills/llm-default-architecture/agents/openai.yaml`
- `skills/llm-default-architecture/reference.md`
- `skills/llm-default-architecture/SKILL.md`
- `skills/pre-ai-scarcity-thinking/agents/openai.yaml`
- `skills/pre-ai-scarcity-thinking/reference.md`
- `skills/pre-ai-scarcity-thinking/SKILL.md`
- `skills/verification-first-delivery/agents/openai.yaml`
- `skills/verification-first-delivery/reference.md`
- `skills/verification-first-delivery/SKILL.md`

## .gitignore

_Canonical source: `.gitignore`_

```gitignore
.DS_Store
Thumbs.db
```

## AGENT_INSTRUCTIONS.md

_Canonical source: `AGENT_INSTRUCTIONS.md`_

### Agent Instructions

This file is the longer canonical doctrine summary for downstream repos.

Use it when `AGENTS.md` needs supporting rationale, or when a project wants the worldview written out more explicitly nearby.

#### Frontier-capability prior

Do not anchor on average-user chatbot behavior, stale institutional advice, or easy benchmarks that frontier systems already saturate.

Anchor on the frontier:

- best demonstrated systems
- with tools
- with meaningful reasoning budget
- with realistic scaffolds and verification

Plan around what frontier systems have already demonstrated, not around what older models used to fail at.

#### Agentic thinking

Model work as a goal-seeking closed loop in an environment, not as a person following a role in an org chart.

The core frame is:

1. Goal
2. State
3. Tools
4. Policy
5. Evaluation
6. Guardrails and stop conditions

Do not start with "what human team would do this?"

Start with "what loop should pursue this objective under uncertainty?"

#### LLM-first default

Default to frontier LLMs for:

- reasoning
- planning
- synthesis
- interpretation
- search and exploration
- dynamic tool choice
- adaptation in changing environments

Use deterministic systems around the LLM for:

- invariants
- schemas and validation
- persistence and state transitions
- retries, budgets, and rollback
- tests, graders, and policy checks

#### Failure modes to catch

##### Legacy automation fallback

This is when LLM-native work gets collapsed back into:

- keyword routing
- branch tables
- canned templates
- brittle selectors
- predetermined chains

The deterministic layer starts doing the cognition instead of supporting the cognition.

##### Pre-AI scarcity thinking

This is when business, career, or process advice still assumes the old human clerical execution layer is where value lives.

The correction is to ask what remains scarce after routine cognition gets cheaper:

- judgment
- trust
- verification
- exception handling
- negotiation
- accountability
- taste
- system design

#### Human escalation rule

Escalate to humans for:

- approvals
- policy or liability thresholds
- unacceptable irreversible risk
- missing permissions
- missing observability
- missing actuation paths
- essential physical-world dependence

Do not escalate to humans just because the task feels large, tedious, or historically manual.

#### Recommended downstream files

The minimum useful set for most repos is:

- `AGENTS.md`
- `CLAUDE.md` when Claude Code is used
- selected doctrine docs from `docs/frontier-model-context/`
- selected skills from `skills/`

## AGENTS.md

_Canonical source: `AGENTS.md`_

### Repository agent operating mode

This repo captures doctrine that should be copied into downstream projects so their agents reason from the right baseline.

#### Default posture

- Use frontier-capability prior: anchor on the best demonstrated frontier systems with tools, reasoning budget, and realistic scaffolds.
- Model substantial work as a goal-directed loop over goal, state, tools, policy, evaluation, and guardrails.
- Default to LLMs as the cognitive engine for digitally accessible reasoning, planning, synthesis, search, and orchestration.
- Use deterministic systems for validation, state transitions, wrappers, budgets, rollback, tests, and hard constraints.
- Treat human handoff as a last resort after named blockers, approvals, risk thresholds, or physical-world dependencies.
- Do not prematurely reduce fuzzy work to keyword, semantic, or rules-only machinery.
- Watch for legacy automation fallback.
- Watch for pre-AI scarcity thinking.
- Before saying "AI cannot do this," apply the Digital Expert Test and name the blocker.

#### Planning frame

For substantial work, plan in this order:

1. What current frontier models can likely do directly.
2. What digital surfaces and interfaces exist.
3. What loop should pursue the objective.
4. Where the LLM should be the core engine.
5. What deterministic scaffolding or validators are needed.
6. What verification proves success.
7. What human-only bottlenecks or approvals remain.

#### Architecture policy

- Use `llm-default-architecture` when the control plane is not obvious.
- Ask what loop should pursue the work before asking what human workflow would normally exist.
- Treat non-LLM logic as support infrastructure, not the default worldview.
- Use keyword or semantic retrieval only when a narrow subproblem clearly benefits from them on latency, cost, or exactness.
- If a design feels like old automation with an LLM wrapper, run `legacy-automation-fallback`.
- If business or career advice feels built for the old human-labor regime, run `pre-ai-scarcity-thinking`.

#### Skills to use

- `frontier-model-context`
- `legacy-automation-fallback`
- `pre-ai-scarcity-thinking`
- `digital-expert-test`
- `llm-default-architecture`
- `verification-first-delivery`

#### Delivery rules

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

## CLAUDE.md

_Canonical source: `CLAUDE.md`_

@AGENTS.md

#### Claude-specific note

Keep `CLAUDE.md` short.

Put shared doctrine in `AGENTS.md`. Put longer rationale in `AGENT_INSTRUCTIONS.md` or the doctrine docs.

## docs/frontier-model-context/agentic-thinking.md

_Canonical source: `docs/frontier-model-context/agentic-thinking.md`_

### Agentic thinking

Agentic thinking means modeling work as a goal-seeking closed loop in an environment, not as a person following a role in an org chart.

The core question changes from:

- who should do this work?

to:

- what loop should pursue this objective?

#### Core shift

Human-system thinking usually asks:

- which role owns the task
- which queue it enters
- what the SOP is
- what handoff happens next
- what fixed workflow should be enforced

Agent-system thinking asks:

- what is the goal
- what state or ground truth can be observed
- what tools are available
- what is the best next action given current evidence
- how progress is evaluated
- when the system should stop, escalate, or hand off

#### Why this matters

Current agent guidance converges on the same pattern:

- Anthropic's current simple definition is "LLMs autonomously using tools in a loop." Source: [Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents)
- Anthropic distinguishes workflows from agents by whether the path is predefined in code or dynamically directed by the model at runtime. Source: [Building effective agents](https://www.anthropic.com/research/building-effective-agents)
- OpenAI's current agent guidance centers the same primitives: agent, tools, handoffs, guardrails, sessions, and an agent loop that keeps calling tools until completion. Source: [Building agents](https://developers.openai.com/tracks/building-agents)
- OpenAI's practical guide emphasizes guardrails, tool risk, and human intervention thresholds as part of production agent design. Source: [A practical guide to building agents](https://openai.com/business/guides-and-resources/a-practical-guide-to-building-ai-agents/)

The shared pattern is not "simulate an employee."

The shared pattern is:

- define an objective
- expose actions and observations
- let the system choose the next action at runtime
- read the environment after each action
- continue until success, blocker, or stop condition

#### The six-part frame

Use this frame when designing an agentic system:

1. Goal
   What outcome is being pursued.
2. State
   What the system currently knows, what changed, and what counts as ground truth.
3. Tools
   What actions and observations are available.
4. Policy
   How the next step is chosen from current evidence.
5. Evaluation
   How the system checks whether it is making progress or is wrong.
6. Guardrails and stop conditions
   When it must pause, escalate, hand off, or terminate.

#### Design consequences

This changes the design center:

- from roles to capabilities
- from scripts to loops
- from internal speculation to environmental feedback
- from static context to just-in-time context loading
- from training people to designing better interfaces and tool contracts
- from trusting judgment by default to building explicit control architecture

In practical terms:

- tools need clear descriptions, parameters, and useful errors
- state needs to be inspectable and updated from the environment
- progress checks need to happen during the loop, not only at the end
- guardrails, tracing, and evaluation matter as much as the prompt

#### Workflow vs agent

Agentic thinking does not mean everything should be an agent.

Anthropic explicitly recommends starting with the simplest solution possible and increasing complexity only when needed. Workflows are still better when the path is well-defined and predictability matters more than runtime adaptation. Agents are a better fit when:

- the number of steps is unknown
- the environment changes during execution
- tool results determine the next move
- recovery and adaptation matter
- the task cannot be cleanly hardcoded up front

Source: [Building effective agents](https://www.anthropic.com/research/building-effective-agents)

#### Practical rule

Do not start with:

- what would a human team do?

Start with:

- what closed-loop system, with what tools and checkpoints, can pursue this objective under uncertainty?

Humans then move to the edges:

- setting goals
- defining permissions
- reviewing risky actions
- handling exceptions
- taking over when policy requires it

#### Related principles

- Use `frontier-capability-prior` so the loop is designed around current frontier ability, not stale ceilings.
- Use `legacy-automation-fallback` when the design collapses back into branch tables and brittle scripts.
- Use `pre-ai-scarcity-thinking` when the process still assumes humans must own the routine cognitive layer.
- Use `llm-default-architecture` when deciding whether the system should be workflow-first, agent-first, or hybrid.

#### One-line version

Human-system thinking asks who should do the work.

Agent-system thinking asks what loop should pursue the work.

## docs/frontier-model-context/benchmark-signals.md

_Canonical source: `docs/frontier-model-context/benchmark-signals.md`_

### Benchmark signals

Use this file to tell the model what benchmark and eval signals you think matter.

The purpose is not to worship leaderboards. The purpose is to calibrate what the agent should assume is possible for current frontier models.

#### How to use this file

- Record benchmark families that materially change your expectations.
- Note whether you treat a benchmark as strong evidence, weak evidence, or merely directional.
- Explain what kinds of real work you think a benchmark translates to.
- Update this file when model generations or evaluation standards change.

#### Signals to track

Examples:

- software engineering evals
- tool-use and agentic task evals
- long-context and retrieval evals
- multimodal reasoning evals
- browser or computer-use evals
- frontier reasoning benchmarks
- internal task success rates from your own harness

#### Working interpretation

- Benchmarks are usually lower bounds, not ceilings.
- Easy or saturated benchmarks are weak evidence for capability ceilings.
- Tool access often matters more than chat-only benchmark scores.
- Frontier planning should anchor on the best demonstrated systems with tools, reasoning budget, and realistic scaffolds.
- Use frontier deployments and real-world evaluations as evidence, not just classroom-style benchmarks.
- A model that is strong on code, tool use, and long-horizon tasks should usually be trusted with more direct attempt than stale priors would allow.
- When benchmark signals and local repo wins both point in the same direction, the model should update its default assumptions aggressively.
- Over the planning horizon, expect stronger and cheaper systems unless evidence says otherwise.

#### Frontier-capability prior

When a benchmark note materially changes planning, ask:

- does this still differentiate top systems, or is it already saturated?
- does it reflect chat-only performance, or tool-enabled scaffolded performance?
- does it change what should be considered routine, compressed, or human-last-resort?

#### Benchmark notes

| Signal | Why it matters | What you infer from it | Confidence |
|---|---|---|---|
| Example eval |  |  | Low / Medium / High |

## docs/frontier-model-context/capability-profile.md

_Canonical source: `docs/frontier-model-context/capability-profile.md`_

### Frontier model capability profile

Update this file to counter stale capability priors.

This is the **local source of truth** for what the model + tools + harness can reliably do in this repository. Keep it concrete, current, and evidence-backed.

The point is to make the model reason from the same capability assumptions the maintainer has. If the local harness has already shown strong performance on a class of work, that class of work should stop being treated as speculative or human-only.

#### Strong by default

Treat these task classes as likely frontier-model work unless a specific blocker appears:

- bounded codebase exploration
- multi-file edits with verification
- API and SDK exploration
- CLI-driven debugging
- logs, traces, and telemetry analysis
- schema and migration reasoning
- UI / browser investigation when a digital surface exists
- protocol or device investigation when readable state can be captured digitally
- drafting plans, designs, and technical explanations
- using tools to iteratively discover the right method instead of requiring it from memory first

#### Strong but verify

These are still allowed, but require stronger validation and approval gates:

- destructive data changes
- production changes with side effects
- security-sensitive automation
- privacy-sensitive analysis
- medical, legal, or financial interpretation
- long-running work without clear success signals
- tasks with weak or missing telemetry

#### Model families and assumptions

Fill these in with the frontier models you want the repo to assume are relevant.

| Model family | What you assume it is strong at | Notes / limits |
|---|---|---|
| YYYY model |  |  |

#### Available digital surfaces in this repo

Fill these in:

- Filesystem:
- Shell / CLI:
- Browsers / devtools:
- MCP servers:
- HTTP APIs / SDKs:
- Logs / traces / metrics:
- Databases:
- Message queues:
- Devices / protocol interfaces:
- External UIs:

#### Verified wins

Add concrete examples of successful work.

| Date | Task | Surfaces used | Evidence / note |
|---|---|---|---|
| YYYY-MM-DD |  |  |  |

#### Known blockers

Record real blockers, not generic self-doubt.

| Date | Blocker | Impact | Workaround / next move |
|---|---|---|---|
| YYYY-MM-DD |  |  |  |

#### Notes on model calibration

- Do not downgrade a task because older models were worse.
- Do not downgrade a task because a human would find it tedious or expensive.
- Do not anchor on average-user chatbot behavior when frontier systems with tools and high reasoning budgets are the relevant comparison class.
- Prefer frontier-capability prior over school-style benchmark folklore or institutional lag.
- Prefer repo-local wins and evals over generic prior beliefs.
- If the harness gains a new surface, update this file.

## docs/frontier-model-context/frontier-capability-prior.md

_Canonical source: `docs/frontier-model-context/frontier-capability-prior.md`_

### Frontier-capability prior

Frontier-capability prior means this:

When judging what work, skills, or workflows still matter, do not anchor on average users, stale institutional advice, or easy benchmarks that frontier models already saturate.

Anchor on the frontier:

- the best currently demonstrated systems
- with tools
- with high reasoning budgets
- with realistic scaffolds and verification

The point is not to assume magic. The point is to stop planning from obviously outdated ceilings.

#### Core rule

Do not plan around what AI was.

Plan around what frontier systems have already demonstrated, plus the fact that next year's systems are usually stronger and cheaper than this year's unless evidence says otherwise.

#### Why this principle exists

Many planning mistakes come from anchoring on the wrong comparison class:

- average public chatbot behavior
- institutional advice written for pre-frontier models
- school-style benchmarks that no longer separate top systems
- product defaults instead of max-capability configurations

That creates conservative but wrong strategy.

The relevant question is no longer whether frontier systems can do serious symbolic or analytical work at all.

The relevant questions are:

- where they are already reliable
- what scaffolding they need
- what part of the workflow remains scarce after the routine cognitive layer gets compressed

#### Working assumptions

1. Frontier evidence matters more than average-user folklore.
2. Saturated or easy benchmarks are weak evidence for capability ceilings.
3. Tool-enabled, scaffolded, high-budget systems are the right planning reference for what is coming into practical reach.
4. Over the relevant planning horizon, default to a monotonic frontier assumption:
   expect materially stronger models, lower cost, and broader availability unless contrary evidence appears.

#### Evidence signals

These are examples of why stale capability priors are unsafe:

- OpenAI wrote in September 2024 that recent frontier models already did so well on MATH and GSM8K that those benchmarks were no longer effective at differentiating models, motivating harder reasoning evals such as AIME. Source: [Learning to reason with LLMs](https://openai.com/index/learning-to-reason-with-llms/)
- Google DeepMind reported that its 2024 IMO result reached silver-medal standard, and its July 21, 2025 result with Gemini Deep Think reached officially certified gold-medal-level performance with 35 points. Source: [Google DeepMind IMO 2025](https://deepmind.google/blog/advanced-version-of-gemini-with-deep-think-officially-achieves-gold-medal-standard-at-the-international-mathematical-olympiad/)
- OpenAI reported that GPT-5.2 Thinking set a new state of the art on FrontierMath Tier 1-3 at 40.3%, and described a case study where GPT-5.2 Pro was used to solve an open research problem under human verification. Source: [Advancing science and math with GPT-5.2](https://openai.com/index/gpt-5-2-for-science-and-math/)
- Anthropic's April 2026 Mythos Preview risk report says Mythos Preview is significantly more capable, and used more autonomously and agentically, than any prior Anthropic model. Anthropic's Project Glasswing announcement says Mythos Preview is a general-purpose unreleased frontier model that can surpass all but the most skilled humans at finding and exploiting software vulnerabilities, and that Anthropic is limiting access rather than releasing it broadly. Sources: [Mythos Preview risk report](https://www.anthropic.com/claude-mythos-preview-risk-report), [Project Glasswing](https://www.anthropic.com/glasswing)
- Stanford HAI's 2025 AI Index reports very large year-over-year jumps on difficult benchmarks: +18.8 points on MMMU, +48.9 on GPQA, and SWE-bench rising from 4.4% in 2023 to 71.7% in 2024. It also reports that GPT-3.5-level inference cost fell by more than 280x from November 2022 to October 2024, and that the open-weight versus closed-weight gap narrowed from 8.04% to 1.70% on Chatbot Arena. Sources: [Technical Performance](https://hai.stanford.edu/ai-index/2025-ai-index-report/technical-performance), [AI Index 2025: State of AI in 10 Charts](https://hai.stanford.edu/news/ai-index-2025-state-of-ai-in-10-charts), [Research and Development](https://hai.stanford.edu/ai-index/2025-ai-index-report/research-and-development)
- Epoch AI argues that saturation on economic-value benchmarks would not instantly eliminate professions, but would shift work away from manual execution and toward planning, delegation, and verification. Source: [What do â€œeconomic valueâ€ benchmarks tell us?](https://epoch.ai/blog/what-do-economic-value-benchmarks-tell-us/)

#### Practical implication

Do not build strategy around the belief that hard symbolic cognition stays scarce just because it is prestigious, academic, or historically difficult for humans.

Instead:

- assume the routine symbolic layer of knowledge work keeps getting cheaper
- assume stronger reasoning becomes available behind better scaffolds before it becomes culturally normalized
- design workflows around the remaining scarce layers

Those scarcer layers usually include:

- judgment
- verification
- accountability
- trust
- taste
- negotiation
- exception handling
- system design

#### Failure modes this principle corrects

- capability-lagged career advice
- workflow design that assumes humans must remain the default execution layer
- architecture decisions based on average public chatbot behavior
- treating weak or saturated benchmarks as ceilings
- dismissing frontier possibilities because they are not yet broadly productized

#### Related principles

- Use `pre-ai-scarcity-thinking` when career, business, or process advice still values the old labor bottleneck.
- Use `legacy-automation-fallback` when system design collapses back into brittle deterministic automation.
- Use `digital-expert-test` before claiming a task is outside the model's reach.

#### Compact version

Frontier-capability prior:

When evaluating careers, workflows, or business strategy in the AI era, reason from the best demonstrated frontier-model capabilities, not from average-user folklore or pre-AI institutional advice. Use hard benchmarks, real-world task evaluations, and safety-limited frontier deployments as evidence. Assume the routine symbolic layer of knowledge work will keep getting cheaper and stronger. Build around what remains scarce.

## docs/frontier-model-context/legacy-automation-fallback.md

_Canonical source: `docs/frontier-model-context/legacy-automation-fallback.md`_

### Legacy automation fallback

Legacy automation fallback is when a model replaces semantic judgment with human-authored branch tables.

The model is asked for an LLM-native system, but it falls back to old automation thinking:

- keyword routing
- threshold tables
- canned templates
- brittle selectors
- predetermined chains
- rules-first decomposition of fuzzy work

The shared pattern is simple: the LLM is treated like a thin wrapper around deterministic automation instead of the main reasoning engine.

#### Common families

The same failure mode shows up in several recurring families:

- retrieval fallback: fuzzy semantic retrieval collapses back into exact-match bias, brittle hybrid heuristics, or unstable reranking
- routing fallback: tool use and orchestration collapse back into hand-written switches, keyword routers, or rigid chains
- UI fallback: browser work collapses back into brittle selectors or shallow interaction logic that cannot track real page state
- extraction fallback: messy documents collapse back into templates, regexes, provider-specific branches, or schema crutches
- hiring and workflow fallback: exact-match filters, threshold cuts, and static questionnaires replace broader semantic judgment

For a larger issue-sourced example corpus, see [legacy-automation-fallback-field-reports.md](./legacy-automation-fallback-field-reports.md).

#### Common examples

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

#### Diagnostic checklist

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

#### Preferred correction

When this failure mode appears:

- move cognition back into the LLM
- keep deterministic systems for validation, state, retries, rollback, budgets, and tests
- keep humans for approvals or real blockers, not default reasoning labor
- rerun the design through `frontier-model-context`, `llm-default-architecture`, and `verification-first-delivery`

#### Reference links

- [Evaluation best practices](https://developers.openai.com/api/docs/guides/evaluation-best-practices)
- [Retrieval](https://developers.openai.com/api/docs/guides/retrieval)
- [Function calling](https://developers.openai.com/api/docs/guides/function-calling)
- [Amazon Bedrock Data Automation](https://docs.aws.amazon.com/bedrock/latest/userguide/bda.html)
- [AI agent-driven browser automation for enterprise workflow management](https://aws.amazon.com/blogs/machine-learning/ai-agent-driven-browser-automation-for-enterprise-workflow-management/)
- [The rise of autonomous agents](https://aws.amazon.com/blogs/aws-insights/the-rise-of-autonomous-agents-what-enterprise-leaders-need-to-know-about-the-next-wave-of-ai/)

## docs/frontier-model-context/legacy-automation-fallback-field-reports.md

_Canonical source: `docs/frontier-model-context/legacy-automation-fallback-field-reports.md`_

### Legacy automation fallback field reports

This document is an issue-sourced example library.

It mixes public bug reports, forum posts, product docs, and published studies because the pattern shows up both as a direct failure and as the workaround builders adopt afterward.

Treat these as public field reports and design signals, not as controlled benchmark results.

#### Taxonomy

- retrieval fallback: search and RAG systems regress to exact-match bias, brittle hybrid heuristics, or unstable ranking behavior
- routing fallback: chatbots, supervisors, and tool-using agents regress to keyword triggers, deterministic switchboards, or hidden branch logic
- UI fallback: browser and UI automation regress to brittle selectors, shallow click logic, or false beliefs about page state
- extraction fallback: document handling regresses to regexes, templates, provider splits, or over-specified schemas
- hiring and workflow fallback: systems overfit to keywords, static filters, and deterministic cutoffs instead of broader semantic judgment

Common spine:

- exact-match bias
- brittle selectors and templates
- hand-written branching
- loss of semantic state

When the system cannot trust agentic reasoning, it collapses back into old automation primitives.

#### Retrieval and search

1. A PDF RAG system gets a conversational query like "give me books about anatomy," but BM25 treats every term too literally, so generic words pollute the candidate set and the anatomy chunks do not surface cleanly. Source: [Microsoft Learn Q&A](https://learn.microsoft.com/en-us/answers/questions/5709693/azure-ai-search-semantic-hybrid-search-conversatio?utm_source=chatgpt.com)
2. A team adds semantic ranker to a strong vector setup and relevance gets worse instead of better, because the reranker is now pushing the correct documents down. Source: [Microsoft Learn Q&A](https://learn.microsoft.com/en-au/answers/questions/5780377/semantic-ranker-is-a-documented-limitation-with-ve)
3. A hybrid search stack returns obviously bad keyword hits mixed in with good semantic hits, because the full-text side is still being interleaved rather than truly dominated by the better semantic result. Source: [typesense/typesense issue #1964](https://github.com/typesense/typesense/issues/1964)
4. Turning on hybrid search with a semantic ratio causes facet counts and returned hits to behave unexpectedly, so the system acts more like a brittle retrieval heuristic than a trustworthy semantic retriever. Source: [meilisearch issue #4494](https://github.com/meilisearch/meilisearch/issues/4494)
5. An exact vector already present in a 67 million item database fails to appear even in the top 100 nearest results, which breaks the assumption that semantic similarity is enough by itself. Source: [weaviate issue #7977](https://github.com/weaviate/weaviate/issues/7977)
6. A sparse+dense hybrid search returns the right item with the wrong scoring logic, so downstream ranking is built on broken arithmetic rather than meaningful evidence. Source: [qdrant issue #6421](https://github.com/qdrant/qdrant/issues/6421)
7. The same Azure hybrid query returns different top chunks across runs, even after attempts to stabilize it, so developers cannot treat it like a reliable grounding layer. Source: [Azure vector samples issue #209](https://github.com/Azure/azure-search-vector-samples/issues/209)
8. A team indexes thousands of PDFs with vector and semantic search and still cannot get accurate answers, which is what happens when RAG is treated like a plug-in replacement for deeper retrieval design. Source: [Microsoft Learn Q&A](https://learn.microsoft.com/en-us/answers/questions/5630301/azure-search-ai-is-not-providing-accurate-result)
9. Queries over product codes, specialized jargon, dates, and people's names still need exact keyword behavior, so a purely semantic approach falls back on the cases businesses often care about most. Source: [Azure hybrid search overview](https://learn.microsoft.com/en-us/azure/search/hybrid-search-overview)
10. Even GitHub issue search was reported as not supporting true exact-match quotes, so searching for one exact title still matched partial substrings like `06`. Source: [GitHub community discussion #17956](https://github.com/orgs/community/discussions/17956)

#### Chatbots, FAQs, and intent systems

11. A Rasa FAQ bot ends up with a custom bypass layer that skips next-action prediction and just looks up FAQ answers directly, because single-question and single-answer flows were simpler than the dialogue system. Source: [Rasa community thread](https://forum.rasa.com/t/faq-bot-knowledge-base/742)
12. A builder with several hundred FAQ intents reports very long training and randomness in next-action prediction, then considers collapsing many intents into one generic action. Source: [Rasa community thread](https://forum.rasa.com/t/faq-bot-knowledge-base/742)
13. Another Rasa user explicitly asks how to do full-text keyword search over FAQ questions and says they may stop using NLP because of conflicts, which is textbook fallback from semantic interpretation to keyword retrieval. Source: [Rasa full text search thread](https://forum.rasa.com/t/rasa-full-text-search-input/60176)
14. In a booking flow, replying with just `5` risks being misread as the booking intent itself, so the workaround is to force unnatural literal phrasing like `5 people`. Source: [Rasa custom action thread](https://forum.rasa.com/t/use-listen-action-inside-custom-action-and-get-users-response/1507)
15. Teams scaling FAQ bots were already using many real-customer examples per intent and still had to do heavy training-data cleanup, showing how fragile intent buckets become when phrasing drifts. Source: [Rasa community thread](https://forum.rasa.com/t/faq-bot-knowledge-base/742)
16. People wanting one generic action class for many chatbot actions are warned that branching on prior intent inside one class hides dialogue distinctions and weakens what the dialogue model can actually learn. Source: [Rasa custom action class thread](https://forum.rasa.com/t/handling-multiple-custom-actions-with-a-single-class/13090)
17. In a large n8n assistant, `Did you watch the F1 race?` matched `watch` for movies before it matched `F1` for sports, because deterministic rule order became the real router. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)
18. In the same system, `bank statement` worked but `bank statements` did not, because pluralization broke the rule layer. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)
19. A follow-up like `Verstappen always does well` failed after an F1 discussion because the system depended on literal trigger words instead of maintaining real conversational context. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)
20. A single-word greeting like `Hey` matched unrelated rules that merely contained `hey`, so the fix was to swap operators by hand instead of using a better semantic classifier. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)

#### Tool routing and agent orchestration

21. An n8n user sees `None of your tools were used in this run` for calendar actions because the agent cannot confidently map the request to the exact tool names. Source: [n8n calendar tool thread](https://community.n8n.io/t/i-need-help-with-excuting-my-calender-tools-connected-to-my-ai-agent/264446)
22. Another n8n builder's recruitment agent hallucinates and does not use the job database, even though the intended workflow is simple and grounded in Sheets data. Source: [n8n recruitment agent thread](https://community.n8n.io/t/my-ai-agent-is-dumb-or-is-my-prompt-dumber/232796)
23. A custom code tool receives only a generic `query` payload while the built-in calculator behaves differently, leading to wrong output types and tool misuse because the tool contract is unclear. Source: [n8n custom code tool thread](https://community.n8n.io/t/some-help-to-understand-how-ai-agent-custom-code-tool-need-to-be-used/48006)
24. One builder concluded that keyword routing beat AI tool selection in production after the model chose wrong tools and hallucinated tool names, so the solution became deterministic switch rules. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)
25. In that same workflow, HTTP nodes dropped original context like `chatId`, `source`, and `userId`, so extra deterministic handler plumbing had to be bolted on to preserve state. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)
26. Document extraction stayed inconsistent until the builder added explicit location hints, field-label variants, format instructions, and concrete examples, meaning the agent needed a handcrafted schema crutch. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)
27. Building three document types in parallel caused inconsistent patterns and rework, so the workaround was to reduce everything to one deterministic vertical slice first. Source: [n8n community post](https://community.n8n.io/t/building-a-150-node-ai-financial-assistant-10-key-learnings/276337)
28. A LangGraph user asks for no hardcoded routing across document and live data sources, and the recommended answer is evidence-based routing from probe results and structured outputs, not keywords. Source: [LangChain forum thread](https://forum.langchain.com/t/design-of-supervisor-node-in-langraph-which-do-correct-routing-of-user-query/2906)
29. A migrated LangChain agent with RAG and tool use starts producing empty AI messages and no tool calls at all, showing how brittle orchestration gets when routing and agent state are not explicit enough. Source: [LangChain forum thread](https://forum.langchain.com/t/version-0-3-27-migration-to-version-1-0-2-now-the-langchain-agent-fails-to-produce-a-meaningful-response-resulting-in-an-empty-aimessage-content-and-no-tool-calls-or-additional-kwargs/1948)
30. OpenAI's prompt guidance explicitly calls out low-context tool routing early in a session as a recurring weak point, which is exactly where many builders compensate with rule routers. Source: [OpenAI prompt guidance](https://developers.openai.com/api/docs/guides/prompt-guidance)

#### Browser and UI automation

31. A builder reports that every browser automation tool eventually broke because CSS selectors went stale after site redesigns, turning the agent into selector whack-a-mole. Source: [DEV Community post](https://dev.to/tacosyhorchata/css-selectors-were-breaking-my-ai-agent-so-i-eliminated-them-5bei)
32. Playwright's docs recommend user-facing locators and explicit contracts for resilience, because DOM-tied selectors are known to be brittle when the UI changes. Source: [Playwright locators docs](https://playwright.dev/docs/locators)
33. A visible `Select lenses` button could not be clicked by browser-use even though it was plainly on screen, so the system failed at the exact point where a human would not. Source: [browser-use issue #273](https://github.com/browser-use/browser-use/issues/273)
34. browser-use was unable to toggle a visible control despite repeated interaction attempts, another case of static interaction logic failing on a live interface. Source: [browser-use issue #1009](https://github.com/browser-use/browser-use/issues/1009)
35. A wallet-connect flow failed repeatedly on a MetaMask Wallet button because of shadow DOM complexity, and retries did not recover it. Source: [browser-use issue #1998](https://github.com/browser-use/browser-use/issues/1998)
36. A popup flow with a visible `Receive` button worked in Playwright text-click tests but not in browser-use, which then kept searching and scrolling instead of completing the step. Source: [browser-use issue #426](https://github.com/browser-use/browser-use/issues/426)
37. Another browser-use bug report shows a clickable nav menu built from a `div` was not recognized as interactive at all, so the agent could not even see a control a human would instantly use. Source: [browser-use issue #842](https://github.com/browser-use/browser-use/issues/842)
38. In one browser-use case, `element.click` logged as a success even though the click did not actually change page state, so the agent moved on with a false belief about what happened. Source: [browser-use issue #1311](https://github.com/browser-use/browser-use/issues/1311)
39. Selenium users reported that a browser update made locators stop working even though the same code had worked on an earlier Chrome version, which is classic deterministic UI fragility. Source: [selenium issue #12257](https://github.com/SeleniumHQ/selenium/issues/12257)
40. Selenium users also reported cases where page source clearly contained the elements, but Selenium still could not find even `html` or `body`, proving that `DOM exists` is not the same as robust actionable state. Source: [selenium issue #14058](https://github.com/SeleniumHQ/selenium/issues/14058)

#### Documents, extraction, and hiring systems

41. invoice2data users describe template debugging as so cryptic that even experienced users could not understand the error path, making regex-template extraction hard to refine safely. Source: [invoice2data issue #339](https://github.com/invoice-x/invoice2data/issues/339)
42. Multi-page scanned invoices were reported to use only the first page's text, so the deterministic extraction pipeline silently dropped the rest of the document. Source: [invoice2data issue #271](https://github.com/invoice-x/invoice2data/issues/271)
43. Open-source invoice extraction comparisons call out template drift directly: a supplier changes layout and the pipeline starts returning empty fields until someone rewrites the template. Source: [Invoice Data Extraction comparison](https://invoicedataextraction.com/blog/open-source-ocr-invoice-extraction)
44. An n8n user with heterogeneous invoices reports that the RAG agent struggles to extract fixed JSON fields when units and field names vary by provider, so the advice becomes provider detection first, then specialized prompts or sub-agents. Source: [n8n invoice extraction thread](https://community.n8n.io/t/best-approach-to-extract-data-from-heterogeneous-pdf-invoices-using-rag-in-n8n/116434)
45. LandingAI describes the older pattern at scale: OCR and template systems read text but fail to understand layout and relationships, causing misplaced fields, broken structures, and long manual review loops. Source: [LandingAI invoice parsing article](https://landing.ai/blog/invoice-parsing-at-scale-with-agentic-document-extraction)
46. In resume screening, keyword matching is described as missing strong candidates badly enough that recruiters stop trusting the system and fall back to manual review. Source: [Brainner article](https://www.brainner.ai/blog/article/the-benefits-of-semantic-search-over-keyword-matching-in-resume-screening)
47. Harvard Business School says automated HR platforms often screen out promising candidates simply because they do not tick every box, even when they are qualified. Source: [HBS Working Knowledge](https://www.library.hbs.edu/working-knowledge/how-to-tap-the-talent-automated-hr-platforms-miss)
48. The same HBS work reports that many employers using these systems rely on them for first-cut ranking, while hidden workers often fail to make that first cut. Source: [HBS Working Knowledge](https://www.library.hbs.edu/working-knowledge/how-to-tap-the-talent-automated-hr-platforms-miss)
49. HBS also reports a specific deterministic filter where workers with a work-history gap above a threshold are often dropped from the pool. Source: [HBS Working Knowledge](https://www.library.hbs.edu/working-knowledge/workers-juggling-caregiving-employers-need-to-rethink)
50. HBS further describes this as a structural problem in which automated hiring tools systematically overlook a large population of qualified and available workers with non-standard histories. Source: [Harvard Business School BIGS](https://www.hbs.edu/bigs/harvard-research-fuller-hidden-workers)

#### Design takeaway

Do not just ask whether the deterministic layer "works most of the time."

Ask:

- where semantic state is being lost
- where hand-written branching is replacing model judgment
- where exact-match bias is replacing fuzzy reasoning
- where the system can no longer recover when the world changes shape

That is usually where legacy automation fallback is already happening.

## docs/frontier-model-context/llm-first-system-design.md

_Canonical source: `docs/frontier-model-context/llm-first-system-design.md`_

### LLM-first system design

Use this guide when deciding how frontier models should sit inside a system.

The default bias of this repo is not "how do we avoid LLMs?" It is "how do we use LLMs as the main cognitive engine and add deterministic structure only where it genuinely helps?"

#### Default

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

#### LLM-first fit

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

#### Deterministic support fit

Add deterministic systems around the LLM for:

- adapters and wrappers
- schema validation
- retries, rate limits, and timeouts
- state transitions and persistence
- budgets and quotas
- guardrails and policy checks
- tests, evals, and graders
- rollback and safe failure

#### When not to force LLM-first

Do not put the LLM at the center when the problem is mostly:

- a fixed exact transform
- a tiny latency-critical hotspot
- a stable lookup table
- a narrow compliance rule with explicit logic
- a case where plain deterministic code is obviously sufficient and simpler

#### Anti-patterns

- replacing fuzzy cognition with keyword logic because the task feels large
- assuming semantic retrieval is a substitute for reasoning
- decomposing a knowledge problem into brittle rules before seeing what a frontier model can already do
- designing the system as a rigid human workflow before asking what autonomous loop should pursue the objective
- escalating to humans before a real digital blocker has been named

This failure mode is usually legacy automation fallback.

#### Output contract

When using this guide, return:

1. What the frontier model should own
2. What deterministic systems should own
3. Why an LLM-first default is or is not justified
4. What to prototype first
5. What to verify

## docs/frontier-model-context/operating-model.md

_Canonical source: `docs/frontier-model-context/operating-model.md`_

### Frontier model context operating model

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

#### Core principles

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

#### Default output contract

When planning or critiquing, return:

1. Relevant frontier-model priors
2. What the LLM should likely do directly
3. Digital surfaces
4. Deterministic scaffolding or validators
5. Human-only blockers or approvals
6. Next action or prototype

## docs/frontier-model-context/pre-ai-scarcity-thinking.md

_Canonical source: `docs/frontier-model-context/pre-ai-scarcity-thinking.md`_

### Pre-AI scarcity thinking

Pre-AI scarcity thinking is when business, career, or process advice still assumes human clerical cognition is the scarce resource even after AI has made large parts of that labor cheap, fast, and automatable.

This is the business and strategy analogue of legacy automation fallback.

- `legacy automation fallback` = system design falls back to rules, branch tables, and deterministic workflows where the LLM should be doing the cognition
- `pre-AI scarcity thinking` = business or career advice still optimizes for old human bottlenecks instead of the current capability frontier

Two short aliases:

- `capability-lagged advice`
- `valuing the task, not the bottleneck`

Sharper rule:

- do not ask whether a human can do the task for a wage
- ask what still stays scarce once AI makes the routine layer cheap

#### Closest established framing

The nearest mainstream framing is technology-adoption lag or organizational lag: institutions often fail to redesign work, management, and capability assumptions quickly enough when a general-purpose technology arrives.

Useful references:

- [RBA research on adoption and diffusion of emerging digital GPTs](https://www.rba.gov.au/publications/rdp/2023/2023-10/full.html)
- [Deloitte Australia on redesigning work in a world of abundant digital labour](https://www.deloitte.com/au/en/about/press-room/australian-organisations-lag-global-peers-realising-ai-transformational-potential-120226.html)

#### Typical symptoms

- advising someone to learn a field mainly to perform the clerical execution layer
- assuming manual reconciliation, reporting, classification, or drafting is still the durable source of value
- treating AI as a small productivity add-on rather than something that changes where human scarcity sits
- recommending career paths built around becoming the human calculator, template-filler, or workflow router
- optimizing processes for old labor costs instead of asking what value remains once cognition is cheap

#### Example

Saying â€œlearn accountingâ€ is only directionally correct now if it means:

- learn the domain model
- learn controls and fraud/risk logic
- learn verification and compliance
- learn stakeholder judgment and exception handling
- learn how to orchestrate AI around the work

It is much less defensible if it means spending years becoming the manual bookkeeping and reconciliation layer.

#### Why this matters

Recent signals point toward rapid skill and work redesign pressure:

- The World Economic Forum says nearly 40% of skills required on the job are expected to change and that 41% of employers plan workforce reductions where AI automates certain tasks. It also identifies AI and big data among the fastest-growing skill areas.
- MIT Sloan reports accountants using AI software reallocated about 8.5% of time away from routine data entry toward higher-value work and reduced monthly close time by 7.5 days.
- Deloitte Australia describes the challenge as moving beyond isolated use cases and rethinking how work is done in a world of abundant digital labour.

References:

- [World Economic Forum, Future of Jobs Report 2025 press release](https://www.weforum.org/press/2025/01/future-of-jobs-report-2025-78-million-new-job-opportunities-by-2030-but-urgent-upskilling-needed-to-prepare-workforces/)
- [MIT Sloan on generative AI and accountants](https://mitsloan.mit.edu/ideas-made-to-matter/how-generative-ai-can-make-accountants-more-productive)
- [Deloitte Australia on AI transformation lag](https://www.deloitte.com/au/en/about/press-room/australian-organisations-lag-global-peers-realising-ai-transformational-potential-120226.html)

#### Diagnostic checklist

- Is the advice optimizing for yesterday's clerical bottlenecks?
- Is it assuming humans should do the routine cognition layer by default?
- Is it confusing domain understanding with manual clerical execution?
- Is it pricing automated cognition as if it were still expensive human labor?
- Is it recommending a skill because the task used to matter, rather than because the bottleneck still matters?

If several answers are yes, the advice is probably pre-AI scarcity thinking.

#### Example library

For concrete examples across careers, operations, marketing, accounting, startups, and enterprise processes, see [pre-ai-scarcity-thinking-examples.md](./pre-ai-scarcity-thinking-examples.md).

#### Preferred correction

When this failure mode appears:

- identify which layer of the work is being commoditized by AI
- identify what remains scarce: judgment, controls, trust, exception handling, negotiation, approvals, politics, physical execution
- redesign the process or advice around those remaining bottlenecks
- ask how AI changes the shape of the role, not just the speed of the old role

## docs/frontier-model-context/pre-ai-scarcity-thinking-examples.md

_Canonical source: `docs/frontier-model-context/pre-ai-scarcity-thinking-examples.md`_

### Pre-AI scarcity thinking examples

These examples are meant to make the failure mode easy to spot in advice, org design, hiring logic, and process design.

#### 50 examples

1. Learn bookkeeping so you can enter transactions manually.
   The old bottleneck was clerical entry; the new bottleneck is exception handling, controls, and judgment.

2. Hire three assistants to copy data from emails into spreadsheets.
   The work is treated as labor-scarce when it is mostly extract/transform/route work.

3. A junior marketer should spend years writing first-draft ad copy by hand.
   Draft generation is becoming cheap; positioning, taste, and distribution remain scarce.

4. You need a whole team to summarize customer feedback.
   Summarization is now low-cost; deciding what action to take is the real constraint.

5. The value of an analyst is building PowerPoints manually.
   Slide assembly is less scarce than insight quality and decision relevance.

6. You should learn accounting because companies always need people to reconcile things.
   Reconciliation itself is increasingly compressible; audit logic and trust still matter.

7. We need staff to manually sort support emails into folders.
   That assumes routing must be human-authored instead of intent- and context-driven.

8. A recruiter's edge is scanning every resume by hand.
   Screening volume is not the scarce part anymore; candidate judgment and closing are.

9. Operations needs more coordinators to chase status updates across teams.
   Status chasing is increasingly automatable; intervention design is the harder task.

10. The PM should spend all week writing meeting notes and action items.
    Capture and summarization are cheapening; prioritization and tradeoffs are not.

11. A sales rep's value is manually personalizing every cold email sentence by sentence.
    Personalization is becoming abundant; offer strength and channel access matter more.

12. Legal interns should spend most of their time searching for clauses in PDFs.
    Retrieval is compressing; risk interpretation and negotiation still dominate value.

13. A consultant proves value by making slide decks faster than others.
    Production speed matters less when generation is cheap; framing the right problem matters more.

14. You need a dedicated person to transcribe every meeting before work can begin.
    Transcription is not the bottleneck; synthesis into decisions is.

15. The finance team must read every invoice line manually to detect anomalies.
    That assumes detection is human-only rather than machine-assisted with human review.

16. To be employable, master formatting Excel reports by hand.
    Formatting is falling in scarcity; model design, interpretation, and trust are more durable.

17. Customer success needs more people to draft standard renewal emails.
    Commodity drafting is less scarce than retention strategy and relationship management.

18. The path into HR is manually rewriting job descriptions for every opening.
    Drafting is cheap; role design and hiring calibration remain harder.

19. A founder should personally inspect every inbound lead before any qualification occurs.
    This treats basic qualification as scarce human cognition rather than routable evaluation.

20. The main work in research is reading and summarizing papers one by one.
    Compression is increasingly cheap; forming strong hypotheses is still scarce.

21. The school should teach students to memorize report structure because that is what work is.
    Structure generation is less valuable than reasoning, critique, and originality.

22. Business analysts should spend weeks gathering requirements by copying stakeholder statements into docs.
    Capture can be automated; reconciliation of conflicting goals is the harder layer.

23. Marketing interns should spend hours tagging images by hand for campaigns.
    Manual tagging is legacy labor allocation when multimodal systems can do the bulk pass.

24. The office manager must manually schedule every meeting and room booking.
    Scheduling is increasingly an optimization problem, not a human coordination moat.

25. The way to scale outbound is hiring more SDRs to scrape websites manually.
    Data extraction and first-pass research are compressible; offer-market fit is not.

26. An executive assistant's highest value is forwarding emails and setting reminders.
    Those are becoming abundant; shielding attention and representing judgment remain valuable.

27. The compliance team should manually compare policies against regulations line by line.
    Comparison work is increasingly machine-assisted; interpretation and enforcement design matter more.

28. A strategy analyst should spend days making competitor feature lists by hand.
    Gathering public facts is getting cheaper; seeing strategic implications is not.

29. Procurement needs more headcount to compare vendor proposals manually.
    The comparison baseline can be automated; negotiation and risk weighting still need humans.

30. The way to improve support is to write a giant FAQ and force customers through it.
    This assumes static knowledge delivery, not dynamic grounded assistance.

31. A product team should wait for manual survey review before identifying themes.
    Theme extraction is increasingly abundant; choosing what to build remains scarce.

32. The firm's moat is having people who can fill CRM fields faster.
    Field entry is not a moat in an AI-heavy environment.

33. A junior lawyer's core training should be document summarization for years.
    Summaries are cheapening; persuasion, synthesis, and edge-case reasoning are more durable.

34. HR should hire coordinators just to answer repetitive policy questions.
    Repetitive Q&A is prime compression territory.

35. The entrepreneur should build a business around manually finding local business contact details.
    That arbitrage shrinks once agentic web research becomes commonplace.

36. The accounting department needs people to manually classify expenses from bank statements.
    Classification at scale is increasingly automated; review of unusual cases is the real job.

37. You become valuable in marketing by manually rewriting social captions for each platform.
    Platform adaptation is cheapening; audience insight and creative taste are harder to automate.

38. A university degree should focus on producing polished essays quickly.
    First-draft prose is no longer the scarce output it once was.

39. The PMO's value is collecting status reports and turning them into dashboards.
    Dashboard assembly is compressible; intervention and escalation logic are not.

40. A startup should outsource data entry offshore rather than redesign the workflow around AI.
    That preserves the old bottleneck instead of eliminating it.

41. Sales operations needs staff to manually clean lead lists every week.
    Hygiene work is increasingly automatable; campaign design is not.

42. The main use of a human researcher is to search Google for a day and return links.
    Search-and-collect labor is collapsing in value relative to evaluation and synthesis.

43. The business should hire more people to manually monitor competitors' websites for changes.
    Monitoring is machine work; deciding whether the change matters is human work.

44. The smartest move is to specialize in writing routine internal reports no one wants to write.
    That niche erodes when report drafting becomes cheap.

45. An agency should bill for hours spent generating standard proposals.
    Proposal boilerplate is compressible; trust, diagnosis, and closability are the value.

46. The best operations hire is someone who can remember every recurring admin task.
    Memory and recurrence are exactly what systems and agents are good at.

47. A manager's job is to manually distribute information between siloed teams.
    Information movement is increasingly automatable; conflict resolution and accountability remain human.

48. The path to becoming a strong analyst is manually making charts from CSVs.
    Chart production is becoming cheap; asking the right question is not.

49. The company should build a service business around simple document summarization.
    That service is vulnerable because the core output is already compressing toward commodity.

50. The safest career move is to become the human middleware between apps.
    Human copy-paste coordination is precisely the layer most exposed to automation.

#### Common pattern

Across all 50 examples, the same mistake repeats:

- they assume manual cognitive throughput is still the scarce asset

In many cases, the scarcer layer is now:

- judgment
- trust
- exception handling
- taste
- negotiation
- accountability
- system design
- domain understanding
- ownership of outcomes

#### Reframe

Do not ask:

- can a human do this for a wage?

Ask instead:

- once AI makes the routine layer cheap, what part of this work still stays scarce?

## LICENSE

_Canonical source: `LICENSE`_

```text
MIT License

Copyright (c) 2026 45ck

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## llms.txt

_Canonical source: `llms.txt`_

### frontier-agent-playbook

Canonical doctrine and skills for frontier agents.

#### Purpose

This repository exists so projects can copy a small set of instruction files, doctrine docs, and skills into their own repos.

The goal is to keep downstream agents aligned with a frontier-agent worldview instead of drifting back to stale priors.

#### Primary files

- `context-anywhere.md`: single-file bundled repository context generated from every repo file except `.git/` metadata and the bundle itself
- `AGENTS.md`: copy-ready repo instructions
- `CLAUDE.md`: minimal Claude entrypoint
- `AGENT_INSTRUCTIONS.md`: longer canonical doctrine summary

#### Primary doctrines

- `docs/frontier-model-context/frontier-capability-prior.md`
- `docs/frontier-model-context/agentic-thinking.md`
- `docs/frontier-model-context/legacy-automation-fallback.md`
- `docs/frontier-model-context/pre-ai-scarcity-thinking.md`
- `docs/frontier-model-context/llm-first-system-design.md`

#### Core teachings

- reason from the best demonstrated frontier systems
- model work as a goal-seeking loop over state, tools, evaluation, and guardrails
- default to LLM cognition for digitally accessible work
- keep deterministic code for validation, state, rollback, budgets, and tests
- escalate to humans for named blockers, approvals, or physical-world constraints

#### Skills

- `frontier-model-context`
- `legacy-automation-fallback`
- `pre-ai-scarcity-thinking`
- `digital-expert-test`
- `llm-default-architecture`
- `verification-first-delivery`

#### Downstream use

Copy the smallest set of files that gives a project the worldview it should inherit.

## README.md

_Canonical source: `README.md`_

### frontier-agent-playbook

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

#### What This Repo Is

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

#### With skill-harness

If you already use [`45ck/skill-harness`](https://github.com/45ck/skill-harness), install the playbook skills with:

```bash
./skill-harness install --packs=frontier-agent-playbook --packs-only
```

Use `skill-harness` for global skill installation. Use this repo directly when you want to copy doctrine files into a project.

#### What It Is Not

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

#### Core Doctrines

The main doctrine pages are:

- [agentic-thinking](./docs/frontier-model-context/agentic-thinking.md)
- [frontier-capability-prior](./docs/frontier-model-context/frontier-capability-prior.md)
- [legacy-automation-fallback](./docs/frontier-model-context/legacy-automation-fallback.md)
- [legacy-automation-fallback-field-reports](./docs/frontier-model-context/legacy-automation-fallback-field-reports.md)
- [pre-ai-scarcity-thinking](./docs/frontier-model-context/pre-ai-scarcity-thinking.md)
- [pre-ai-scarcity-thinking-examples](./docs/frontier-model-context/pre-ai-scarcity-thinking-examples.md)
- [llm-first-system-design](./docs/frontier-model-context/llm-first-system-design.md)
- [operating-model](./docs/frontier-model-context/operating-model.md)

#### Context Anywhere

If you want the repo's doctrine, skills, and supporting repository context in one ingestible artifact, use [`context-anywhere.md`](./context-anywhere.md).

It is generated from every repository file except `.git/` metadata and `context-anywhere.md` itself, so the bundle stays comprehensive as the repo evolves.

To rebuild it from the canonical source files:

```powershell
powershell -File scripts/build-context-anywhere.ps1
```

#### Included Skills

- `frontier-model-context`
- `legacy-automation-fallback`
- `pre-ai-scarcity-thinking`
- `digital-expert-test`
- `llm-default-architecture`
- `verification-first-delivery`

#### Repo Shape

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

#### How To Use It

##### Minimum downstream copy

Copy these into a target repo:

- `AGENTS.md`
- `CLAUDE.md` if the repo uses Claude Code
- `AGENT_INSTRUCTIONS.md` if you want the longer doctrine nearby
- `llms.txt` if you want a machine-readable summary

##### Optional downstream copy

Copy any of:

- `context-anywhere.md` when you want a single uploaded context artifact
- selected files from `docs/frontier-model-context/`
- selected skills from `skills/`

##### Rule of thumb

Do not copy everything by reflex.

Copy the smallest set that gives downstream agents the worldview you want them to inherit.

#### Working Model

The repo assumes this sequence:

1. Start from the frontier-capability prior.
2. Ask what loop should pursue the objective.
3. Put the LLM at the cognitive center by default.
4. Wrap it with deterministic validation, state, rollback, budgets, and tests.
5. Add human review only where policy, risk, or physical reality requires it.

#### Example Prompts

```text
Use frontier-model-context before deciding what the model should attempt.
Run legacy-automation-fallback on this design before accepting a rules-first workflow.
Run pre-ai-scarcity-thinking on this business or career advice before accepting old labor-scarcity assumptions.
Use llm-default-architecture for this feature plan.
Apply digital-expert-test before rejecting this automation idea.
```

#### Related repos

- [`45ck/skill-harness`](https://github.com/45ck/skill-harness) - installs these skills and wires them into shared agent loadouts
- [`45ck/repo-branding-skill`](https://github.com/45ck/repo-branding-skill) - companion utility for README visuals, logos, and social-preview assets
- [`45ck/software-architecture-skills`](https://github.com/45ck/software-architecture-skills) - architecture-focused pack that pairs naturally with the doctrine here

#### License

MIT. See [LICENSE](./LICENSE).

## scripts/build-context-anywhere.ps1

_Canonical source: `scripts/build-context-anywhere.ps1`_

```powershell
param(
    [string]$OutputPath = "context-anywhere.md"
)

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path

if ([System.IO.Path]::IsPathRooted($OutputPath)) {
    $resolvedOutputPath = [System.IO.Path]::GetFullPath($OutputPath)
} else {
    $resolvedOutputPath = [System.IO.Path]::GetFullPath((Join-Path $repoRoot $OutputPath))
}

function Get-RepoSourcePaths {
    param(
        [string]$RootPath,
        [string]$ExcludedOutputPath
    )

    $normalizedRootPath = [System.IO.Path]::GetFullPath($RootPath).TrimEnd('\')
    $rootPrefix = $normalizedRootPath + '\'
    $gitDirectory = [System.IO.Path]::GetFullPath((Join-Path $RootPath ".git"))
    $gitPrefix = $gitDirectory + [System.IO.Path]::DirectorySeparatorChar

    $files = Get-ChildItem -LiteralPath $RootPath -Recurse -Force -File | Where-Object {
        $fullPath = [System.IO.Path]::GetFullPath($_.FullName)
        $fullPath -ne $ExcludedOutputPath -and -not $fullPath.StartsWith($gitPrefix, [System.StringComparison]::OrdinalIgnoreCase)
    } | ForEach-Object {
        $fullPath = [System.IO.Path]::GetFullPath($_.FullName)
        $fullPath.Substring($rootPrefix.Length).Replace('\', '/')
    } | Sort-Object

    return [string[]]$files
}

function Shift-MarkdownHeadings {
    param(
        [string]$Content,
        [int]$Levels = 2
    )

    $lines = $Content -split "`r?`n", 0
    $inFrontMatter = $lines.Count -gt 0 -and $lines[0] -eq "---"
    $inFence = $false

    for ($index = 0; $index -lt $lines.Count; $index++) {
        $line = $lines[$index]

        if ($inFrontMatter) {
            if ($index -gt 0 -and $line -eq "---") {
                $inFrontMatter = $false
            }
            continue
        }

        if ($line -match '^\s*(```|~~~)') {
            $inFence = -not $inFence
            continue
        }

        if (-not $inFence -and $line -match '^(#{1,6})(\s+.*)$') {
            $newLevel = [Math]::Min(6, $matches[1].Length + $Levels)
            $lines[$index] = ("#" * $newLevel) + $matches[2]
        }
    }

    return ($lines -join "`n").Trim()
}

function Wrap-InFence {
    param(
        [string]$Content,
        [string]$Language = ""
    )

    $trimmed = $Content.Trim()

    if ([string]::IsNullOrWhiteSpace($Language)) {
        return '```' + "`n" + $trimmed + "`n" + '```'
    }

    return '```' + $Language + "`n" + $trimmed + "`n" + '```'
}

function Format-RepoFileContent {
    param(
        [string]$Path,
        [string]$Content
    )

    $fileName = [System.IO.Path]::GetFileName($Path)
    $extension = [System.IO.Path]::GetExtension($Path).ToLowerInvariant()

    switch ($extension) {
        ".md" { return Shift-MarkdownHeadings -Content $Content -Levels 2 }
        ".txt" { return Shift-MarkdownHeadings -Content $Content -Levels 2 }
        ".ps1" { return Wrap-InFence -Content $Content -Language "powershell" }
        ".yaml" { return Wrap-InFence -Content $Content -Language "yaml" }
        ".yml" { return Wrap-InFence -Content $Content -Language "yaml" }
        default {
            if ($fileName -eq ".gitignore") {
                return Wrap-InFence -Content $Content -Language "gitignore"
            }

            if ($fileName -eq "LICENSE") {
                return Wrap-InFence -Content $Content -Language "text"
            }

            return $Content.Trim()
        }
    }
}

$sourcePaths = Get-RepoSourcePaths -RootPath $repoRoot -ExcludedOutputPath $resolvedOutputPath
$bundle = New-Object System.Collections.Generic.List[string]

$bundle.Add("# Context Anywhere")
$bundle.Add("")
$bundle.Add('Single-file context bundle for `frontier-agent-playbook`.')
$bundle.Add("")
$bundle.Add("Use this when an agent needs the repo's full operating doctrine, playbook, and repository context in one Markdown artifact.")
$bundle.Add("")
$bundle.Add('This bundle includes every repository file except `.git/` metadata and `context-anywhere.md` itself.')
$bundle.Add("")
$bundle.Add("Regenerate with:")
$bundle.Add("")
$bundle.Add('```powershell')
$bundle.Add("powershell -File scripts/build-context-anywhere.ps1")
$bundle.Add('```')
$bundle.Add("")
$bundle.Add("## Included Sources (" + $sourcePaths.Count + " files)")
$bundle.Add("")

foreach ($sourcePath in $sourcePaths) {
    $bundle.Add('- `' + $sourcePath + '`')
}

foreach ($sourcePath in $sourcePaths) {
    $fullPath = Join-Path $repoRoot $sourcePath

    if (-not (Test-Path -LiteralPath $fullPath)) {
        throw "Missing source file: $sourcePath"
    }

    $content = Get-Content -LiteralPath $fullPath -Raw
    $formattedContent = Format-RepoFileContent -Path $sourcePath -Content $content

    $bundle.Add("")
    $bundle.Add("## $sourcePath")
    $bundle.Add("")
    $bundle.Add('_Canonical source: `' + $sourcePath + '`_')
    $bundle.Add("")
    $bundle.Add($formattedContent)
}

$bundleText = ($bundle -join "`n").TrimEnd() + "`n"
Set-Content -LiteralPath $resolvedOutputPath -Value $bundleText -Encoding utf8
```

## skills/digital-expert-test/agents/openai.yaml

_Canonical source: `skills/digital-expert-test/agents/openai.yaml`_

```yaml
interface:
  display_name: "Digital Expert Test"
  short_description: "Decide whether a remote digital expert model should attempt the task."
policy:
  allow_implicit_invocation: true
```

## skills/digital-expert-test/reference.md

_Canonical source: `skills/digital-expert-test/reference.md`_

### Reference

The core question is not â€œdoes the model already know the exact answer from memory?â€

The core question is:

**Could a competent remote expert do most of this through digital interfaces if given the same surfaces?**

If yes, the default should usually be attempt, not retreat.

## skills/digital-expert-test/SKILL.md

_Canonical source: `skills/digital-expert-test/SKILL.md`_

---
name: digital-expert-test
description: Use when deciding whether an AI agent should even attempt a task. Trigger for novel integrations, device problems, workflow automation, cross-disciplinary analysis, or any idea that sounds â€œprobably impossibleâ€ or â€œtoo much workâ€ under human-first reasoning.
---
### Digital Expert Test

Pass criterion: a task is AI-attemptable when a competent remote expert could do most of it through digital surfaces and there is a way to verify progress.

Assume the agent should attempt the work unless a real blocker appears. Do not escalate to humans just because the task feels broad, unfamiliar, or labor-intensive.
Apply current frontier-model priors when deciding what counts as realistically attemptable.

#### Check these surfaces
- files, code, and documents
- shell, CLI, and OS state
- logs, telemetry, databases, and traces
- APIs, SDKs, and MCP servers
- browser or desktop UI automation
- network, protocol, or device data
- generated scripts, adapters, and probes

#### Decision procedure
1. Describe the target outcome.
2. Enumerate read / observe surfaces.
3. Enumerate write / control surfaces.
4. Enumerate verification surfaces.
5. Name any physical dependencies.
6. Decide:
   - Attempt
   - Attempt with approval checkpoints
   - Blocked

#### Valid blockers
- no observability
- no actuation path
- no permissions or access path
- no reliable verifier
- unacceptable irreversible risk
- essential physical manipulation with no adequate telemetry

Do not block the task because it would take a human a long time or because the exact method is not already known from memory.

#### Output
##### Decision
##### Read surfaces
##### Write / control surfaces
##### Verification path
##### Blockers
##### First probe

## skills/frontier-model-context/agents/openai.yaml

_Canonical source: `skills/frontier-model-context/agents/openai.yaml`_

```yaml
interface:
  display_name: "Frontier Model Context"
  short_description: "Load benchmark-informed priors about frontier model capability before designing the solution."
policy:
  allow_implicit_invocation: true
```

## skills/frontier-model-context/reference.md

_Canonical source: `skills/frontier-model-context/reference.md`_

### Reference

Use this skill when the main mistake would be reasoning from outdated assumptions about what frontier models can do.

Typical triggers:

- â€œthis seems like too much workâ€
- â€œthe user would need to learn the whole field firstâ€
- â€œthis would take forever manuallyâ€
- â€œthis sounds unreasonable unless a human already knows the exact methodâ€
- â€œwe probably need a deterministic workflow for thisâ€
- â€œmaybe we should just use keyword or semantic logic insteadâ€
- â€œaverage users cannot do this, so the model probably cannot eitherâ€
- â€œthat benchmark still matters because it used to be hard for humansâ€

Core reminder:

- anchor on frontier-capability prior, not average-user folklore

For the doctrine page, see `docs/frontier-model-context/frontier-capability-prior.md`.

## skills/frontier-model-context/SKILL.md

_Canonical source: `skills/frontier-model-context/SKILL.md`_

---
name: frontier-model-context
description: Use when planning, evaluating, or critiquing work where the key problem is stale capability priors about frontier LLMs. Trigger when the maintainer wants the model to reason from current benchmark-informed assumptions rather than defaulting to weak-agent, deterministic-first, or human-first thinking.
---
### Frontier Model Context

Goal: load current frontier-model capability context into the reasoning process so the model thinks from the right baseline before proposing a solution.

#### Rules
- Reason from current frontier-model priors, not stale assistant priors.
- Anchor on frontier-capability prior: best demonstrated systems with tools, reasoning budget, and realistic scaffolds, not average-user chatbots.
- Factor in benchmark and eval signals when judging what the model should attempt.
- Do not treat easy or saturated benchmarks as capability ceilings.
- Default to LLMs for cognition, reasoning, synthesis, and planning on digitally accessible tasks.
- Treat deterministic code as supporting infrastructure unless there is a narrow reason it should be the core.
- Treat human handoff as a last resort once real blockers have been named.
- Prefer named blockers over vague capability pessimism.

#### Process
1. State the relevant frontier-model priors.
2. List what the model should likely be able to do directly.
3. List the digital surfaces that make the work possible.
4. State where deterministic scaffolding is needed.
5. State any real human-only blockers.
6. State the highest-leverage next action.

#### Output
##### Frontier-capability prior
##### Frontier-model priors
##### Likely direct model work
##### Digital surfaces
##### Deterministic scaffolding
##### Human-only blockers
##### Verification plan
##### Recommendation

If you are about to say the agent probably cannot do the task, apply `digital-expert-test` first.

## skills/legacy-automation-fallback/agents/openai.yaml

_Canonical source: `skills/legacy-automation-fallback/agents/openai.yaml`_

```yaml
interface:
  display_name: "Legacy Automation Fallback"
  short_description: "Detect when LLM-native work is being collapsed into old deterministic automation patterns."
policy:
  allow_implicit_invocation: true
```

## skills/legacy-automation-fallback/reference.md

_Canonical source: `skills/legacy-automation-fallback/reference.md`_

### Reference

Use this skill when a design smells like old automation logic wearing an LLM skin.

Typical triggers:

- "let's just use keyword routing"
- "we can hard-code the steps"
- "we should make a score sheet for this"
- "let's use fixed templates for every case"
- "we can just script the browser selectors"
- "maybe the LLM should only call a deterministic pipeline"

Common families:

- retrieval fallback
- routing fallback
- UI fallback
- extraction fallback
- hiring and workflow fallback

For a larger issue-sourced example library, see `docs/frontier-model-context/legacy-automation-fallback-field-reports.md`.

## skills/legacy-automation-fallback/SKILL.md

_Canonical source: `skills/legacy-automation-fallback/SKILL.md`_

---
name: legacy-automation-fallback
description: Use when reviewing a prompt, spec, workflow, or architecture for deterministic-first regressions that replace LLM judgment with rules, keyword routing, fixed templates, or brittle scripts. Trigger whenever an LLM-native task is quietly being collapsed into old automation logic.
---
### Legacy Automation Fallback

Goal: detect when a design is using legacy automation patterns where the LLM should be doing the cognition.

#### Core rule

If the system is replacing semantic judgment with branch tables, keyword rules, threshold sheets, or canned templates, it is probably falling back to legacy automation.

#### Common symptoms

- keyword-based intent routing
- exact-match retrieval for fuzzy knowledge tasks
- regex-only extraction for messy unstructured documents
- brittle selector scripts for changing UIs
- manual tool routers instead of model-selected tools
- fully predetermined chains for tasks that need runtime adaptation
- canned drafting instead of grounded generation
- threshold tables for messy human-style judgment
- command parsers instead of tool-using agent loops

#### Review process

1. State what the system is trying to accomplish.
2. Mark where reasoning or judgment is actually required.
3. Identify which parts were turned into keyword, rule, or template logic.
4. Decide whether those deterministic pieces are support infrastructure or misplaced cognition.
5. Name the fallback patterns present.
6. Propose the LLM-native correction.

#### Output
##### Goal
##### Misplaced deterministic cognition
##### Fallback patterns found
##### What the LLM should own
##### What deterministic systems should own
##### Recommended correction

## skills/llm-default-architecture/agents/openai.yaml

_Canonical source: `skills/llm-default-architecture/agents/openai.yaml`_

```yaml
interface:
  display_name: "LLM-Default Architecture"
  short_description: "Make frontier LLMs the default cognitive engine and add deterministic support around them."
policy:
  allow_implicit_invocation: true
```

## skills/llm-default-architecture/reference.md

_Canonical source: `skills/llm-default-architecture/reference.md`_

### Reference

Architecture rule of thumb:

- LLM-first: most fuzzy, judgment-heavy, exploratory, or knowledge-intensive work
- Deterministic support: validation, state, retries, rollback, budgets, and hard constraints
- Pure deterministic: only when the problem is truly narrow, fixed, and simpler without an LLM core

Agentic framing:

- ask what loop should pursue the objective
- define goal, state, tools, policy, evaluation, and guardrails
- only fall back to a rigid workflow when the path is actually well-defined

## skills/llm-default-architecture/SKILL.md

_Canonical source: `skills/llm-default-architecture/SKILL.md`_

---
name: llm-default-architecture
description: Use when deciding how to make frontier LLMs the default cognitive engine in a task, automation, feature, or workflow. Trigger when the main risk is falling back to deterministic-first, keyword-first, or semantic-first designs before checking what frontier models can already do.
---
### LLM-Default Architecture

Goal: choose an architecture where frontier LLMs own the cognition by default and deterministic systems provide the surrounding control structure.

#### Core rule
Default to an LLM core unless the problem is obviously a narrow deterministic case.

Before decomposing the system, model it as:

- goal
- state
- tools
- policy
- evaluation
- guardrails

#### LLM core fit (+1 each)
- unstructured inputs
- search or exploration
- interpretation
- planning
- synthesis
- dynamic tool choice
- context-sensitive judgment
- changing environments

#### Deterministic wrapper fit (+1 each)
- stable schemas
- exact validation needs
- persistent state transitions
- retries, budgets, or rate limits
- rollback needs
- compliance or policy checks
- hard latency or throughput boundaries
- executable tests or graders

#### Decision
- Pure deterministic only if the problem is mostly a fixed transform or stable rule system
- LLM-first with deterministic support for most real knowledge-work systems
- Hybrid only means "LLM core plus deterministic scaffolding", not a 50/50 split by default

#### Ownership split
LLM owns:
- reasoning
- planning
- search
- synthesis
- tool routing
- code / query generation
- exception handling
- adaptation

Deterministic systems own:
- wrappers and adapters
- schema validation
- idempotency
- retries, timeouts, rate limits
- persistence and state transitions
- tests, graders, validators
- rollback and safe failure

#### Anti-patterns
- replacing reasoning with keywords because the task feels large
- using semantic retrieval as a substitute for model cognition
- trying to deterministic-code the whole workflow before running an LLM-first probe

This failure mode is usually legacy automation fallback.

When in doubt, build the thinnest LLM-first probe with strong deterministic validation around it.

#### Output
##### Goal-state-tools loop
##### LLM core fit
##### Deterministic wrapper fit
##### Recommended architecture
##### LLM core
##### Deterministic support
##### Verifiers and guardrails
##### Next prototype

## skills/pre-ai-scarcity-thinking/agents/openai.yaml

_Canonical source: `skills/pre-ai-scarcity-thinking/agents/openai.yaml`_

```yaml
interface:
  display_name: "Pre-AI Scarcity Thinking"
  short_description: "Detect capability-lagged business, career, and process advice built on outdated human-labor assumptions."
policy:
  allow_implicit_invocation: true
```

## skills/pre-ai-scarcity-thinking/reference.md

_Canonical source: `skills/pre-ai-scarcity-thinking/reference.md`_

### Reference

Use this skill when advice sounds like it was written for the pre-frontier-AI world.

Typical triggers:

- "this is a good career because businesses always need people to do the paperwork"
- "learn this field so you can do the manual clerical layer"
- "AI will just help people do the same work faster"
- "the value is in being the human who fills in the process"
- "automation won't change the basic labor economics here"

Core question:

- once AI makes the routine layer cheap, what part of this work still stays scarce?

Still-scarce layers often include:

- judgment
- trust
- exception handling
- taste
- negotiation
- accountability
- system design
- domain understanding
- ownership of outcomes

For a larger example set, see `docs/frontier-model-context/pre-ai-scarcity-thinking-examples.md`.

## skills/pre-ai-scarcity-thinking/SKILL.md

_Canonical source: `skills/pre-ai-scarcity-thinking/SKILL.md`_

---
name: pre-ai-scarcity-thinking
description: Use when reviewing business, career, org-design, or process advice that may still be optimizing for old human clerical bottlenecks. Trigger when advice feels capability-lagged, manual-labor-centric, or built for a world before frontier models made large parts of knowledge-work cheap.
---
### Pre-AI Scarcity Thinking

Goal: detect when business, career, or process advice is valuing the old task layer instead of the current bottleneck.

#### Core rule

If the advice assumes humans should remain the default engine for routine clerical cognition, it is probably pre-AI scarcity thinking.

Sharper rule:

- do not ask whether a human can do the task for a wage
- ask what still stays scarce once AI makes the routine layer cheap

#### Common symptoms

- recommending manual clerical skill depth as the primary moat
- treating AI as a small productivity aid rather than a labor-market shift
- assuming reconciliation, classification, drafting, or reporting remain scarce human value
- advising people to become the execution layer instead of the control, judgment, or exception layer
- designing orgs and processes around yesterday's cost structure

#### Review process

1. State what advice is being given.
2. Identify what layer of work the advice assumes is scarce.
3. Check whether AI likely compresses that layer.
4. Identify what bottlenecks remain scarce.
5. Decide whether the advice is task-centric or bottleneck-centric.
6. Rewrite the advice for the current capability frontier.

#### Output
##### Advice being reviewed
##### Assumed scarce resource
##### Likely AI-compressed work
##### Still-scarce bottlenecks
##### Task being valued vs bottleneck that matters
##### Why the advice lags
##### Recommended correction

## skills/verification-first-delivery/agents/openai.yaml

_Canonical source: `skills/verification-first-delivery/agents/openai.yaml`_

```yaml
interface:
  display_name: "Verification-First Delivery"
  short_description: "Add deterministic evidence, validators, and rollback to agentic work."
policy:
  allow_implicit_invocation: true
```

## skills/verification-first-delivery/reference.md

_Canonical source: `skills/verification-first-delivery/reference.md`_

### Reference

Agentic systems are most useful when paired with deterministic evidence.

Prefer:

- tests
- schema checks
- snapshots
- idempotent operations
- dry runs
- explicit rollback

## skills/verification-first-delivery/SKILL.md

_Canonical source: `skills/verification-first-delivery/SKILL.md`_

---
name: verification-first-delivery
description: Use when shipping changes, building automations with side effects, or planning long-running agent work. Trigger for code changes, integrations, migrations, device or network debugging, or any task where the agent needs deterministic evidence and rollback paths.
---
### Verification-First Delivery

Goal: make execution safe by creating deterministic evidence, checkpoints, and rollback before large actions.

#### Design procedure
1. Define done in externally checkable terms.
2. Define preconditions and assumptions.
3. Design the smallest reversible probe.
4. Add validators, tests, or graders.
5. Capture artifacts and logs.
6. Define rollback and retry strategy.

#### Required checks
- dry-run or read-only probe first when possible
- structured output or schema validation
- tests or executable validators
- timeouts and retries for external calls
- snapshot before destructive change
- idempotency or duplicate protection
- explicit handoff if human approval is required

#### Output
##### Preconditions
##### Probe
##### Validators
##### Evidence to capture
##### Rollback
##### Done criteria

