---
name: create-technical-debt-record
description: "Log a technical debt item as a numbered, dated record with its origin, impact, and remediation options, or mark one paid. Use when: a known shortcut in the system's structure needs capturing or tracking, or debt has been paid off. DO NOT USE FOR: a risk that is not a shortcut the team took (section 11), or a choice that was right (a decision record)."
---

# Create Technical Debt Record

Apply [tdr-global.md](../../resources/tdr-global.md) and [prose.md](../../resources/prose.md).

## Inputs

- The shortcut and where it lives.
- Why it was taken, what it costs, and the candidate fixes.

## Workflow

1. Find the records folder: `tdr/` in `.devbook/architecture/` when that exists, else in
   `.devbook/arc42/`, and read that folder's rule; with neither, ask for a path.
2. Read the `## Technical Debt` table in `11-risks-and-technical-debt.md`, and the `tdr/` folder
   for a record the table misses. If a record already covers the item, update it instead of
   opening a second one.
3. New item: take the next number, create `tdr/<NNNN>-<slug>.md` in the contract's shape, and
   set `date` to today and `severity` to what the debt costs while it stands.
4. Paid item: add `## Paid`.
5. Add or change the record's row in that table, per "The list" in the contract, creating the
   section or the chapter if it is missing. When the table was missing, add a row for every
   record in `tdr/`, and retire a leftover index and any link to it per "The list".

## Output

The changed record and its section 11 row, and one line naming the record number and what changed.
