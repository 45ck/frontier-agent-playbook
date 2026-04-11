# Agentic thinking

Agentic thinking means modeling work as a goal-seeking closed loop in an environment, not as a person following a role in an org chart.

The core question changes from:

- who should do this work?

to:

- what loop should pursue this objective?

## Core shift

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

## Why this matters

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

## The six-part frame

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

## Design consequences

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

## Workflow vs agent

Agentic thinking does not mean everything should be an agent.

Anthropic explicitly recommends starting with the simplest solution possible and increasing complexity only when needed. Workflows are still better when the path is well-defined and predictability matters more than runtime adaptation. Agents are a better fit when:

- the number of steps is unknown
- the environment changes during execution
- tool results determine the next move
- recovery and adaptation matter
- the task cannot be cleanly hardcoded up front

Source: [Building effective agents](https://www.anthropic.com/research/building-effective-agents)

## Practical rule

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

## Related principles

- Use `frontier-capability-prior` so the loop is designed around current frontier ability, not stale ceilings.
- Use `legacy-automation-fallback` when the design collapses back into branch tables and brittle scripts.
- Use `pre-ai-scarcity-thinking` when the process still assumes humans must own the routine cognitive layer.
- Use `llm-default-architecture` when deciding whether the system should be workflow-first, agent-first, or hybrid.

## One-line version

Human-system thinking asks who should do the work.

Agent-system thinking asks what loop should pursue the work.
