---
name: arc42-global
description: 'Defines global rules and quality standards for arc42 architecture documentation.'
---

# arc42 Architecture Documentation - Global Instructions

Prose follows `prose.md`. Where the repository has `.devbook/architecture/`, or `.devbook/arc42/`
without it, that folder's rule governs file names, metadata, and structure, and wins over
this contract on any conflict. Each section's content, inputs, and output template live in `arc42-section-NN.md`, one file per section.

## Economy

- Every section is optional. Write a chapter only when it has real content, in whatever order
  the project needs; the reading order 1 to 12 is for readers, not for authoring.
- Prefer the abstract over the detailed, and an aggregate over every element. Detail that the
  code already shows belongs in the code.
- Correctness outranks completeness: mark an unconfirmed fact as an assumption, never write it
  as settled.

## Detail level

Without a level from the user or the brief, match the existing chapters, else use ESSENTIAL.

| Level | Covers |
| --- | --- |
| LEAN | 1.2 quality goals, 3 context, 5 Level 1, 9 decisions, 12 glossary; one to three pages per section |
| ESSENTIAL | LEAN plus 1.1 requirements overview, 1.3 stakeholders, 2 critical constraints, 4 solution strategy |
| THOROUGH | All twelve sections, deeper building-block levels, full quality scenarios and deployment detail |

## Diagrams

With `workspace.dsl` in that folder, C4, deployment, and cross-element runtime diagrams are
views of that workspace, embedded per `diagram-output.md`, and a template's Mermaid fence stands
for that embed. Otherwise draw each diagram as a Mermaid fence inside its chapter with the matching diagram skill —
`c4-diagram-generator`, `sequence-diagram-generator`, `state-diagram-generator`,
`deployment-diagram-generator` — per `diagram-output.md`. Where a section template shows a
diagram, it is never a link to an image file. One topic per diagram.

## Cross-section consistency

Reconcile these on every change, and report each mismatch you cannot settle:

- Every 1.2 quality goal has a strategy in 4 and scenarios in 10; every scenario in 10 traces
  back to a goal.
- Sections 4, 5, 7, and 8 respect every constraint in 2.
- The external interfaces and the system boundary in 3 match Level 1 in 5.
- The participants in 6 and the hosted components in 7 are the building blocks of 5.
- A goal or scenario that cannot be met, or a constraint that conflicts, is a risk in 11.
- Section 9 links the `adr/` index and restates no record. Section 11 lists every debt record
  in one row, its severity matching the record's.
- The terms in 12 match the ubiquitous language of the domain model where one exists.
