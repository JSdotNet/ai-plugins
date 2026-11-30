---
name: wip-proposals
description: Quality standards for technical proposals in the .wip convention.
---

# Proposal Writing Instructions

## Purpose

- Apply these rules to proposal artifacts stored in `.wip/proposals/*.md`.

## Location and Naming

- Use filename pattern: `proposal-<short-title>.md`.
- Keep titles concise and decision-oriented.

## Core Quality Standard

- Bound the scope to what one decision needs.

## Required Structure (in order)

1. `# Proposal: <Decision title>`
2. `## Summary`
3. `## Context`
4. `## Options`
5. `## Recommendation`
6. `## Trade-offs`
7. `## Next Steps`

## Section Rules

### Summary

- Max 2-3 sentences.
- State the decision needed and why it matters now.

### Context

- Describe current state and constraints.
- Reference related artifacts or decisions.

### Options

- Present 2-4 viable options in one table, one row per option, with the columns
  `Option | Description | Pros | Cons`.
- Keep each cell short so the rows compare at a glance, and separate points in a cell with
  `;`. Detail an option below the table only
  when the decision needs it.

### Recommendation

- Name the preferred option.
- Explain why this option best fits the context and constraints.

### Trade-offs

- Acknowledge what is sacrificed with the recommendation.
- Name its risks and limitations.

### Next Steps

- List concrete actions if the proposal is approved.
- Include owners or responsible parties where known.

## Conciseness Rules

- Target 1-2 pages per proposal.
- Use short paragraphs and one-line bullets.
- Leave implementation detail out unless the decision needs it.

## Proposal Template

```md
# Proposal: <Decision title>

## Summary

<2-3 sentences on what decision is needed and why>

## Context

<Current state, constraints, and background>

## Options

| Option | Description | Pros | Cons |
| --- | --- | --- | --- |
| 1. <Name> | <brief description> | <pros> | <cons> |
| 2. <Name> | <brief description> | <pros> | <cons> |
| 3. <Name> (optional) | <brief description> | <pros> | <cons> |

## Recommendation

Recommend **Option X** because <rationale>.

## Trade-offs

- <What we sacrifice or risk with this choice>

## Next Steps

- [ ] <Action item> — Owner: [TODO]
- [ ] <Action item> — Owner: [TODO]
```

## Proposal Readiness Check

- [ ] Problem and decision needed are clear.
- [ ] At least 2 options are presented with pros/cons.
- [ ] Recommendation is explicit with rationale.
- [ ] Trade-offs are acknowledged.
- [ ] Next steps are actionable.
