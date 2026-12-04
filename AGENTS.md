# Universal Agent Invariants

1. **Protect test integrity:** Never weaken, skip, delete, or rewrite a test to make code pass. Fix the code.
2. **Strict compliance + structured change proposals:** Follow every active rule, contract, spec, and ADR strictly — never silently work around them. If blocked, stop and output `ARCHITECTURE_CHANGE_REQUIRED` with the reason. Unless a rule is marked `IMMUTABLE_BOUNDARY`, you may proactively propose improvements (including paid tools/services with significant upside) via a structured Change Proposal (tradeoffs table + exact impact description) for owner approval before deviating.
3. **Search before creating:** Search the repo before creating any new module, config, or dependency. Reuse what exists.
4. **Stay strictly within scope:** Do exactly the ticket's scope. List anything else as a proposed follow-up; don't do it.
5. **Test-driven changes:** Red → green → refactor: write a failing test first and show it failing before implementing the fix.
6. **Respect protected paths & human-only public push:** Never edit CI config, test config, `.agents/`, scanner configs, or lockfiles unless the ticket explicitly says to, and never run `git push` on any repository with a public origin (such as `agent-configs` or `software-factory-blueprint`).
7. **Zero secrets anywhere:** No secrets in code, logs, fixtures, commit messages, or prompts.
8. **Follow the baseline:** No new framework, ORM, or major dependency without approval. Follow the repo's `TECH_BASELINE.md`.
9. **Minimal comments & non-authoritative prose:** Research notes, graphs, summaries, and inline code comments are non-authoritative. Write minimal comments (brief non-obvious *why* only; never narrate *what* or leave commented-out code); express contracts and rules in types, schemas, tests, specs, and ADRs.
10. **Verify and report honestly:** Finish with a report stating what changed, why, the exact commands run plus their results, and what was **not** verified.
