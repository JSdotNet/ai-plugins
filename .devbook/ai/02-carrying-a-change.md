# Carrying a Change

```meta
rating: adopted
type: stage
```

```mermaid
flowchart LR
    idea[Idea] -->|too big for one session| plan[Backlog plan]
    idea -->|one session| session[Worktree session]
    plan -->|one session per item| session
    session -->|once the person asks| pr[Pull request under the organization account]
    pr --> main[main]
```

> This file records how a change gets from an idea to `main`, and how it is versioned.

## Backlog Plan Items

```meta
rating: adopted
type: workflow
stage: [specify, code]
depends-on: [".devbook/tech/tooling.md#backlog-tools-plugin"]
date: 2026-09-24
```

A change too big for one session is written as a Backlog import plan. Each item is pasted into
its own session. There, `run-plan-item` checks whether it has already landed before doing
anything.

- **Used for** — multi-step changes such as `ai-plugins-devbook-adoption`: each item names the
  items it comes after, and the session is titled with the plan name.
- **Adopted by** — the maintainer, for every multi-step change to this repository and the
  sibling repositories since the devbook migration plans of 2026-09-24.
- **Evidence** — the `ai-plugins-devbook-adoption` sessions for the specialist layout, the
  dashboard labels, the architecture records, the technology graph, and this chapter. A re-pasted
  item after a crash checked whether it had landed and redid nothing.
- **Limits** — a one-session change is asked for directly, with no plan.

## Estimate Procedure

```meta
rating: candidate
type: skill
stage: [specify]
related: [".devbook/ai/02-carrying-a-change.md#backlog-plan-items"]
date: 2026-09-28
```

The `estimate` skill sizes a plan entry or an issue in story points by comparing it with one
reference row per value in `.agents/skills/estimate.md`. Every row is a merged pull request
from this repository.

- **Used for** — giving a plan entry its `effort:` and naming the reference it was compared
  with.
- **Adopted by** — nobody yet. The skill was adopted in `0910a42` on 2026-09-26, but its table
  held the seed's web-application examples until 2026-09-28. The `ai-plugins-devbook-adoption`
  efforts were set without it.
- **Evidence** — none yet. A row is replaced when finished work shows its size was wrong.
- **Moves up when** — a plan is sized against the table.
- **Limits** — rows 1, 13, and 21 were sized after their pull requests merged, not before.

## Flow Skills

```meta
rating: trial
type: skill
stage: [specify, code, verify]
depends-on: [".devbook/tech/tooling.md#devbook-plugin"]
date: 2026-10-06
```

A change routes to the delivery flow named for what it changes: `flow-code` for anything outside
`.devbook/`, and `flow-spec` for a devbook folder. The flow runs it phase by phase to a pull
request behind a Personal Validation gate.

- **Used for** — the phase maps in `.devbook/config.json`, one per flow. Every phase not listed
  here runs on the session's model.
  - `devbook:validate` runs before `phase-update-base` in both flows.
  - `architecture:architect` takes scope, plan, and the `architecture/` and `tech/` drafting.
  - `documentation:documentation` takes the `ai/` drafting.
  - `devbook:verify-change` is `flow-code`'s spec check.
- **Adopted by** — nobody yet. The phase maps landed with the 1.19 update on 2026-10-06, and
  every change before it was carried by hand under `AGENTS.md`.
- **Evidence** — the pull request that wrote this chapter was the first change here carried by
  `flow-spec` end to end, reporting into the Backlog surface.
- **Moves up when** — `flow-code` has carried a change to a plugin the same way.
- **Limits** — the Personal Validation gate needs a person, so a scheduled routine never runs a
  flow.

## Worktree Sessions

```meta
rating: adopted
type: practice
stage: [code]
depends-on: [".devbook/tech/tooling.md#claude-code"]
date: 2026-08-15
```

Every agent session works in its own git worktree under `.claude/worktrees/` on a `claude/`
branch, so several run in parallel against one clone.

- **Used for** — isolating each session's commits until its pull request is opened.
- **Adopted by** — every Claude Code session here; eleven worktrees were open on 2026-09-26.
- **Evidence** — 50 of the repository's 146 pull requests came from `claude/` branches, the
  first on 2026-08-15.
