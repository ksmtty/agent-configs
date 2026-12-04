---
title: Adapted Engineering Constitution
document_class: AUTHORITATIVE
status: APPROVED
owner: repo-owner
version: "1.0"
authoritative: true
approved_date: 2026-12-04
rule_tier: MANDATORY_CHALLENGEABLE
date: 2026-12-03
---

# Adapted Engineering Constitution (On-Demand Reference)

> **STATUS: APPROVED** — Approved by the repository owner on 2026-12-04 (`rule_tier: MANDATORY_CHALLENGEABLE`). Loaded on demand alongside the ≤ 10 `always_on` invariants in `AGENTS.md`.

1. **Change Control & Precedence (`EC-001`–`EC-003`, `EC-042`):** Follow the six-tier normative hierarchy (`AGENTS.md` + Constitution → Approved Architecture/Specs → Accepted ADRs + `TECH_BASELINE.md` + License Policy → Contracts → Standards → Skills/CI). Research notes, derived graphs, and inline code comments are strictly non-authoritative.
2. **Search & Config First (`EC-004`, `EC-005`, `EC-040`):** Search existing modules and configuration before adding code, knobs, or dependencies.
3. **Data & Idempotency Hygiene (`EC-009`, `EC-015`, `EC-016`):** Never silently treat missing values as zero; keep scripts, migrations, and setup idempotent; label synthetic test fixtures explicitly.
4. **Experiment Isolation (`EC-017`–`EC-021`):** Enforce one-way dependencies (`experiments → app` allowed; `app → experiments` blocked mechanically in CI).
5. **Distribution-Keyed License Policy (`EC-023`–`EC-025`):** Use permissive licenses (MIT/BSD/Apache-2.0/ISC) for distributed/commercial software; GPL-3.0 is allowed for private self-hosted network services without client forks. Enforce mechanically (`cargo-deny`, `pip-licenses`, `license-checker`).
6. **Data Egress, Secrets & Privacy (`EC-027`–`EC-029`):** Never commit plaintext secrets (`SOPS` + `age` for encrypted infra secrets). Respect each repo's `data_class` (`local_only` default); never leak private repos to cloud endpoints.
7. **Controlled Technology Baseline (`EC-030`):** Follow each repository's `TECH_BASELINE.md`; obtain explicit approval before introducing new frameworks, ORMs, or major dependencies.
8. **No Speculative Infrastructure (`EC-031`, `EC-032`):** Earn complexity only from measured bottlenecks within the operator's upkeep budget.
9. **Git/CI Authority & Transparent Review (`EC-035`–`EC-041`):** Keep CI definitions protected from autonomous writes, preserve test integrity, target ~400-line MRs (splitting into 2+ MRs rather than hiding work or over-summarizing), and keep code comments minimal (non-obvious *why* only).
10. **Mechanical Enforcement Over Prose:** Promote repeated agent mistakes into linters, strict types, or CI gates rather than growing `AGENTS.md`.
