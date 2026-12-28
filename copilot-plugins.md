# Copilot Plugins

## Purpose

Track GitHub Copilot plugins used by this repository so team members can install, update, and audit them consistently.

## Marketplace

- Marketplace: `awesome-copilot`
- Repository config: `.github/copilot-settings.json`

## Installed Plugins

| Plugin | Source | Notes |
| --- | --- | --- |
| `dotnet` | `awesome-copilot` | Installed in local environment (`copilot plugin install dotnet@awesome-copilot`). |
| `awesome-copilot` | `awesome-copilot` | Meta discovery plugin for finding and generating curated Copilot resources. |
| `csharp-dotnet-development` | `awesome-copilot` | C#/.NET development guidance plugin. |
| `testing-automation` | `awesome-copilot` | Testing workflows and automation guidance plugin. |
| `impeccable` | `awesome-copilot` | Frontend design and UI-craft skill (impeccable.style). Used by the `ux-design` plugin when installed. Requires Node 18+ for automation scripts; falls back to design guidance without it. |
| `azure` | `awesome-copilot` | Azure skills and MCP workflows plugin. |
| `azure-cloud-development` | `awesome-copilot` | Azure architecture and IaC development plugin. |
| `project-planning` | `awesome-copilot` | Planning support for epics, feature breakdown, and implementation planning workflows. |
| `software-engineering-team` | `awesome-copilot` | Multi-role engineering plugin covering architecture, implementation, QA, and DevOps workflows. |
| `technical-spike` | `awesome-copilot` | Research and assumption-validation workflows before committing to implementation. |
| `security-best-practices` | `awesome-copilot` | Security, accessibility, performance, and code-quality guardrails. |

## Local Plugin Bundles