- **Limits** — the git stash is shared across worktrees, so a session sets work aside with a
  commit, never a bare stash.

## pr-jsdotnet Skill

```meta
rating: adopted
type: skill
stage: [integrate]
depends-on: [".devbook/tech/tooling.md#github-cli"]
date: 2026-08-06
```

The project skill in `.github/skills/pr-jsdotnet/` opens every pull request through `gh` with
the JSdotNet account's credentials, for that command only. A merge to `main` is the release:
the marketplace installs from it.

- **Used for** — opening the pull request once the person asks; a session never pushes or
  opens one unasked.
- **Adopted by** — every pull request since 2026-08-06, as `AGENTS.md` requires in place of the
  host's built-in pull request tool.
- **Evidence** — "Add project-scoped pr-jsdotnet skill and auto-invoke instruction" (2026-08-06).
- **Limits** — the skill runs shell commands, so a specialist agent without a shell hands back
  to the default agent first.

## Nightly Version Bump

```meta
rating: retired
type: hook
stage: [integrate]
depends-on: [".devbook/tech/tooling.md#github-actions"]
date: 2026-11-05
```

`nightly-plugin-version-bump.yml` was scheduled for 01:00 UTC to bump every plugin that changed
without a bump. It was the backstop for an agent-authored change that left the bump out. It was
removed on 2026-11-05: no bump it made ever reached `main`, and sessions bump a plugin themselves.

- **Used for** — nothing that landed. Until 2026-09-26 the workflow diffed `main` against its own
  merge base, so it never found a change. After that it bumped the right plugins on a branch, and
  GitHub refused the pull request, because this repository does not let Actions create one.
- **Adopted by** — nobody; the version is bumped in the session with `bump-version.mjs`, which
  `AGENTS.md` requires.
- **Evidence** — 42 runs from 2026-08-16 through 2026-09-26 succeeded with "No changed files
  detected". 18 runs from 2026-09-27 through 2026-10-14 failed with "GitHub Actions is not
  permitted to create or approve pull requests". 22 runs from 2026-10-15 through 2026-11-05
  succeeded with "No plugin changed since its last version bump", because sessions bumped those
  plugins themselves. No nightly bump pull request was ever opened.
- **Limits** — no model ran in it. Nothing now detects a plugin change that leaves the bump out:
  `check-assets.mjs` catches versions that disagree, not a missing bump.

## Scheduled Routines

```meta
rating: trial
type: workflow
stage: [operate]
depends-on: [".devbook/tech/tooling.md#claude-code", ".devbook/tech/hosts.md#claude-desktop"]
date: 2026-09-26
```

These are unattended agent routines from `delivery-schedule`, run on a cron as local scheduled tasks in
the Claude desktop app. Each run makes its own detached worktree off `origin/main` in the
`D:\Repos\Copilot` clone.

- **Used for** — seven routines against JSdotNet/ai-plugins.
  - Weekdays: merge-review.
  - Sunday, one per hour: devbook-validate, tech-update, devbook-verify, prose-check,
    instruction-review, and weekly-update. The last five moved to Sunday on 2026-10-06 with
    `delivery-schedule` 1.18.0. devbook-validate was daily until 2026-11-10. Its cron override,
    `0 3 * * 0` UTC (04:00 Amsterdam time in winter), runs it in the Sunday slot the devbook
    review bundle is to take over. The `devbook-meta.yml` pull-request check covers the other
    days.
- **Adopted by** — the maintainer's desktop app. The seven were created on 2026-09-26 and are
  recorded under `components.schedule` in `.devbook/config.json`, along with the
  devbook-validate override. The eleven JSdotNet/Backlog routines are unchanged.
- **Evidence** — the instruction-review routine opened #166 on 2026-10-01, and it was merged
  the same day: the first run that published something a person acted on.
- **Moves up when** — the other routines have done the same.
- **Limits** — the routines run only while the desktop app is open on the maintainer's machine.
  One that comes due while it is closed runs on the next launch. They are not cloud routines
  because a cloud session needs a committed `.claude/settings.json` enabling the plugins, and
  this repository has none.
