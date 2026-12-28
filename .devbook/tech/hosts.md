# Hosts

```meta
rating: adopted
```

This file records the surfaces a plugin here is loaded into, and the contracts it is written against. The
agents that load them are in `tooling.md`.

## Claude Code plugin API

```meta
rating: adopted
type: platform
depends-on: [".devbook/tech/tooling.md#claude-code", ".devbook/tech/shared.md#markdown", ".devbook/tech/shared.md#mcp"]
```

This is the plugin contract Claude Code loads.

- **Contract** — `.claude-plugin/plugin.json` with agents listed explicitly, skills, command
  hooks, `mcpServers`, and the marketplace in `.claude-plugin/marketplace.json`.
- **Used for** — every plugin's Claude manifest, and the `SessionStart` command hooks that
  print a sidecar in place of a prompt hook.
- **Why** — one of the two hosts; `.devbook/architecture/08-crosscutting-concepts.md` records where
  the contracts differ, and `tools/check-assets.mjs` fails when they drift.

## Copilot CLI plugin API

```meta
rating: adopted
type: platform
depends-on: [".devbook/tech/tooling.md#github-copilot", ".devbook/tech/shared.md#markdown", ".devbook/tech/shared.md#mcp"]
```

This is the plugin contract GitHub Copilot loads.

- **Contract** — `.github/plugin/plugin.json`, agents with Copilot tool ids, skills, `hooks.json`
  prompt hooks, and `mcpServers`.
- **Used for** — every plugin's Copilot manifest and the row in `copilot-plugins.md`.
- **Why** — the second host. One asset file serves both:
  [One File, Two Hosts](../architecture/08-crosscutting-concepts.md#one-file-two-hosts).

## Claude Desktop

```meta
rating: trial
type: platform
depends-on: [".devbook/tech/tooling.md#claude-code"]
```

Claude Desktop is the desktop app that hosts Claude Code sessions and local scheduled tasks.

- **Used for** — the unattended routines that run against this repository:
  [Scheduled Routines](../ai/02-carrying-a-change.md#scheduled-routines).

## Copilot app extension SDK

```meta
rating: hold
type: package
version: "latest"
depends-on: [".devbook/tech/tooling.md#github-copilot", ".devbook/tech/tooling.md#nodejs"]
```

`@github/copilot-sdk` is the package whose `extension` entry point gives a canvas `createCanvas` and
`joinSession` inside the GitHub Copilot app.

- **Used for** — no canvas ships from this repository. The `spec-builder` contract
  `create-canvas.md` still says how to author one against this package.
- **Why** — the only way a canvas reaches a Copilot app session.

## Claude Code function hooks

```meta
rating: trial
type: platform
depends-on: [".devbook/tech/tooling.md#claude-code"]
```

Claude Code function hooks are TypeScript and TSX modules a plugin names under `modules` in
`hooks/hooks.json`. They run inside a session and add commands, panes, bands above the prompt,
and status line entries. Copilot has no equivalent.

- **Used for** — `spec-builder`'s `hooks/budget-status.ts`, which shows an edited asset's body
  lines against its budget in the status line. It is typed against its manifest's `types` and
  tested with the `claude-code/testing` runner.
- **Why** — the only way a plugin draws its own interface inside a Claude Code session.
