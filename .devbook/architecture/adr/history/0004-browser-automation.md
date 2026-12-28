# Browser Automation History

```meta
related: [".devbook/architecture/adr/0004-browser-automation.md"]
```

| Date | Change | Why |
| --- | --- | --- |
| 2026-10-28 | The `playwright` MCP server left both `qa` manifests and the repository's MCP configuration; the skills and the `qa` agent drive `playwright-cli` through the shell, and `mcp-tools.md` became `qa-tools.md`. | The CLI records video and traces and keeps snapshots on disk instead of in the agent's context. |
| 2026-10-26 | `c2c4e4e`: the MCP server started with `--isolated`. | Parallel sessions collided on one persistent profile's lock. |
| 2026-08-04 | `818e20b`: the `qa` plugin declared `@playwright/mcp` and its agents called the `browser_*` tools. | It was the browser tool both hosts could load from a plugin manifest. |
