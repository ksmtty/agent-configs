---
trigger: model_decision
description: On-demand engineering hygiene rules covering preflight search, missing-vs-zero semantics, idempotency, synthetic data labeling, and MR splitting.
---

# Engineering Hygiene (On-Demand)

- **Search & config first:** Before introducing a new helper, script, or configuration key, search the repository (`rg` / `grep`) for existing utilities and config loaders and extend them cleanly.
- **Missing ≠ Zero:** Never silently coerce missing, `null`, or unavailable inputs into `0`, `false`, or empty success states. Fail explicitly or surface unknown state (`UNKNOWN_REQUIRES_REVIEW` in docs; typed errors in code).
- **Idempotency:** Provisioning scripts, migrations, setup tasks, and sync jobs must be safe to re-run without duplicating records, corrupting state, or failing on already-applied changes.
- **Synthetic data labeling:** Label any mock, fixture, or synthetic dataset explicitly in its filename or metadata (`synthetic` / `fixture`) so test data is never mistaken for production evidence.
- **MR slicing (~400-line target):** Keep merge requests small and vertical (~400-line diff cap) so human review stays ≤ 15 minutes. **Never hide work, omit implementation detail, or over-summarize** to fit under 400 lines; when a task legitimately exceeds ~400 lines, split it into **2 or more small, sequential/stacked MRs** (as many slices as needed).
