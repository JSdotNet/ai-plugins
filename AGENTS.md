# Copilot

A plugin marketplace named `jsdotnet-ai-plugins`: the specialist agents, skills, and contracts
that fill the roles a delivery flow consults — architecture, coding, QA, domain, UX, docs,
product, security — plus the three host plugins and the trackers. One folder per plugin under
`plugins/`, each installable on its own.

Assets are authored once and loaded by both GitHub Copilot and Claude Code — both hosts ignore
keys they do not know, which is what lets one file serve both. There is no generator: every
file here is hand-authored, and `node tools/check-assets.mjs` fails when the two hosts'
files disagree.

## What this marketplace is not

The staged delivery flows, the shared phases, the pull-request lane, the scheduled entries,
and the cross-session fan-out that used to ship here continue as `delivery`, `delivery-schedule`,
and `fleet` in the `jsdotnet` marketplace ([JSdotNet/ai-agent-stack](https://github.com/JSdotNet/ai-agent-stack)),
and the knowledge-folder convention as `devbook` there. A specialist here fills a role or a
service for that engine and is usable on its own; it never names the engine, and it holds no
flow control — it does not sequence stages, hold gates, spawn sessions, or delegate. Three host
plugins remain: `claude-desktop` (an MCP dashboard, `start`, `session-handoff`,
`create-pull-request`), `claude-desktop-mods` (Claude Code function hooks: cross-repository
handoff briefs and the `/context-view` pane), and `copilot-app` (`update-open-sessions` and three canvases).

## Validating a change

Before changing a plugin, read the chapters the change touches: `.devbook/architecture/adr/` for why
the marketplace works the way it does, `.devbook/architecture/building-blocks/` for what a plugin
owns, and `.devbook/architecture/08-crosscutting-concepts.md` for the vocabulary every plugin shares.
A chapter and the repository never stay silently apart: a change that makes a chapter untrue
updates the chapter in the same pull request, or says in the pull request why it does not.

Before committing, run both checks; each writes nothing:

```bash
node tools/check-assets.mjs
node .devbook/_tools/devbook-meta/build.mjs --check
```

`check-assets.mjs` fails on a manifest, marketplace entry, or table row whose version disagrees with the
others; on an agent shape a host rejects — a missing description, an unloadable model pin, a
tools list that does not match `tools/tool-map.json`, a flow-control tool on a specialist; on
a Claude `SessionStart` hook that is not a command hook or a sidecar that no longer says what
the Copilot prompt says; on a repository rule whose wrappers drifted; and on a plugin that
grew an `instructions/` folder, and it reports body budgets. The devbook check fails on a
`meta` block or a chapter reference that does not resolve.
`.github/workflows/check-assets.yml` and `.github/workflows/devbook-meta.yml` run them on
pull requests.

## Committing

- Commit after every change, one logical change per commit.
- Leave nothing uncommitted when handing back.
- Never push and never open a pull request until asked. One
  exception: a `flow-*` run pushes its own branch and opens a **draft** once Build & Test passes,
  before asking. Nothing is marked ready for review or merged until the person approves at Personal Validation.

## Plugin layout

```
plugins/<name>/
  .github/plugin/plugin.json      Copilot manifest — same name, version, description as the Claude one
  .claude-plugin/plugin.json      Claude manifest — agents listed explicitly, mcpServers, dependencies
  agents/<role>.agent.md          frontmatter name equals <role>; tools as one union list, Copilot ids first
  skills/<skill>/SKILL.md
  resources/<name>.md             a contract an asset reads by path — name and description, no glob —
                                  or a template or prompt fragment, which carries no frontmatter
  hooks.json                      Copilot hooks (type: prompt)
  hooks/                          Claude hooks; a sessionStart prompt's twin is a command hook plus its sidecar;
                                  a function-hook module (.ts, under modules) is Claude-only
  types/, tests/                  a function-hook module's state contract and its claude plugin tests
  mcp/<server>/                   an MCP server, declared under mcpServers (claude-desktop)
  extensions/<name>/              a Copilot canvas extension (copilot-app)
  scripts/                        executables a skill runs from the plugin itself
  README.md                       what the plugin is. Every plugin has one
```

There is no `instructions/` folder: no host auto-applies a glob from inside a plugin, so a
file that needs to reach a session is a contract referenced by path, or a `sessionStart` hook.
A new plugin also needs a marketplace entry in `.claude-plugin/marketplace.json` and a row in
`copilot-plugins.md`.

## Versioning

A plugin change bumps the version in both manifests, the marketplace entry, and the
`copilot-plugins.md` row — `node tools/bump-version.mjs <plugin> [patch|minor|major]` writes
all four. All four must agree.

## Where the rest of the rules are

A rule that applies to one kind of file is authored once in `.agents/rules/` and wrapped per
host: Claude loads `.claude/rules/<topic>.md` when it opens a matching file, Copilot loads
`.github/instructions/<topic>.instructions.md`. Eight topics — `agents`, `skills`,
`skill-invocation`, `plugin-contracts`, `manifests`, `hooks`, `agent-language-and-tone`,
`markdown`. Change a rule and its two wrappers in the same commit; the checker fails on
drift. The convention is [.agents/rules/README.md](.agents/rules/README.md).

Two sets of files here belong to plugins, not to this repository. The `devbook-*` trios — a
rule in `.agents/rules/`, its `.claude/rules/` wrapper, its `.github/instructions/` wrapper —
are devbook's, refreshed by `devbook:update`. The procedure skills under `.agents/skills/`,
with a wrapper each in `.claude/skills/` and `.github/skills/`, are devbook-procedures', and
`devbook-procedures:update` refreshes the wrappers and every body still unedited; the body is
the repository's to edit, the wrapper never is. `.devbook/config.json` lists what each owns.
Never edit a devbook trio or a procedure wrapper here.

Read the matching `plugins/spec-builder/resources/create-*.md` contract before authoring an
asset of that type; `plugins/spec-builder/resources/spec-conciseness.md` holds the body
budgets. `.devbook/architecture/08-crosscutting-concepts.md` explains how one file serves both hosts.

## Writing

An asset is read by a model on every load, so prose costs context and vagueness costs
behaviour.

- Imperative, present tense, no hedging. A softened rule is a rule that does not fire.
- Cut what the model already does by default, and state each rule in exactly one file — point
  at it by relative path from everywhere else.
- Body budgets: `SKILL.md` 40 lines, a rule or a `resources/` contract 60, `*.agent.md` 80.
  Past the budget, move reference behind a pointer, split, or state the reason in the file.
- Keep host-specific tool names out of skill and contract prose; describe the action.
- Exempt safety-critical text from any terseness rule: confirmations before irreversible
  actions stay in full prose.

## Pull requests

When creating a pull request in this repository, invoke the `pr-jsdotnet` skill
(`.github/skills/pr-jsdotnet/SKILL.md`) instead of the built-in PR creation tool, so the PR is
authored with JSdotNet organization credentials via `gh pr create`.

<!-- devbook:begin -->
## Devbook folders

Written and kept by `devbook:init`. Edit outside these markers; an edit inside them makes the
next reconcile report the section as customized and leave it alone.

This repository keeps its devbook as addressed Markdown chapters. Treat the folders as
task-scoped context, never baseline context: load the chapters a task names, walk
`related` and `depends-on` from them, and never load a folder whole.

| Folder | Holds | Rules |
| --- | --- | --- |
| `.devbook/architecture/` | Structure, decisions, and technical debt | `devbook-architecture.md` |
| `.devbook/tech/` | The technology graph and its ratings | `devbook-tech.md` |
| `.devbook/ai/` | How the team works with AI, stage by stage; it records a way of working and never instructs one | `devbook-ai.md` |

Never edit a `devbook-*` rule, its wrappers in `.claude/rules/` and `.github/instructions/`, or
anything under `.devbook/_tools/`: `devbook:init` installs them, and the check fails on an edited
one. Put a rule of this repository's own in its own file under `.agents/rules/`, and a fix every
repository needs in the devbook plugin.

Every chapter carries a fenced `meta` block; write it in the same change as the content,
per `devbook-chapter-metadata.md`.

Run the check before committing; it writes nothing:

    node .devbook/_tools/devbook-meta/build.mjs --check

A review note is never written into a chapter: it is a comment thread in the host, posted
through `devbook:chapter-review`.

Nothing personal lives in this repository. Your own settings live under your devbook
config directory — `$XDG_CONFIG_HOME/devbook` when set, else `%APPDATA%\devbook` on
Windows and `~/.config/devbook` elsewhere — for every repository, or under `repos/<id>/`
there for this one, `<id>` being the `id` in `.devbook/config.json`. `AGENTS.local.md`
in either place holds instructions for your machine only: read it when it exists and
treat it as this file's last word. What else lives there, each plugin says for itself.
Put no secret in it — your home directory is not private.
<!-- devbook:end -->
