# Reference

Use this skill when a design smells like old automation logic wearing an LLM skin.

Typical triggers:

- "let's just use keyword routing"
- "we can hard-code the steps"
- "we should make a score sheet for this"
- "let's use fixed templates for every case"
- "we can just script the browser selectors"
- "maybe the LLM should only call a deterministic pipeline"

Common families:

- retrieval fallback
- routing fallback
- UI fallback
- extraction fallback
- hiring and workflow fallback

For a larger issue-sourced example library, see `docs/frontier-model-context/legacy-automation-fallback-field-reports.md`.
