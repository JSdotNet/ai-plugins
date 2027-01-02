# Checking an Asset

```meta
rating: trial
type: stage
```

> Before merging, an agent-authored asset is shown to do what it says by the repository's checker, the host's
> validator, and the devbook check.

## check-assets Gate

```meta
rating: adopted
type: guardrail
stage: [code, verify]
depends-on: [".devbook/tech/tooling.md#nodejs", ".devbook/tech/tooling.md#github-actions"]
date: 2026-09-14
```

`node tools/check-assets.mjs` fails on what a host would reject or what drifted between the two
hosts' files:

- versions that disagree;
- an agent a host cannot load;
- a tools list that does not match `tools/tool-map.json`;
- a flow-control tool on a specialist;
- a missing `SessionStart` twin;
- a rule wrapper that drifted.

It writes nothing.

- **Used for** — the session runs it before every commit, and `check-assets.yml` runs it on
  every pull request.
- **Adopted by** — every change since the generator was removed on 2026-09-14; `AGENTS.md`
  makes it the step before committing.
- **Evidence** — the check-assets runs on the pull requests of 2026-09-25 and 2026-09-26 all
  succeeded.
- **Limits** — it checks shape, not behaviour: an asset that loads and says the wrong thing
  passes. Body budgets are reported, never enforced.

## claude plugin validate

```meta
rating: trial
type: practice
stage: [verify]
depends-on: [".devbook/tech/tooling.md#claude-code", ".devbook/tech/tooling.md#github-actions"]
date: 2027-01-02
```

`claude plugin validate` runs over the marketplace and every plugin manifest, and catches a
manifest Claude Code would refuse to load. `claude plugin test` runs beside it, over each plugin
that has tests.

- **Used for** — `check-assets.yml` runs both commands after the checker, and
  `.agents/rules/hooks.md` asks for them after a function-hook module changes.
- **Adopted by** — `check-assets.yml`, since 2027-01-02.
- **Evidence** — on 2026-12-28 a session ran both by hand and found two reserved plugin names and
  two failing tests that `check-assets.mjs` had passed.
- **Moves up when** — the marketplace also passes with `--strict`, which still warns about a
  missing marketplace description and a missing `documentation` author.
- **Limits** — Claude Code only; Copilot has no equivalent, which is why `check-assets.mjs`
  exists.

## Devbook Check

```meta
rating: trial
type: guardrail
stage: [code, verify]
depends-on: [".devbook/tech/tooling.md#devbook-plugin", ".devbook/tech/tooling.md#github-actions"]
date: 2026-09-26
```

`node .devbook/_tools/devbook-meta/build.mjs --check` validates every `meta` block and reference
in `.devbook/architecture/`, `.devbook/tech/`, and `.devbook/ai/`, and `devbook-meta.yml` runs it on a
devbook change.

- **Used for** — the chapters in this folder, `tech/`, and `architecture/`, written by agent sessions.
- **Adopted by** — the session that installed devbook here on 2026-09-26; since 2026-09-27
  `AGENTS.md` requires it beside `check-assets.mjs` before every commit.
- **Evidence** — it passed on the install.
- **Moves up when** — it has held a later chapter change to the schema.
- **Limits** — it checks the schema and the references, not whether a chapter is true.
