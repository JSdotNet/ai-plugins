# Flow Control History

```meta
related: [".devbook/architecture/adr/0005-flow-control.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-09-14 | `93c2a6a`: the flow-free specialists were ported from `ai-agent-stack`. Session-spawning and delegation tools, handoff gates, and plan-with-checkpoints loops were removed, and the checker guards the tool list. | The per-agent gates duplicated the flow's own gate and fought it. |
| 2026-08-04 | `d057289`: orchestration tools were added to every agent's frontmatter. | Any specialist could then spawn and steer sessions. |
