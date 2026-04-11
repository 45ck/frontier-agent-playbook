# Frontier-capability prior

Frontier-capability prior means this:

When judging what work, skills, or workflows still matter, do not anchor on average users, stale institutional advice, or easy benchmarks that frontier models already saturate.

Anchor on the frontier:

- the best currently demonstrated systems
- with tools
- with high reasoning budgets
- with realistic scaffolds and verification

The point is not to assume magic. The point is to stop planning from obviously outdated ceilings.

## Core rule

Do not plan around what AI was.

Plan around what frontier systems have already demonstrated, plus the fact that next year's systems are usually stronger and cheaper than this year's unless evidence says otherwise.

## Why this principle exists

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

## Working assumptions

1. Frontier evidence matters more than average-user folklore.
2. Saturated or easy benchmarks are weak evidence for capability ceilings.
3. Tool-enabled, scaffolded, high-budget systems are the right planning reference for what is coming into practical reach.
4. Over the relevant planning horizon, default to a monotonic frontier assumption:
   expect materially stronger models, lower cost, and broader availability unless contrary evidence appears.

## Evidence signals

These are examples of why stale capability priors are unsafe:

- OpenAI wrote in September 2024 that recent frontier models already did so well on MATH and GSM8K that those benchmarks were no longer effective at differentiating models, motivating harder reasoning evals such as AIME. Source: [Learning to reason with LLMs](https://openai.com/index/learning-to-reason-with-llms/)
- Google DeepMind reported that its 2024 IMO result reached silver-medal standard, and its July 21, 2025 result with Gemini Deep Think reached officially certified gold-medal-level performance with 35 points. Source: [Google DeepMind IMO 2025](https://deepmind.google/blog/advanced-version-of-gemini-with-deep-think-officially-achieves-gold-medal-standard-at-the-international-mathematical-olympiad/)
- OpenAI reported that GPT-5.2 Thinking set a new state of the art on FrontierMath Tier 1-3 at 40.3%, and described a case study where GPT-5.2 Pro was used to solve an open research problem under human verification. Source: [Advancing science and math with GPT-5.2](https://openai.com/index/gpt-5-2-for-science-and-math/)
- Anthropic's April 2026 Mythos Preview risk report says Mythos Preview is significantly more capable, and used more autonomously and agentically, than any prior Anthropic model. Anthropic's Project Glasswing announcement says Mythos Preview is a general-purpose unreleased frontier model that can surpass all but the most skilled humans at finding and exploiting software vulnerabilities, and that Anthropic is limiting access rather than releasing it broadly. Sources: [Mythos Preview risk report](https://www.anthropic.com/claude-mythos-preview-risk-report), [Project Glasswing](https://www.anthropic.com/glasswing)
- Stanford HAI's 2025 AI Index reports very large year-over-year jumps on difficult benchmarks: +18.8 points on MMMU, +48.9 on GPQA, and SWE-bench rising from 4.4% in 2023 to 71.7% in 2024. It also reports that GPT-3.5-level inference cost fell by more than 280x from November 2022 to October 2024, and that the open-weight versus closed-weight gap narrowed from 8.04% to 1.70% on Chatbot Arena. Sources: [Technical Performance](https://hai.stanford.edu/ai-index/2025-ai-index-report/technical-performance), [AI Index 2025: State of AI in 10 Charts](https://hai.stanford.edu/news/ai-index-2025-state-of-ai-in-10-charts), [Research and Development](https://hai.stanford.edu/ai-index/2025-ai-index-report/research-and-development)
- Epoch AI argues that saturation on economic-value benchmarks would not instantly eliminate professions, but would shift work away from manual execution and toward planning, delegation, and verification. Source: [What do “economic value” benchmarks tell us?](https://epoch.ai/blog/what-do-economic-value-benchmarks-tell-us/)

## Practical implication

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

## Failure modes this principle corrects

- capability-lagged career advice
- workflow design that assumes humans must remain the default execution layer
- architecture decisions based on average public chatbot behavior
- treating weak or saturated benchmarks as ceilings
- dismissing frontier possibilities because they are not yet broadly productized

## Related principles

- Use `pre-ai-scarcity-thinking` when career, business, or process advice still values the old labor bottleneck.
- Use `legacy-automation-fallback` when system design collapses back into brittle deterministic automation.
- Use `digital-expert-test` before claiming a task is outside the model's reach.

## Compact version

Frontier-capability prior:

When evaluating careers, workflows, or business strategy in the AI era, reason from the best demonstrated frontier-model capabilities, not from average-user folklore or pre-AI institutional advice. Use hard benchmarks, real-world task evaluations, and safety-limited frontier deployments as evidence. Assume the routine symbolic layer of knowledge work will keep getting cheaper and stronger. Build around what remains scarce.
