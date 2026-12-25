---
name: adr-global
description: What a decision record holds, its one-file-per-concern shape, how a new decision or a proposal changes it, and the adr/ index.
---

# Decision Records

Prose follows `prose.md`. Where the repository has `.devbook/architecture/`, or `.devbook/arc42/`
without it, that folder's rule governs metadata and wins over this contract on any conflict.

## What earns a record

A decision record holds a choice whose reversal costs a migration — of code, of data, or of
the domain model's language: a storage engine, an API style, an integration protocol, a
hosting model, a runtime or framework, how packages are built, an aggregate or consistency
boundary. A choice reversible with a find-and-replace is not a record.

Naming, folder layout, process, ownership, and how a document is written are not records.
State the reason in a sentence in the rule, chapter, or bounded context that states the
choice, and open no record.

## One record per concern

- The file is the concern: `adr/<NNNN>-<concern>.md` — `adr/0001-storage.md`, `adr/0002-api.md`.
  The number belongs to the concern, so a new decision keeps it. It always describes the standing choice.
- A new decision on a covered concern rewrites that record: the choice, `## Why`, and
  `## Rejected` are brought in line, and a row is added to its history. Open a new file only
  for a concern no record covers.
- Two concerns always decided together are one record; a record growing a second subject is
  two.
- A concern the system no longer has says so in its standing choice and a history
  row. Never delete a record.

## Shape, in this order

- The title, then the metadata block, then the standing choice in one or two sentences,
  at most 100 words.
- `## Why` — the reasons that carry the choice today.
- `## Rejected` — each alternative considered and why it lost.
- `## Consequences` — what the choice costs and the risks it accepts; omit it when there are
  none.

Each `##` section carries its own metadata block when the folder rule asks for one.

## History

A table `| Date | Change | Why |`, newest first, one row per decision. The bottom row is the
concern's first choice. The record's `date` field carries the newest row's date. The rule the
repository delivers, under `.agents/rules/` or a host's wrapper of it, decides where the table lives:

- `devbook-architecture`: in `adr/history/`, at the record's path below `adr/` —
  `adr/history/0001-storage.md` for `adr/0001-storage.md` — titled `# <record title> History`, its
  `related` naming the record. Create it with a new record's first row, and move it with its
  record. The record holds no `## History` section and no link to the file, and the file takes no
  number of its own. Open it only when the decision is reopened or the question is how it came to
  stand.
- Any other rule, or none: in the record's own `## History`, its last section.

## Proposals

A proposed change lives in the concern's record, on the branch of its pull request, as a
`## Proposed` section stating the candidate choice against the standing one. Decided, fold it
into the choice and a history row and remove the section; declined, add a history row saying
so and remove the section. Never write a proposal as a separate document.

## The index

`adr/README.md` carries `index: root` in its metadata and lists every concern with its
standing choice in one line, linked. Update it in the same change as the record.
`09-architecture-decisions.md` links to the index and restates nothing.
