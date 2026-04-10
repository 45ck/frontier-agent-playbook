---
name: execution-architecture-triage
description: Use when deciding whether a task, automation, feature, or workflow should be implemented as deterministic code, an agentic LLM system, or a hybrid. Trigger for architecture choices, tool orchestration, automation design, or whenever the right control plane is unclear.
---
# Execution Architecture Triage

Goal: choose deterministic, agentic, or hybrid architecture without human-first bias.

## Core rule
Default to hybrid when the task includes both fuzzy judgment and exact execution. Do not force everything into code and do not force everything into an agent.

## Score deterministic fit (+1 each)
- stable inputs
- stable outputs
- exact success criteria
- repeatable rules
- low exception rate
- low search or exploration need
- high throughput or latency sensitivity
- strict compliance or safety envelope

## Score agentic fit (+1 each)
- unstructured inputs
- changing environment
- search or exploration required
- context-sensitive judgment
- many exceptions
- dynamic tool choice
- remote-expert-style investigation
- best path not known in advance

## Decision
- Deterministic: deterministic fit >= 6 and agentic fit <= 2
- Agentic: agentic fit >= 6 and deterministic fit <= 2 and failures are bounded
- Hybrid: everything else; this is the default for most real systems

## Hybrid split
Deterministic owns:
- wrappers and adapters
- schema validation
- idempotency
- retries, timeouts, rate limits
- persistence and state transitions
- tests, graders, validators
- rollback and safe failure

Agentic owns:
- planning
- search
- routing
- synthesis
- exception handling
- code / query generation
- prioritization

When in doubt, build the thinnest agentic probe inside a deterministic envelope.

## Output
### Deterministic fit
### Agentic fit
### Recommended architecture
### Deterministic envelope
### Agentic core
### Verifiers and guardrails
### Next prototype
