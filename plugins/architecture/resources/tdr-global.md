---
name: tdr-global
description: What a technical debt record holds, how it is numbered and dated, how it is paid off, and its row in the section 11 debt table.
---

# Technical Debt Records

Prose follows `prose.md`. Where the repository has `.devbook/architecture/`, or `.devbook/arc42/`
without it, that folder's rule governs metadata and wins over this contract on any conflict.

## What earns a record

A debt record holds one known shortcut or compromise in the system's structure that costs
something until it is paid: slower change, a quality attribute below its goal, an operational
risk. A risk that is not a shortcut the team took belongs in `11-risks-and-technical-debt.md`,
not here. A choice that was right is a decision record (`adr-global.md`), not debt.

## One record per item, numbered and dated

- The file is `tdr/<NNNN>-<slug>.md` — `tdr/0007-no-retry-budget.md`. Take the next number after the highest in the folder, and never reuse
  one.
- The metadata block carries `date`: the day the debt was logged. It never changes when the
  record is edited.
- The metadata block also carries `severity`: `low`, `medium`, `high`, or `critical`, ranking
  what the debt costs while it stands.
- Paid-off debt keeps its record: `## Paid` says when and how it was paid. Never delete one, and
  never write a workflow status into it.

## Shape, in this order

- The title, then the metadata block, then the debt in one or two sentences: what the shortcut
  is and where it lives.
- `## Why it exists` — the decision or pressure that created it, linked to its decision record
  where one exists.
- `## Impact` — what it costs today, per quality attribute, delivery, or operations it
  touches. Concrete and measurable where possible.
- `## Remediation` — each candidate fix with its trade-off, and the one chosen, if any.
- `## Paid` — only once it is paid off: the date and the change that paid it.

Link the building blocks and chapters it affects through `related`; do not restate them.

## The list

The `## Technical Debt` table in `11-risks-and-technical-debt.md` is the only list of records.
It holds one row per record, by number, paid ones included: a link to the record, the debt in
one line, and the `severity` copied from the record. Add or change the row in the same change
as the record. Everything else stays in the record.

Give `tdr/` no index document. Where an earlier release left one, move what it explains into the
chapter and delete it.
