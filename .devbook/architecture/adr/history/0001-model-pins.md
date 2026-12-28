# Model Pins History

```meta
related: [".devbook/architecture/adr/0001-model-pins.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-08-15 | `f908206`: pins were removed from every agent, and the intent moved to a `## Model` body section. | The plugins began loading in Claude Code, which refuses an agent whose model id it does not recognise. |
| 2026-08-06 | `c65757e`: pins were removed from the non-orchestrator agents. The orchestrators kept a family or tier instead of a version id. | Model choice depends on the person and their host, not on the asset. |
| 2026-04-15 | Agents pinned Copilot model ids in their frontmatter. | Copilot was the only host targeted. |
