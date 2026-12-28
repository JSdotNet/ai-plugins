# Manifests History

```meta
related: [".devbook/architecture/adr/0006-manifests.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-09-14 | `dda850e`: the generator was dropped. Both manifests, the marketplace, and the hooks are hand-authored, and `tools/check-assets.mjs` checks them. | A generated file was one nobody could edit. |
| 2026-08-15 | `f908206`: the Copilot manifest and `hooks.json` were authored, and `Sync-ClaudePlugins.ps1` generated the Claude manifest, the Claude hooks, and the marketplace. | The plugins began loading in Claude Code, and deriving the Claude side kept one authored copy. |
