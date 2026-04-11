# Capability profile

Update this file to counter stale capability priors and stale labor-cost assumptions.

This is the **local source of truth** for what the model + tools + harness can reliably do in this repository. Keep it concrete and evidence-backed.

The point is not just capability tracking. It is to keep planning grounded in the real economics of the local harness. If a class of cognitive work is reliably automatable here, do not keep pricing it as scarce human labor in later decisions.

This file should also reduce unnecessary human escalation. If the harness has already shown it can do a class of work reliably, asking humans to do that same work should become the exception.

## Strong by default

Treat these task classes as likely low-marginal-cost agent work unless a specific blocker appears:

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
- Do not downgrade a task because a human would find it tedious or expensive.
- Prefer repo-local wins and evals over generic prior beliefs.
- If the harness gains a new surface, update this file.
