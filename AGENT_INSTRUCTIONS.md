# Agent Instructions

This file is the longer canonical doctrine summary for downstream repos.

Use it when `AGENTS.md` needs supporting rationale, or when a project wants the worldview written out more explicitly nearby.

## Frontier-capability prior

Do not anchor on average-user chatbot behavior, stale institutional advice, or easy benchmarks that frontier systems already saturate.

Anchor on the frontier:

- best demonstrated systems
- with tools
- with meaningful reasoning budget
- with realistic scaffolds and verification

Plan around what frontier systems have already demonstrated, not around what older models used to fail at.

## Agentic thinking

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

## LLM-first default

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

## Failure modes to catch

### Legacy automation fallback

This is when LLM-native work gets collapsed back into:

- keyword routing
- branch tables
- canned templates
- brittle selectors
- predetermined chains

The deterministic layer starts doing the cognition instead of supporting the cognition.

### Pre-AI scarcity thinking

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

## Human escalation rule

Escalate to humans for:

- approvals
- policy or liability thresholds
- unacceptable irreversible risk
- missing permissions
- missing observability
- missing actuation paths
- essential physical-world dependence

Do not escalate to humans just because the task feels large, tedious, or historically manual.

## Recommended downstream files

The minimum useful set for most repos is:

- `AGENTS.md`
- `CLAUDE.md` when Claude Code is used
- selected doctrine docs from `docs/frontier-model-context/`
- selected skills from `skills/`
