---
name: domain-documentation-structure
description: Where domain design artifacts are written, and which convention owns their structure.
---

# Domain Documentation Structure Instructions

## Purpose

Say where domain artifacts land. It does not restate their structure: when the repository has
a `.devbook/domain/` folder, that folder's own rule file is the single owner of the layout, the
chapter set, and the metadata, and a second spec here would only drift from it.

## When The Repository Has A Domain Folder

Read that folder's own rule file before writing: `devbook-domain.md`, under `.agents/rules/`, or
the wrapper of the same name under `.claude/rules/` or `.github/instructions/`. It names the
files, chapters, and metadata. Then look at one existing context for how the rule is applied.

The skills here name an artifact, and the folder rule decides its file. Where the repository also
has `workspace.dsl` in `.devbook/architecture/`, or in `.devbook/arc42/` without that folder,
strategic design lives in that C4 workspace, not in `domain/`:

| Artifact in a skill | With the C4 workspace |
| --- | --- |
| Bounded context, Service or Module | The `container` or `component` element that hosts it, named in `c4` in its `context.md` |
| Relationship between contexts | A relationship whose description opens with the pattern: `"ACL: reads the order total"` |
| Subdomain class | The tag `Core`, `Supporting`, or `Generic` on the element |
| Context map, subdomain landscape, interaction overview | A view of the workspace, embedded once in a chapter of that folder; never Mermaid |
| Flow across contexts | A `dynamic` view, embedded in the runtime view chapter |
| Flow or lifecycle inside one context | Mermaid, opening the chapter of what moves |

That folder's rule, `devbook-architecture.md` or `devbook-arc42.md`, covers the
workspace. Never create a `context-map.md` or a `flow.md` in a folder whose rule does not name it.

## When It Does Not

Use the path the brief names, else `docs/domain/`, and keep the same shape one level flatter: a
`context-map.md` overview plus one kebab-case file per bounded context, cross-linked, each
opening with `title`, `context`, and `last-updated` frontmatter.

## Either Way

- File names kebab-case. Aggregate names PascalCase as the ubiquitous language uses them.
  Domain events PascalCase and past tense — `OrderPlaced`.
- Terms as domain experts actually say them, with synonyms recorded as aliases rather than as
  separate terms.
- Adding a context adds its folder or file and updates the context map. Modifying
  one touches only that context and the cross-references that name it.
- Record unresolved domain decisions explicitly rather than resolving them by invention.
