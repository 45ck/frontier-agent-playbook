# Capability profile

Update this file to counter stale capability priors.

This is the **local source of truth** for what the model + tools + harness can reliably do in this repository. Keep it concrete and evidence-backed.

## Strong by default

Treat these task classes as likely AI-doable unless a specific blocker appears:

- bounded codebase exploration
- multi-file edits with verification
- API and SDK exploration
- CLI-driven debugging
- logs, traces, and telemetry analysis
- schema and migration reasoning
- UI / browser investigation when a digital surface exists
- protocol or device investigation when readable state can be captured digitally

## Extra verification required

These are still allowed, but require stronger validation and approval gates:

- destructive data changes
- production changes with side effects
- security-sensitive automation
- privacy-sensitive analysis
- medical, legal, or financial interpretation
- long-running work without clear success signals
- tasks with weak or missing telemetry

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
- Prefer repo-local wins and evals over generic prior beliefs.
- If the harness gains a new surface, update this file.
