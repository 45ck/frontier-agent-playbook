# AI-First operating model

This repository treats current frontier coding agents as strong operators on **bounded digital tasks** when they have access to the right surfaces and a sane harness.

## Core principles

1. **Assume digital leverage first**
   - Do not evaluate an idea by the time it would take a human to do manually.
   - Ask what the agent can do through files, code, shells, APIs, browsers, logs, protocols, and MCP servers.

2. **Separate labor from judgment**
   - AI owns search, synthesis, drafting, analysis, code generation, routing, and first-pass investigation.
   - Humans own goals, approvals, liability, taste, and truly irreducible judgment.

3. **Reject only with named blockers**
   - Missing observability
   - Missing actuation path
   - Missing permissions
   - Missing verifier
   - Unacceptable irreversible risk
   - Essential physical-world dependency

4. **Prefer hybrid systems by default**
   - Let the agent explore and decide.
   - Let deterministic code enforce invariants, schema contracts, idempotency, rollback, tests, and guardrails.

5. **Keep local capability assumptions fresh**
   - Update the capability profile whenever the local harness reliably succeeds at something that generic assistants or older models would have rejected.

## Default output contract

When planning or critiquing, return:

1. AI-doable work
2. Digital surfaces
3. Human-only bottlenecks
4. Architecture choice: deterministic, agentic, or hybrid
5. Verification plan
6. Next action or explicit blocker
