---
title: Document Governance Standard V1
document_class: CONTROLLED_STANDARD
status: APPROVED
owner: repo-owner
version: "1.0"
authoritative: true
approved_date: 2026-12-04
rule_tier: MANDATORY_CHALLENGEABLE
date: 2026-12-03
---

# Document Governance Standard V1

> **STATUS: APPROVED** — Approved by the repository owner on 2026-12-04 (`rule_tier: MANDATORY_CHALLENGEABLE`).

## §1. Normative vs. Non-Normative Document Classes

Every governed Markdown document declares `document_class` in YAML frontmatter:

- **Normative classes** *(authoritative once approved)*:
  - `AUTHORITATIVE` — Core architecture, specs, ADRs, baselines, and policies.
  - `CONTROLLED_CONTRACT` — JSON Schemas, APIs, ports (`NotifierPort`), and design systems.
  - `CONTROLLED_STANDARD` — Execution checklists, governance standards, TDD/review/CI gates.
- **Non-normative classes** *(NEVER mounted inside autonomous `cage` VMs)*:
  - `RESEARCH` — Probe logs, exploratory notes (`docs/research/`).
  - `HISTORICAL_RECORD` — Session logs, environmental facts (`docs/history/`).
  - `SUPERSEDED` — Replaced decisions retained strictly for lineage.
  - `UNKNOWN_REQUIRES_REVIEW` — Unverified claims awaiting empirical checks.
  - `DRAFT` — Work-in-progress not yet submitted for approval.

## §2. Unverifiable Claims (`UNKNOWN_REQUIRES_REVIEW`)

Any empirical claim not yet verified against live tools, hardware, or documentation MUST be tagged `UNKNOWN_REQUIRES_REVIEW` with a concrete verification step rather than guessed as fact.

## §6. Supersession Lineage (`SUPERSEDED`)

Replaced decisions, rules, or architecture sections are marked `SUPERSEDED` with an explicit pointer to their successor rather than silently erased, preserving auditability without leaving old constraints active.

## §11. Exact Wording Preservation

Contract boundaries, safety thresholds, and approved acceptance criteria MUST preserve exact normative wording when referenced across specs, checklists, and CI checks.

## §12. Promotion Rule (`RESEARCH` → Normative)

Information in `RESEARCH` or derived artifacts (LLM summaries, graphs) NEVER auto-promotes to normative authority. A human MUST read the underlying content and explicitly approve an ADR, spec, or rule update.

## §14. Explicit Human Approval

No `DRAFT` or `PROPOSED` standard, spec, or ADR becomes binding (`status: APPROVED`, `authoritative: true`) until explicitly approved by the repository owner.

## §15. Rule Enforcement Tiers (`rule_tier`)

- **`MANDATORY_CHALLENGEABLE` (Default):** Agents MUST obey the rule during execution; proposed improvements require a structured Change Proposal (tradeoffs table + exact impact description) for owner approval.
- **`IMMUTABLE_BOUNDARY`:** Owner-locked hard boundary; agents enforce strictly without proposing revisions.
