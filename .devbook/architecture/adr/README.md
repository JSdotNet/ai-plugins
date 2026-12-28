# Decision Records

```meta
index: root
related: [".devbook/architecture/09-architecture-decisions.md"]
```

One record per concern, each describing the choice that stands today. The history that led
to it is a separate file in `history/`.

| Concern | Standing choice |
| --- | --- |
| [Manifests](0006-manifests.md) | Hand-authored for both hosts and checked by `tools/check-assets.mjs`; nothing is generated. |
| [Repository Rules](0003-repository-rules.md) | One rule in `.agents/rules/`, one glob-only wrapper per host, and `AGENTS.md` as the root. |
| [Plugin Contracts](0002-plugin-contracts.md) | `resources/` contracts referenced by path; no plugin ships an `instructions/` folder. |
| [Flow Control](0005-flow-control.md) | A specialist holds none; sequencing, gates, and delegation belong to whatever consults it. |
| [Model Pins](0001-model-pins.md) | No agent pins a `model`; a preference goes in a `## Model` body section. |
| [Browser Automation](0004-browser-automation.md) | `qa` drives the browser with the Playwright CLI through the shell; no plugin declares a Playwright MCP server. |
