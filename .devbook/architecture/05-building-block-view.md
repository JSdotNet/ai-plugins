# 05. Building Block View

```meta
related: [".devbook/architecture/building-blocks/README.md", ".devbook/architecture/adr/0005-flow-control.md"]
```

![Plugins by kind](c4:plugins)

Level 1 is one block per plugin: a folder under `plugins/` that installs on its own. A block
reaches nothing in another plugin except through a declared dependency. The blocks are grouped
by kind, because the kind decides what a block may hold:

- **Specialist:** fills a role and holds no flow control.
- **Tracker:** talks to an external issue system.

Every block shares one shape, described in
[08 — One File, Two Hosts](08-crosscutting-concepts.md#one-file-two-hosts):

- **Read by both hosts:** `agents/`, `skills/`, and `resources/`.
- **One per host:** the manifest and the hook file.

Versions and install strings are in `copilot-plugins.md`, not here. A block whose inside is
read more often than its row has its own whitebox under
[building-blocks/](building-blocks/README.md).

## Specialists

```meta
related: [".devbook/architecture/adr/0005-flow-control.md"]
```

| Block | Responsibility | Exposes |
| --- | --- | --- |
| `architecture` | arc42 chapters, decision and debt records, C4, sequence, state, and deployment diagrams | agent `architect`; 7 skills; fills the `architecture` role |
| `csharp-coding` | C# .NET implementation, TDD, refactoring, review, NuGet, Aspire, OpenTelemetry | agent `coding`; 13 skills; the `implement` and `verify` services |
| `react-coding` | React and TypeScript implementation bound to a .NET API contract | agent `frontend`; 4 skills; the `implement` and `verify` services |
| [`qa`](building-blocks/qa.md) | Runtime validation through Aspire and Playwright, with evidence and log monitoring | agents `qa`, `qa-monitor`; 6 skills; the Aspire and Playwright CLIs, with the `aspire` MCP server as fallback |
| `domain-design` | Bounded contexts, ubiquitous language, domain models, context maps | agent `domain-architect`; 8 skills; the `domain` role |
| `ux-design` | Wireframes, user flows, design guidelines, UI reviews | agent `ux-designer`; 4 skills; the `ux` role |
| `documentation` | How-tos, explanations, articles, proposals, infographics, profiles | agents `documentation`, `profile`; 9 skills; the `docs` role |
| `product-owner` | Epics, stories, and bugs as Markdown | agent `product-owner`; 3 skills |
| `review` | TODO-, question-, and improvement-driven review passes | 4 skills, no agent |
| [`spec-builder`](building-blocks/spec-builder.md) | Authoring agents, rules, contracts, skills, plugins, and workflows to this repository's dual-host rules | agent `spec-builder`; 5 skills; the `create-*` contracts |
| `aikido` | Aikido Security scanning, triage, and fixes | agent `aikido`; 5 skills |

## Trackers

```meta
```

| Block | Responsibility | Exposes |
| --- | --- | --- |
| `github` | Issue sync, pull requests, Actions workflows, Dependabot | 4 skills |
