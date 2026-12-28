# Repository Rules History

```meta
related: [".devbook/architecture/adr/0003-repository-rules.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-09-14 | `86b343d`: one rule in `.agents/rules/` with one glob-only wrapper per host, and `AGENTS.md` as the root. | The two rule bodies drifted independently; a glob-only wrapper makes drift something the checker detects. |
| 2026-09-07 | `4fca57c`, `5cf565a`: the Copilot instructions were mirrored into `.claude/rules`, then given one shared host-neutral body. | Claude read none of the Copilot instructions. |
| 2026-04-15 | Rules were Copilot instructions under `.github/instructions/`, with `applyTo`. | Only one host was targeted. |
