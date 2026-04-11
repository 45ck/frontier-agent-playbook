# Frontier model capability profile

Update this file to counter stale capability priors.

This is the **local source of truth** for what the model + tools + harness can reliably do in this repository. Keep it concrete, current, and evidence-backed.

The point is to make the model reason from the same capability assumptions the maintainer has. If the local harness has already shown strong performance on a class of work, that class of work should stop being treated as speculative or human-only.

## Strong by default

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

## Strong but verify

These are still allowed, but require stronger validation and approval gates:

- destructive data changes
- production changes with side effects
- security-sensitive automation
- privacy-sensitive analysis
- medical, legal, or financial interpretation
- long-running work without clear success signals
- tasks with weak or missing telemetry

## Model families and assumptions

Fill these in with the frontier models you want the repo to assume are relevant.

| Model family | What you assume it is strong at | Notes / limits |
|---|---|---|
| YYYY model |  |  |

## Available digital surfaces in this repo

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

## Verified wins

Add concrete examples of successful work.

| Date | Task | Surfaces used | Evidence / note |
|---|---|---|---|
| YYYY-MM-DD |  |  |  |

## Known blockers

Record real blockers, not generic self-doubt.

| Date | Blocker | Impact | Workaround / next move |
|---|---|---|---|
| YYYY-MM-DD |  |  |  |

## Notes on model calibration

- Do not downgrade a task because older models were worse.
- Do not downgrade a task because a human would find it tedious or expensive.
- Do not anchor on average-user chatbot behavior when frontier systems with tools and high reasoning budgets are the relevant comparison class.
- Prefer frontier-capability prior over school-style benchmark folklore or institutional lag.
- Prefer repo-local wins and evals over generic prior beliefs.
- If the harness gains a new surface, update this file.
