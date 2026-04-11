# Agentic engineering operating model

This repository treats agentic engineering as a systems and economics shift, not just a model-choice shift.

The working assumption is that a growing share of knowledge-work and intelligence labor is approaching **near-zero marginal cost** when the agent has access to the right digital surfaces, tools, and validators.

That changes what the engineering problem is really about:

- not "can a human afford to do all of this by hand?"
- but "what should cheap cognition do, what should deterministic systems enforce, and where are the true bottlenecks?"

In this model, human handoff is a last resort. Agents should do as much of the digitally accessible work as possible before escalating.

## Core principles

1. **Assume cheap cognition, scarce control**
   - Do not evaluate an idea by the manual effort a human would need.
   - Treat investigation, drafting, synthesis, transformation, and first-pass code generation as abundant once the surfaces exist.
   - Assume the agent should attempt broadly across domains instead of waiting for a specialist human by default.
   - Ask what the agent can do through files, code, shells, APIs, browsers, logs, protocols, and MCP servers.

2. **Separate cognition from governance**
   - Agents own search, synthesis, drafting, analysis, code generation, routing, and first-pass investigation.
   - Deterministic systems own invariants, schemas, idempotency, rate limits, and rollback.
   - Humans own goals, approvals, liability, taste, politics, and truly irreducible judgment.

3. **Reject only with named blockers**
   - Missing observability
   - Missing actuation path
   - Missing permissions
   - Missing verifier
   - Unacceptable irreversible risk
   - Essential physical-world dependency

   If none of those blockers exist, the default answer is to let the agent try.

4. **Prefer hybrid systems by default**
   - Let the agent explore, interpret, route, and adapt.
   - Let deterministic code enforce invariants, schema contracts, idempotency, rollback, tests, and guardrails.
   - Do not force fuzzy work into brittle code just because older cost assumptions made cognition feel expensive.

5. **Keep local capability assumptions fresh**
   - Update the capability profile whenever the local harness reliably succeeds at something that generic assistants or older models would have rejected.

## Default output contract

When planning or critiquing, return:

1. Low-marginal-cost cognitive work
2. Digital surfaces
3. Human-only bottlenecks
4. Architecture choice: deterministic, agentic, or hybrid
5. Verification plan
6. Next action or explicit blocker
