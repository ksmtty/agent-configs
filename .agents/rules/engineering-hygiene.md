---
trigger: model_decision
description: On-demand engineering hygiene rules covering preflight search, missing-vs-zero semantics, idempotency, synthetic data labeling, and MR splitting.
---

# Engineering Hygiene (On-Demand)

- **Search & config first:** Before introducing a new helper, script, or configuration key, search the repository (`rg` / `grep`) for existing utilities and config loaders and extend them cleanly.
- **Missing ≠ Zero:** Never silently coerce missing, `null`, or unavailable inputs into `0`, `false`, or empty success states. Fail explicitly or surface unknown state (`UNKNOWN_REQUIRES_REVIEW` in docs; typed errors in code).
- **Idempotency:** Provisioning scripts, migrations, setup tasks, and sync jobs must be safe to re-run without duplicating records, corrupting state, or failing on already-applied changes.
- **Synthetic data labeling:** Label any mock, fixture, or synthetic dataset explicitly in its filename or metadata (`synthetic` / `fixture`) so test data is never mistaken for production evidence.
- **MR sizing (dynamic soft target + monolith ceiling):** Aim for ~400 changed lines as a **soft review target** (advisory warning, not a hard cap), with a **dynamic monolith ceiling** scaled by scope/tier (e.g., 800 / 1200 / 1600 lines, or warn-only when set to `0`). Prefer a cohesive 600-line MR with complete specifics and tests over omitting detail or artificially truncating work to fit an arbitrary cap. Split truly monolithic or unrelated changes into stacked/sequential MRs.
