# claude-desktop

```meta
c4: [marketplace.claudeDesktop]
code: [plugins/claude-desktop]
related: [".devbook/architecture/05-building-block-view.md#host-plugins", ".devbook/tech/hosts.md#claude-desktop", ".devbook/tech/shared.md#mcp-apps"]
```

`claude-desktop` is the Claude host plugin, and it ships a Claude manifest only. Its Copilot
counterpart is `copilot-app`.

**Owns**

- The `orch-dashboard` MCP server: a live run dashboard, a Mermaid viewer, and a Markdown viewer.
- The hooks that feed the server tool activity.
- Three session skills.
- A root `hooks.json`, a Copilot guard. It tells a Copilot user the plugin is Claude-only and
  keeps Copilot from falling back to `hooks/hooks.json`.

It holds no flow:

| Outside it | Owner |
| --- | --- |
| The staged flows that report to it | `delivery@jsdotnet-devbook`, which resolves this server as a delivery surface |

## Interfaces

```meta
```

### orch-dashboard MCP Server

```meta
```

- **Tools:** `start_run`, `update_stage`, `record_prompt`, `set_run_context`, `finish_run`,
  `list_runs`, `get_run`, `export_report`, `open_dashboard`, `render_diagram`,
  `render_markdown`, `get_view`, `pop_view`.
- **Contract:** `resources/orch-dashboard-contract.md`.
- **Usage for a caller:** `resources/dashboard-usage.md`.

It renders two ways from one implementation, negotiated per host:

- **In Claude Desktop:** as MCP App `ui://` resources inline.
- **Elsewhere:** over HTTP on `127.0.0.1`. In Claude Code the agent opens the URL in the in-app
  browser.

### Skills

```meta
```

`start`, `session-handoff`, and `create-pull-request`.

`start` starts an AppHost through the Aspire CLI:

- `aspire start`, detached, with `--isolated` only when another checkout runs the same AppHost;
- `aspire wait` for readiness;
- `aspire describe` for the front-end URL.

The Aspire MCP server answers only on a host without a shell. This plugin declares none, so
`start` uses one the session already has.

### Counterparts in copilot-app

```meta
```

A canvas cannot be translated to Claude, so it was rebuilt on a different transport. Keep the
two plugins' stage names and dashboard contract in step.

| `copilot-app` | `claude-desktop` |
| --- | --- |
| `orch-dashboard` canvas panel | An inline MCP App panel in Claude Desktop; a page on `127.0.0.1` in other hosts |
| Canvas actions (`invoke_canvas_action`) | MCP tools with the same names and arguments |
| The `diagram-canvas` and `markdown-canvas` extensions | The `/mermaid` and `/markdown` routes, driven by `render_diagram` and `render_markdown` |
| Host session telemetry events | The telemetry hooks, plus the session transcript |
| No equivalent | The `SessionEnd` hook, which stamps an unfinished run idle |

### Hooks

```meta
```

- A `SessionStart` command hook prints `hooks/session-start-context.md`.
- `telemetry-hook.mjs` runs on `SessionStart`, `PreToolUse`, `PostToolUse`, `SubagentStop`,
  `PreCompact`, `Stop`, and `SessionEnd`.

## Structure

```meta
```

![Parts of the orch-dashboard server](c4:claude-desktop-structure)

| Part | Responsibility |
| --- | --- |
| `mcp-server.mjs` | The MCP tools, the HTTP server, and the `ui://` resources |
| `state.mjs` | Resolves the state directory and holds `active.json` |
| `store.mjs` | One JSON file per run, under `runs/` |
| `telemetry-hook.mjs` | Records Claude Code hook events as tool activity on the run |
| `insight.mjs` | Summarizes a run's recorded activity and context use |
| `render.mjs`, `views/`, `app-bridge.js` | The dashboard shell, the diagram and document pages, and the MCP Apps bridge |
| `report.mjs` | Markdown and self-contained HTML reports of a run |
| `session-title.mjs` | Derives a session title from where a run's output landed |
| `idle.mjs` | Stamps an abandoned run idle so its elapsed time stops growing |

`state.mjs` keeps the state directory outside the repository, so a thrown-away worktree does
not lose its runs.

`render.mjs`, `report.mjs`, `store.mjs`, and `insight.mjs` began as copies of `copilot-app`'s.
They are not kept in step: [TDR 3](../tdr/0003-dashboard-code-copied.md).

## Dependencies

```meta
```

| Depends on | Mechanism |
| --- | --- |
| Node.js | Runs the server and every hook |
| Aspire CLI 17 | `start` starts, waits on, and describes an AppHost |
| Claude Code plugin API | `mcpServers` in `.claude-plugin/plugin.json`, command hooks |
| MCP Apps | Inline rendering in Claude Desktop |
| MCPB CLI | `scripts/Build-DesktopExtension.ps1` packs the server as a Desktop extension |

| Depended on by | Mechanism |
| --- | --- |
| `delivery@jsdotnet-devbook` flows | Resolve the server as a delivery surface from the live tool list; call its run tools |
