# Shared

```meta
rating: adopted
```

This file records the formats and protocols every layer builds on: what an asset is written in, and how a
plugin reaches a tool server. What is left out is in
[the technology graph](technology-graph.md).

## Markdown

```meta
rating: adopted
type: format
```

Markdown is the format of every asset: agents, skills, contracts, rules, READMEs, and these chapters.

- **Used for** — `*.agent.md` and `SKILL.md` bodies under YAML frontmatter, `resources/`
  contracts, and the rules under `.agents/rules/`.
- **Why** — both hosts load Markdown with frontmatter:
  [One File, Two Hosts](../architecture/08-crosscutting-concepts.md#one-file-two-hosts).

## Mermaid

```meta
rating: adopted
type: format
version: "11"
depends-on: [".devbook/tech/shared.md#markdown"]
```

Mermaid is the diagram language inside Markdown that the diagram skills emit and the viewers render.

- **Used for** — three things:
  - The architecture and domain-design diagram skills. Their `generate-diagram-svgs.ps1` renders
    SVGs through the Mermaid CLI (`mmdc`) when it is on the path. In a repository with a
    `.devbook/architecture/workspace.dsl`, the skills draw C4 and context views in that Structurizr
    workspace instead and keep Mermaid for state machines and flows inside one element.
  - The Mermaid viewer in the orch-dashboard server and the `diagram-canvas` extension, which
    load `mermaid@11` from jsDelivr.
  - The graph in `technology-graph.md`.

## MCP

```meta
rating: adopted
type: protocol
```

The Model Context Protocol is the way a plugin puts a tool server in front of either host.

- **Used for** — `mcpServers` in `plugins/claude-desktop/.claude-plugin/plugin.json` and in
  both manifests of `plugins/qa`.
- **Why** — both hosts start a declared stdio server from the plugin manifest, so one
  declaration serves both.

## MCP Apps

```meta
rating: trial
type: protocol
depends-on: [".devbook/tech/shared.md#mcp"]
```

MCP Apps is the MCP extension that lets a server return an interactive page as a `ui://` resource,
rendered inline by the host.

- **Used for** — the orch-dashboard server's dashboard, diagram, and document views.
  `app-bridge.js` speaks the 2026-01-26 postMessage protocol, so the pages stay byte-identical
  to the Copilot canvas versions.

## Aspire CLI

```meta
rating: adopted
type: tool
version: "17"
```

`aspire` runs through the shell. The person installs it, and the `qa` plugin declares nothing
for it. A skill stops when `aspire --version` does not answer.

- **Used for** — the `qa` agents start the application under test with `aspire start`. They
  read it with `aspire describe` for health and endpoints, `aspire logs` for console and
  browser logs, and `aspire otel logs` and `aspire otel traces`. The `csharp-coding` skills
  read a running app the same way. The `claude-desktop` `start` skill starts an AppHost with
  `aspire start`, waits with `aspire wait`, and reads the front-end URL from `aspire describe`.
- **Why** — the CLI is the route Aspire 17 gives agents with a shell. For every other command,
  the skills defer to the `aspire` skill that `aspire agent init --skills aspire` installs.

## Aspire MCP server

```meta
rating: hold
type: tool
depends-on: [".devbook/tech/shared.md#mcp", ".devbook/tech/shared.md#aspire-cli"]
```

This is the MCP server the Aspire CLI starts with `aspire agent mcp`. The `qa` plugin declares
it in both manifests.

- **Used for** — the fallback for a host without a shell. The `qa` agents read resources,
  logs, and traces of the application under test through it. The `claude-desktop` `start`
  skill reads readiness and the URL through one the session already has. Nothing new uses it.

## Playwright CLI

```meta
rating: adopted
type: tool
depends-on: [".devbook/tech/tooling.md#nodejs"]
```

`@playwright/cli` runs as `playwright-cli` through the shell. The `qa` plugin declares no
server for it: the person installs it, and a skill stops when `playwright-cli --version`
does not answer.

- **Used for** — the `qa` agents drive a browser and capture screenshot, video, and trace
  evidence.

## Playwright MCP server

```meta
rating: retired
type: tool
depends-on: [".devbook/tech/shared.md#mcp", ".devbook/tech/tooling.md#nodejs"]
```

`@playwright/mcp` is the server the `qa` plugin declared until 0.5.0. The Playwright CLI replaced it:
[Browser Automation](../architecture/adr/0004-browser-automation.md).

- **Used for** — nothing; kept for history.
