# 11. Risks and Technical Debt

```meta
```

A risk may still happen; a debt is a shortcut already taken. Each debt has its own record in
`tdr/`, with a number and the date it was logged.

## Risks

```meta
related: [".devbook/architecture/08-crosscutting-concepts.md#one-file-two-hosts"]
```

### A host changes its plugin contract

```meta
```

- **Why it matters:** One file serves both hosts only because each ignores what it does not
  know. If a host starts to reject unknown keys or tool names, or changes where it discovers
  hooks, assets break without warning. The dead `SessionStart` prompt hooks showed that a
  failure can be silent.
- **What limits it:** The checker encodes every difference found so far. No workflow runs
  `claude plugin validate`, and only the rule for a function-hook module asks for it:
  [claude plugin validate](../ai/03-checking.md#claude-plugin-validate).

### The tool map goes stale

```meta
```

- **Why it matters:** A host renames or adds a tool id. Agents then lose the capability in one
  host while the checker stays green.
- **What limits it:** The checker fails on an unmapped Copilot id, and MCP servers are granted
  whole so renamed tools keep working.

## Technical Debt

```meta
related: [".devbook/architecture/tdr/0001-body-budgets-reported.md", ".devbook/architecture/tdr/0002-tool-ids-in-prose-unchecked.md", ".devbook/architecture/tdr/0003-dashboard-code-copied.md"]
```

| # | Debt | Severity |
| --- | --- | --- |
| [1](tdr/0001-body-budgets-reported.md) | The checker reports an asset over its body budget but does not fail it. | medium |
| [2](tdr/0002-tool-ids-in-prose-unchecked.md) | The checker never looks for host-specific tool names in an agent's prose. | low |
| [3](tdr/0003-dashboard-code-copied.md) | Both host plugins carry copies of the dashboard modules, and no check keeps them equal. | medium |
