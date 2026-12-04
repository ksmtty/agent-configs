---
trigger: model_decision
description: Required format whenever proposing a change to an existing rule, ADR, paid tool/service, or architectural constraint.
---

# Change Proposal Protocol

Every rule, governance standard, and ADR belongs to one of two enforcement tiers:

- **`MANDATORY_CHALLENGEABLE` (Default at bootstrap):** You MUST follow the rule as written during execution — never silently bend or bypass it. However, if you identify a meaningfully better approach (including a paid tool/service that offers a significant positive improvement), present a structured Change Proposal to the owner and wait for explicit approval before applying it.
- **`IMMUTABLE_BOUNDARY` (Owner-locked):** Enforce strictly without proposing revisions.

## Required Change Proposal Format

1. **Current Rule / ADR vs. Proposed Change:** Name the exact rule, ADR, or constraint and state the proposed change concisely.
2. **Tradeoffs Table:**

| Dimension | Current Approach | Proposed Change |
|---|---|---|
| Benefits | ... | ... |
| Downsides / Risks | ... | ... |
| Maintenance / Upkeep | ... | ... |
| Cost / Quota Impact | ... | ... |

3. **What Would Change:** List the exact files, workflows, checks, or behaviors that would change if approved.
