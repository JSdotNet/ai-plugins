---
name: wip-ideas
description: Quality standards for idea artifacts in the .wip convention.
---

# Idea Writing Instructions

## Purpose

- Apply these rules to idea artifacts stored in `.wip/ideas/*.md`.

## Location and Naming

- Use filename pattern: `idea-<short-title>.md`.
- Keep titles concise and outcome-oriented.

## Required Structure (in order)

1. `# Idea: <Working title>`
2. `## Summary`
3. `## Problem and Audience`
4. `## Value Hypothesis`
5. `## Initial Scope`
6. `## Assumptions and Open Questions`
7. `## Next Step`

## Section Rules

### Summary

- Max 2-3 sentences.
- State what the idea is and why it matters now.

### Problem and Audience

- Identify the main pain point.
- Name primary audience or stakeholder group.

### Value Hypothesis

- Make the statement testable.

### Initial Scope

- Include:
  - `In scope`
  - `Out of scope`

### Assumptions and Open Questions

- List every unknown.
- Use `[TODO: clarify]` for unresolved items.

### Next Step

- Choose one clear path:
  - Continue lightweight refinement
  - Prepare epic draft
  - Request analyst deep dive
  - Stop without creating work items

## Conciseness Rules

- Target one page per idea.
- Use short paragraphs and one-line bullets.
- Leave architecture and implementation detail out unless the person asks for it.

## Idea Template

```md
# Idea: <Working title>

## Summary

<2-3 sentences on what this is and why it matters>

## Problem and Audience

- **Problem:** <main pain point>
- **Audience:** <primary user group or stakeholder>

## Value Hypothesis

If we <do X>, then <audience> will <achieve Y>, resulting in <measurable outcome>.

## Initial Scope

- In scope:
  - <item>
- Out of scope:
  - <item>

## Assumptions and Open Questions

- <Assumption or question> [TODO: clarify]

## Next Step

- [ ] Continue lightweight refinement
- [ ] Prepare epic draft
- [ ] Request analyst deep dive
- [ ] Stop without creating work items
```

## Idea Readiness Check

- [ ] Problem and audience are clear.
- [ ] Value hypothesis is stated.
- [ ] Scope boundaries are visible.
- [ ] Key assumptions/questions are explicit.
- [ ] Next step is unambiguous.
