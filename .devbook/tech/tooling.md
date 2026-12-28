# Tooling

```meta
rating: trial
```

## Claude Code

```meta
rating: adopted
type: tool
```

Claude Code is the agent host most changes here are authored and carried in, and one of the two hosts that
loads every plugin.

- **Used for** — authoring and reviewing assets in worktree sessions, and loading each
  plugin through `.claude-plugin/plugin.json` to confirm it works in Claude.
- **Why** — one of the two hosts the marketplace serves; `.devbook/architecture/08-crosscutting-concepts.md`
  explains how one file serves both.

## GitHub Copilot

```meta
rating: adopted
type: tool
```

GitHub Copilot is the second host that loads every plugin, through `.github/plugin/plugin.json`.

- **Used for** — loading and exercising the same assets in the Copilot CLI and app; the
  `copilot-app` plugin's canvases run only here.
- **Why** — the marketplace is authored once for both hosts.

## Node.js

```meta
rating: adopted
type: runtime
version: "22"
```

Node.js is the runtime every checker and script in the repository runs on, with no dependencies.

- **Used for** — `tools/check-assets.mjs`, `tools/bump-version.mjs`, and the devbook check
  under `.devbook/_tools/`.
- **Why** — both hosts already need it, so the checkers add no install.

## PowerShell

```meta
rating: adopted
type: tool
version: "7"
```

`pwsh` is the shell for the scripts that are not checkers.

- **Used for** — `scripts/Build-DesktopExtension.ps1` and the `scripts/*.ps1` that three plugins run
  from their own root: architecture, domain-design, and fincent. The checkers stay on Node.js.

## GitHub Actions

```meta
rating: adopted
type: service
depends-on: [".devbook/tech/tooling.md#nodejs"]
```

GitHub Actions runs CI for this repository.

- **Used for** — three workflows:
  - `check-assets.yml` runs on a pull request that touches a plugin, a tool, or a rule, and on
    every push to `main`.
  - `devbook-meta.yml` runs on a devbook change.
  - `auto-merge.yml` merges a pull request that is not a draft once every other check on its
    head commit is green, and deletes its head branch.

## GitHub CLI

```meta
rating: adopted
type: tool
```

`gh` is the command line every pull request here is opened with.

- **Used for** — the `pr-jsdotnet` skill opens pull requests as the JSdotNet account through
  it, and sessions read runs and pull requests with it.

## devbook plugin

```meta
rating: trial
type: package
version: "1.51.0"
depends-on: [".devbook/tech/tooling.md#nodejs", ".devbook/tech/tooling.md#claude-code"]
```

This plugin is the devbook convention from the `jsdotnet-devbook` marketplace (`JSdotNet/devbook`). It moved
there from `JSdotNet/ai-agent-stack`. It brings the `architecture/`, `tech/`, and `ai/` folders, their
rules, and the checker copied to `.devbook/_tools/`.

- **Used for** — this folder, `.devbook/architecture/`, and `.devbook/ai/`, installed by `devbook:init`
  on 2026-09-26 and extended to `architecture/` the same day. It is stamped at 1.51.0, contract 52,
  with the `estimate` procedure recorded under `components.devbook`. The delivery engine is stamped at
  1.51.0, and `delivery-schedule` records its enabled jobs under `components.schedule`. The engine reads the `phases` maps for `flow-code`
  and `flow-spec` in `.devbook/config.json`, which replaced `extensions` and `delivery.roles`.
- **Why** — the marketplace's specialists write devbook chapters in other repositories;
  keeping its own record in the same shape is how the convention gets exercised here.

## Backlog

```meta
rating: adopted
type: tool
```

Backlog is the JSdotNet app where import plans live as entries that are copied out one at a time
into an agent session.

- **Used for** — holding the plans multi-step changes to this repository are cut into, such as
  `ai-plugins-devbook-adoption`.

## backlog-tools plugin

```meta
rating: adopted
type: package
depends-on: [".devbook/tech/tooling.md#claude-code", ".devbook/tech/tooling.md#backlog"]
```

This plugin turns a Backlog plan into prompts and runs a pasted entry.

- **Used for** — `import-plan` writes a plan, and `run-plan-item` runs one item in a session
  after checking whether it has already landed.
