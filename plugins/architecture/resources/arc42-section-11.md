---
name: arc42-section-11
description: What arc42 section 11, Risks and Technical Debt, holds — a prioritized risk register and a table with one row per technical debt record — its inputs, and its output template.
---

# arc42 Section 11: Risks and Technical Debt

Section 11 makes the known risks visible and lists the technical debt records.

## Rules

- Record the known risks honestly, each with its probability, impact, mitigation,
  contingency, owner, and review date.
- Prioritize with the risk matrix (probability × impact) rather than marking everything
  critical.
- List every debt record in the `## Technical Debt` table, one row each, per "The list" in
  `tdr-global.md`. Log a new one with the `create-technical-debt-record` skill.
- Keep probability and impact specific enough to compare, and refresh the assessment on its
  review dates.
- Lean: the register table with a one-line mitigation per risk, and the debt table.

- Probability: Very Low < 10%, Low 10–30%, Medium 30–60%, High 60–90%, Very High > 90%.
- Impact: Low, a minor inconvenience; Medium, noticeable; High, significant disruption;
  Critical, system failure.

## Inputs

The system, its known technical, organizational, and external risks with probability and
impact, the mitigation plans, and the path to `tdr/`.

## Output

```markdown
# 11. Risks and Technical Debt

## Risks

| ID | Risk | Probability | Impact | Priority | Status |
| --- | --- | --- | --- | --- | --- |
| R-001 | <Risk> | <High> | <High> | <Critical> | <Under Observation> |

### R-001: <Risk>

<What could happen, its category, and the building blocks it touches.>

- **Prevention:** <reduce likelihood>
- **Containment:** <reduce impact>
- **Contingency:** <plan if it occurs>
- **Owner:** <name or role> · **Review:** <date>

## Technical Debt

| # | Debt | Severity |
| --- | --- | --- |
| [7](tdr/0007-no-retry-budget.md) | <The debt in one line> | <medium> |
```

Status is one of New, Under Observation, Mitigated, Occurred, Closed.

## Relationship to other sections

Goals from 1.2 and scenarios from 10 that cannot be met, and conflicting constraints from 2,
are risks here.