| Plugin | Version | Source path | Install | Notes |
| --- | --- | --- | --- | --- |
| `aikido` | `0.2.2` | `plugins/aikido` | `copilot plugin install JSdotNet/ai-plugins:plugins/aikido` | Aikido Security integration for SAST, secret scanning, finding fixes, posture review, and GitHub issue sync. Requires the Aikido MCP server (`@aikidosec/mcp`). `0.2.0` makes it a pure specialist: no session tools, no handoff gate. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `architecture` | `0.9.2` | `plugins/architecture` | `copilot plugin install JSdotNet/ai-plugins:plugins/architecture` | Architecture documentation, ADRs, technical debt records, and architecture diagrams. `0.8.0` puts C4, deployment, and cross-element runtime diagrams in the devbook C4 workspace (`workspace.dsl`) when the repository has one, numbers decision records as devbook does, and carries the house rules in the agent. `0.5.0` makes it a pure specialist: no session tools, no handoff gate, `architecture-blueprint-generator` removed. `0.6.0` holds decision and debt records to devbook's arc42 rule: one decision record per concern with a history, numbered and dated debt records, an `index: root` document per `adr/` and `tdr/`, and sections 9 and 11 linking to them; writes to `.devbook/arc42/` when the repository has it. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. `0.9.0` writes to `.devbook/architecture/` when the repository has it and to `.devbook/arc42/` otherwise, and puts a decision's history row in `adr/history/` where the repository's rule is `devbook-architecture`. `0.9.2` lists each debt record as a row in section 11 instead of a `tdr/` index, and asks for `severity` on every record. |
| `claude-desktop` | `0.15.1` | `plugins/claude-desktop` | `.mcpb` extension (Claude Desktop) or `/plugin install claude-desktop@jsdotnet-ai-plugins` (Claude Code) | Claude host plugin: the `orch-dashboard` MCP server (run dashboard, Mermaid viewer, Markdown viewer, rendered inline as an MCP App in Claude Desktop) plus `start`, `session-handoff`, and `create-pull-request`. `0.12.0` removes everything that moved to the `jsdotnet` marketplace (`JSdotNet/ai-agent-stack`), which now ships from the `jsdotnet-devbook` marketplace ([JSdotNet/devbook](https://github.com/JSdotNet/devbook)): the `orch-*` skills and `orchestrator` agent (`delivery`'s `flow-*` and `flow-runner`), the `phase-*` skills, the rest of the pull-request lane, `start-session-from-issue`, `azure-sre-to-github-issue`, the `automation-*` entries (`delivery-schedule`), and the `workflow-*` fan-out (`fleet`, since deleted). Claude-only. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. `0.15.0` titles a session that writes to `.devbook/architecture/` with `architecture`; `.devbook/arc42/` keeps `arc42`. |
| `claude-desktop-mods` | `0.3.3` | `plugins/claude-desktop-mods` | `/plugin install claude-desktop-mods@jsdotnet-ai-plugins` (Claude Code) | Claude Code function hooks for cross-repository handoffs: `/handoff-to` asks for a Markdown brief another repository's session can act on, and a band above the prompt copies any brief a reply holds or shows it in a pane. Writes nothing to disk. `0.2.0` adds the context view, a second module: `/context-view` opens a pane with the context window (used / limit, peak, largest categories), the instructions loaded (`CLAUDE.md` and its `@` imports, path-scoped rules that fired, skill and agent bodies, output style, hook context), every Markdown file read, and a devbook lens that warns on whole-folder loads and `_meta/` reads without depending on devbook; the status line shows `ctx <n>% · <k> md`. `0.3.0` redraws the pane from the Context View Redesign canvas: a stacked category meter with peak and compaction ticks, a warning banner, foldable sections of focusable rows, and designed zoom pages for a file and a devbook folder. `0.2.0` adds a zoom: a picker over every line opens its detail — each read with turn, tool, and range, the rules it fired, imports, globs and matches, invocations, and an outline. The context view keeps its data in `$.state` under the same `types/index.d.ts`. `0.3.0` adds the account bar: a one-line band above the prompt with the signed-in account in a derived accent colour and the weekly usage limit as a bar from green to red with its reset moment, so parallel instances are told apart; **Account label** and **Account colour** override the label and accent. Claude-only; its root `hooks.json` is empty so Copilot never reads `hooks/hooks.json`. `0.3.2` covers `.devbook/architecture/` in the devbook lens. |
| `copilot-app` | `0.5.1` | `plugins/copilot-app` | `copilot plugin install JSdotNet/ai-plugins:plugins/copilot-app` | Copilot App host plugin: `update-open-sessions` plus the three canvas extensions. `0.4.0` removes the `orch-*`, `phase-*`, `automation-*`, `azure-sre-to-github-issue`, and `start-session-from-issue` skills and the `orchestrator` agent, which continue as `delivery`, `delivery-schedule`, and `fleet` in the `jsdotnet` marketplace. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `csharp-coding` | `0.5.1` | `plugins/csharp-coding` | `copilot plugin install JSdotNet/ai-plugins:plugins/csharp-coding` | Focused C# .NET coding, review, optimization, and testing expertise. `0.5.0` carries the house rules for code and tests in the agent itself and never waits for an answer in an unattended run. `0.4.0` targets .NET 11 and C# 15 (the union `Result<T>`, closed hierarchies) and Aspire 17 (`Microsoft.NET.Sdk` AppHost, `AddDotnetProject`), reads a running app through the Aspire CLI, and leaves the CLI reference to the skill `aspire agent init --skills aspire` installs. `0.2.0` makes it a pure specialist: no session tools, no approval gate, `sync` removed (the update-base phase belongs to a flow). Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `documentation` | `0.6.1` | `plugins/documentation` | `copilot plugin install JSdotNet/ai-plugins:plugins/documentation` | Documentation, infographic, and profile authoring workflows. `0.5.0` makes it a pure specialist: no session tools, no handoff gate. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `domain-design` | `0.5.1` | `plugins/domain-design` | `copilot plugin install JSdotNet/ai-plugins:plugins/domain-design` | Domain-Driven Design workflows for contexts, language, models, and context mapping. `0.4.0` keeps contexts, relationships, and subdomain classes in the devbook C4 workspace when the repository has one, drops the copied folder layout for a pointer to the folder's own rule, and carries the house rules in the agent. `0.3.0` makes it a pure specialist: no session tools, no handoff gate, writes to `.domain/` when the repository has it. `0.3.2` names only `.devbook/domain/` and follows the devbook 1.5.0 chapter set (`context.md`, `requirements.md`, `invariants.md`; no `naming.md`). `0.3.3` follows devbook 1.9.0 (contract 18): invariants are `domain.invariants.md` subpages, one `### Invariant:` claim per rule with an `Enforced at:` line and no scenario, and no per-aggregate invariant table. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. `0.5.0` looks for the C4 workspace in `.devbook/architecture/` first and in `.devbook/arc42/` otherwise. |
| `fincent` | `0.4.3` | `plugins/fincent` | `copilot plugin install JSdotNet/ai-plugins:plugins/fincent` | Fincent project story review, development, domain alignment, estimation, PR review, sprint reporting, and demo workflows. `0.4.0` points `pr-remarks-resolve` at the `delivery` pull-request lane. `0.4.3` reads the architecture documents and ADRs from `.devbook/architecture/` when the repository has it, else from `.devbook/arc42/`. |
| `github` | `0.2.2` | `plugins/github` | `copilot plugin install JSdotNet/ai-plugins:plugins/github` | GitHub issue sync, pull requests, GitHub Actions CI/CD, and Dependabot configuration. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `jira` | `0.2.2` | `plugins/jira` | `copilot plugin install JSdotNet/ai-plugins:plugins/jira` | Jira issue creation and update workflows from approved Markdown backlog artifacts. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `product-owner` | `0.3.5` | `plugins/product-owner` | `copilot plugin install JSdotNet/ai-plugins:plugins/product-owner` | Product backlog authoring for epics, stories, and bugs as Markdown artifacts. `0.3.0` makes it a pure specialist: no session tools, no handoff gate. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `qa` | `0.6.3` | `plugins/qa` | `copilot plugin install JSdotNet/ai-plugins:plugins/qa` | Runtime QA validation with Aspire, Playwright CLI evidence, and log/trace monitoring. `0.6.2` states the evidence policy in the agent itself. `0.6.0` monitors through the Aspire CLI (`aspire describe`, `aspire logs`, `aspire otel`, the `<frontend>-browser-logs` resource) and keeps the Aspire MCP server only for a host without a shell. `0.5.0` drives the browser with `playwright-cli` through the shell and ships no Playwright MCP server. `0.4.0` makes it a pure specialist: no delegation tools, no handoff gate, and no reference to any host plugin's flows. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `react-coding` | `0.1.4` | `plugins/react-coding` | `copilot plugin install JSdotNet/ai-plugins:plugins/react-coding` | React and TypeScript implementation through the `frontend` agent: components, hooks, typed API clients bound to a .NET contract, and component tests, with commands detected from the repository. The React lane of the retired `development` plugin; its planning and phase-gated execution agents are gone, because a flow owns sequencing. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `review` | `0.4.2` | `plugins/review` | `copilot plugin install JSdotNet/ai-plugins:plugins/review` | Reusable TODO-driven, question-driven, and improvement-driven review skills. |
| `spec-builder` | `0.6.5` | `plugins/spec-builder` | `copilot plugin install JSdotNet/ai-plugins:plugins/spec-builder` | GitHub customization asset authoring for agents, instructions, plugins, and skills. `0.6.0` adds a Claude-only function-hook module that shows the edited asset's body lines against its budget in the status line. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. `0.6.5` names `.devbook/architecture/`, with `.devbook/arc42/` for a repository that still has it. |
| `ux-design` | `0.4.5` | `plugins/ux-design` | `copilot plugin install JSdotNet/ai-plugins:plugins/ux-design` | UX wireframes, design guidelines, user flows, and design reviews. `0.4.0` makes it a pure specialist: no session tools, no handoff gate, guideline content goes to `.design/` when the repository has it. `0.4.1` names only `.devbook/design/`. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `wip-convention` | `0.4.1` | `plugins/wip-convention` | `copilot plugin install JSdotNet/ai-plugins:plugins/wip-convention` | Shared `.wip` work-in-progress artifact conventions. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |

## Skills

- See [Copilot Skills](./copilot-skills.md) for skill inventory and provenance.

## Canvas Extensions

Canvas extensions add interactive UI panels the agent can open (`open_canvas`), rather
than skills/agents/instructions, but they are packaged and installed the same way as any
other local plugin — each one has its own `.github/plugin/plugin.json` with an
`"extensions"` field (instead of `"agents"`/`"skills"`) pointing at the folder containing
its `extension.mjs`. Install with `copilot plugin install`, same as any plugin in this
repo.

- `diagram-canvas` (`1.0.0`)
  - Source path: `plugins/copilot-app/extensions/diagram-canvas`
  - Install: `copilot plugin install JSdotNet/ai-plugins:plugins/copilot-app/extensions/diagram-canvas`
  - Canvas: `mermaid-diagram` (interactive C4/sequence/state/deployment/DDD/wireframe diagram viewer).
  - Used by: a flow skill (`delivery@jsdotnet`), which opens/updates this canvas on behalf of the `architecture`, `domain-design`, and `ux-design` agents it coordinates. Those content plugins have no direct dependency on this extension. Ships inside `copilot-app` but installs and runs independently.
- `markdown-canvas` (`1.0.0`)
  - Source path: `plugins/copilot-app/extensions/markdown-canvas`
  - Install: `copilot plugin install JSdotNet/ai-plugins:plugins/copilot-app/extensions/markdown-canvas`
  - Canvas: `markdown-preview` (live ADR/TDR/arc42/backlog document preview).
  - Used by: a flow skill (`delivery@jsdotnet`), which opens/updates this canvas on behalf of the `architecture`, `domain-design`, `ux-design`, `documentation`, and `product-owner` agents it coordinates. Those content plugins have no direct dependency on this extension. Ships inside `copilot-app` but installs and runs independently.
- `orch-dashboard` (`1`)
  - Source path: `plugins/copilot-app/extensions/orch-dashboard`
  - Install: `install_extension` tool with `https://github.com/JSdotNet/ai-plugins/tree/main/plugins/copilot-app/extensions/orch-dashboard` (not `copilot plugin install` — this extension has no standalone `.github/plugin/plugin.json`).
  - Canvas: live progress/output dashboard for a run reported through it — `copilot-app`'s `update-open-sessions`, or a flow from `delivery@jsdotnet` that resolved it as its surface.
  - Provider: orchestration agents should use the full plugin provider ID
    `plugin:copilot-app:orch-dashboard`; remove stale user-scope copies from
    `%USERPROFILE%\.copilot\extensions` if duplicate dashboard providers are reported.
  - Used by: `copilot-app` plugin only.

## Team Commands

```bash
# Install
copilot plugin install <plugin-name>@awesome-copilot

# Install requested focus plugins
copilot plugin install awesome-copilot@awesome-copilot
copilot plugin install csharp-dotnet-development@awesome-copilot
copilot plugin install testing-automation@awesome-copilot
copilot plugin install azure@awesome-copilot
copilot plugin install azure-cloud-development@awesome-copilot
copilot plugin install project-planning@awesome-copilot
copilot plugin install software-engineering-team@awesome-copilot
copilot plugin install technical-spike@awesome-copilot
copilot plugin install security-best-practices@awesome-copilot

# List installed plugins
copilot plugin list

# Update plugin
copilot plugin update <plugin-name>

# Uninstall plugin
copilot plugin uninstall <plugin-name>
```

## Claude Code

The local plugin bundles also load in Claude Code, from a single copy of every file. Skills,
contracts and agents are shared as-is; only the manifest and the hook shape differ per host
(`.claude-plugin/`, `hooks/`), and both are hand-authored and checked:

```bash
node tools/check-assets.mjs
```

All bundles except `copilot-app` are Claude-targeted; that one depends on the Copilot CLI
canvas extension API, and its Claude sibling is the hand-authored `claude-desktop` bundle, which
replaces the canvases with an MCP server. See [Crosscutting Concepts](./.devbook/architecture/08-crosscutting-concepts.md)
for the translation rules, known differences, and install instructions.

## Update Process

1. Add or remove plugin entries in the table above.
2. Record a short note in the `Notes` column when changes are made.
3. Keep this file aligned with team onboarding docs.
4. Bump with `node tools/bump-version.mjs <plugin>` so both manifests, the marketplace entry,
   and the row here agree, and run `node tools/check-assets.mjs` before committing.
