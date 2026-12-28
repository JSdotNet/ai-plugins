# Plugin Contracts History

```meta
related: [".devbook/architecture/adr/0002-plugin-contracts.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-09-14 | `abe54da`: every `instructions/` file became a `resources/` contract, referenced by path. The checker fails on a plugin that grows an `instructions/` folder. | Neither host applies a glob from inside a plugin. |
| 2026-04-15 | Plugins shipped `instructions/` files with `applyTo` globs. | Copilot was assumed to apply them from the plugin. |
