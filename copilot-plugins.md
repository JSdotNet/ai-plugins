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
| `aikido` | `0.2.3` | `plugins/aikido` | `copilot plugin install JSdotNet/ai-plugins:plugins/aikido` | Aikido Security integration for SAST, secret scanning, finding fixes, posture review, and GitHub issue sync. Requires the Aikido MCP server (`@aikidosec/mcp`). `0.2.0` makes it a pure specialist: no session tools, no handoff gate. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `architecture` | `0.9.2` | `plugins/architecture` | `copilot plugin install JSdotNet/ai-plugins:plugins/architecture` | Architecture documentation, ADRs, technical debt records, and architecture diagrams. `0.8.0` puts C4, deployment, and cross-element runtime diagrams in the devbook C4 workspace (`workspace.dsl`) when the repository has one, numbers decision records as devbook does, and carries the house rules in the agent. `0.5.0` makes it a pure specialist: no session tools, no handoff gate, `architecture-blueprint-generator` removed. `0.6.0` holds decision and debt records to devbook's arc42 rule: one decision record per concern with a history, numbered and dated debt records, an `index: root` document per `adr/` and `tdr/`, and sections 9 and 11 linking to them; writes to `.devbook/arc42/` when the repository has it. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. `0.9.0` writes to `.devbook/architecture/` when the repository has it and to `.devbook/arc42/` otherwise, and puts a decision's history row in `adr/history/` where the repository's rule is `devbook-architecture`. `0.9.2` lists each debt record as a row in section 11 instead of a `tdr/` index, and asks for `severity` on every record. |
| `csharp-coding` | `0.5.2` | `plugins/csharp-coding` | `copilot plugin install JSdotNet/ai-plugins:plugins/csharp-coding` | Focused C# .NET coding, review, optimization, and testing expertise. `0.5.0` carries the house rules for code and tests in the agent itself and never waits for an answer in an unattended run. `0.4.0` targets .NET 11 and C# 15 (the union `Result<T>`, closed hierarchies) and Aspire 17 (`Microsoft.NET.Sdk` AppHost, `AddDotnetProject`), reads a running app through the Aspire CLI, and leaves the CLI reference to the skill `aspire agent init --skills aspire` installs. `0.2.0` makes it a pure specialist: no session tools, no approval gate, `sync` removed (the update-base phase belongs to a flow). Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `documentation` | `0.6.1` | `plugins/documentation` | `copilot plugin install JSdotNet/ai-plugins:plugins/documentation` | Documentation, infographic, and profile authoring workflows. `0.5.0` makes it a pure specialist: no session tools, no handoff gate. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `domain-design` | `0.5.1` | `plugins/domain-design` | `copilot plugin install JSdotNet/ai-plugins:plugins/domain-design` | Domain-Driven Design workflows for contexts, language, models, and context mapping. `0.4.0` keeps contexts, relationships, and subdomain classes in the devbook C4 workspace when the repository has one, drops the copied folder layout for a pointer to the folder's own rule, and carries the house rules in the agent. `0.3.0` makes it a pure specialist: no session tools, no handoff gate, writes to `.domain/` when the repository has it. `0.3.2` names only `.devbook/domain/` and follows the devbook 1.5.0 chapter set (`context.md`, `requirements.md`, `invariants.md`; no `naming.md`). `0.3.3` follows devbook 1.9.0 (contract 18): invariants are `domain.invariants.md` subpages, one `### Invariant:` claim per rule with an `Enforced at:` line and no scenario, and no per-aggregate invariant table. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. `0.5.0` looks for the C4 workspace in `.devbook/architecture/` first and in `.devbook/arc42/` otherwise. |
| `github` | `0.2.2` | `plugins/github` | `copilot plugin install JSdotNet/ai-plugins:plugins/github` | GitHub issue sync, pull requests, GitHub Actions CI/CD, and Dependabot configuration. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `product-owner` | `0.3.6` | `plugins/product-owner` | `copilot plugin install JSdotNet/ai-plugins:plugins/product-owner` | Product backlog authoring for epics, stories, and bugs as Markdown artifacts. `0.3.0` makes it a pure specialist: no session tools, no handoff gate. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `qa` | `0.6.3` | `plugins/qa` | `copilot plugin install JSdotNet/ai-plugins:plugins/qa` | Runtime QA validation with Aspire, Playwright CLI evidence, and log/trace monitoring. `0.6.2` states the evidence policy in the agent itself. `0.6.0` monitors through the Aspire CLI (`aspire describe`, `aspire logs`, `aspire otel`, the `<frontend>-browser-logs` resource) and keeps the Aspire MCP server only for a host without a shell. `0.5.0` drives the browser with `playwright-cli` through the shell and ships no Playwright MCP server. `0.4.0` makes it a pure specialist: no delegation tools, no handoff gate, and no reference to any host plugin's flows. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `react-coding` | `0.1.4` | `plugins/react-coding` | `copilot plugin install JSdotNet/ai-plugins:plugins/react-coding` | React and TypeScript implementation through the `frontend` agent: components, hooks, typed API clients bound to a .NET contract, and component tests, with commands detected from the repository. The React lane of the retired `development` plugin; its planning and phase-gated execution agents are gone, because a flow owns sequencing. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |
| `review` | `0.4.2` | `plugins/review` | `copilot plugin install JSdotNet/ai-plugins:plugins/review` | Reusable TODO-driven, question-driven, and improvement-driven review skills. |
| `spec-builder` | `0.6.5` | `plugins/spec-builder` | `copilot plugin install JSdotNet/ai-plugins:plugins/spec-builder` | GitHub customization asset authoring for agents, instructions, plugins, and skills. `0.6.0` adds a Claude-only function-hook module that shows the edited asset's body lines against its budget in the status line. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. `0.6.5` names `.devbook/architecture/`, with `.devbook/arc42/` for a repository that still has it. |
| `ux-design` | `0.4.5` | `plugins/ux-design` | `copilot plugin install JSdotNet/ai-plugins:plugins/ux-design` | UX wireframes, design guidelines, user flows, and design reviews. `0.4.0` makes it a pure specialist: no session tools, no handoff gate, guideline content goes to `.design/` when the repository has it. `0.4.1` names only `.devbook/design/`. Ships no `instructions/` folder: shared text is a `resources/` contract (`name` + `description`, no glob) that its skills and agents reference by path, per `.agents/rules/plugin-contracts.md`. |

## Skills

- See [Copilot Skills](./copilot-skills.md) for skill inventory and provenance.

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

See [Crosscutting Concepts](./.devbook/architecture/08-crosscutting-concepts.md) for the
translation rules and known differences.

## Update Process

1. Add or remove plugin entries in the table above.
2. Record a short note in the `Notes` column when changes are made.
3. Keep this file aligned with team onboarding docs.
4. Bump with `node tools/bump-version.mjs <plugin>` so both manifests, the marketplace entry,
   and the row here agree, and run `node tools/check-assets.mjs` before committing.
