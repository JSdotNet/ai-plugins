---
name: domain-event-flow-diagram
description: 'Generate Mermaid sequence diagrams of how domain events flow from commands through aggregates and policies, within or across bounded contexts. Use when: visualising the event flow of a business process once its commands, events, and policies are known. DO NOT USE FOR: a technical runtime call chain (architecture:sequence-diagram-generator).'
---

# Domain Event Flow Diagram

## Inputs

- The bounded contexts' `domain.md` with commands, domain events, and policies, and
  the context map for flows that cross contexts.
- Optionally, a named business process to focus on.

## Workflow

1. Read [ddd-global.md](../../resources/ddd-global.md) and
   [ddd-diagram.md](../../resources/ddd-diagram.md).
2. Take the scope from the brief: one process, a cross-context flow, or every significant
   process. When it names none, draw the core process and list the others.
3. Per process, trace actor → command → aggregate → domain event → policy → next command.
4. Draw one `sequenceDiagram` per process — never two unrelated processes in one — per the
   Event Flow Diagram Conventions in ddd-diagram.md: `Context::Aggregate` participants, the
   arrow table for commands, events, and policy triggers, and a `Note over` at every bounded
   context transition.
5. Land each where the flow rows of the structure contract say; without a domain folder, in the
   file of the context where the process starts, per
   [domain-documentation-structure.md](../../resources/domain-documentation-structure.md), and
   generate the SVG per "Landing and SVG" in ddd-diagram.md.
