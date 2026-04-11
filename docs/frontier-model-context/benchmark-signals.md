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
- Tool access often matters more than chat-only benchmark scores.
- A model that is strong on code, tool use, and long-horizon tasks should usually be trusted with more direct attempt than stale priors would allow.
- When benchmark signals and local repo wins both point in the same direction, the model should update its default assumptions aggressively.

## Benchmark notes

| Signal | Why it matters | What you infer from it | Confidence |
|---|---|---|---|
| Example eval |  |  | Low / Medium / High |
