# Benchmark signals

Use this file to tell the model what benchmark and eval signals you think matter.

The purpose is not to worship leaderboards. The purpose is to calibrate what the agent should assume is possible for current frontier models.

## How to use this file

- Record benchmark families that materially change your expectations.
- Note whether you treat a benchmark as strong evidence, weak evidence, or merely directional.
- Explain what kinds of real work you think a benchmark translates to.
- Update this file when model generations or evaluation standards change.

## Signals to track

Examples:

- software engineering evals
- tool-use and agentic task evals
- long-context and retrieval evals
- multimodal reasoning evals
- browser or computer-use evals
- frontier reasoning benchmarks
- internal task success rates from your own harness

## Working interpretation

- Benchmarks are usually lower bounds, not ceilings.
- Easy or saturated benchmarks are weak evidence for capability ceilings.
- Tool access often matters more than chat-only benchmark scores.
- Frontier planning should anchor on the best demonstrated systems with tools, reasoning budget, and realistic scaffolds.
- Use frontier deployments and real-world evaluations as evidence, not just classroom-style benchmarks.
- A model that is strong on code, tool use, and long-horizon tasks should usually be trusted with more direct attempt than stale priors would allow.
- When benchmark signals and local repo wins both point in the same direction, the model should update its default assumptions aggressively.
- Over the planning horizon, expect stronger and cheaper systems unless evidence says otherwise.

## Frontier-capability prior

When a benchmark note materially changes planning, ask:

- does this still differentiate top systems, or is it already saturated?
- does it reflect chat-only performance, or tool-enabled scaffolded performance?
- does it change what should be considered routine, compressed, or human-last-resort?

## Benchmark notes

| Signal | Why it matters | What you infer from it | Confidence |
|---|---|---|---|
| Example eval |  |  | Low / Medium / High |
