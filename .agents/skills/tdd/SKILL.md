---
name: tdd
description: Test-driven development. Use when the user wants to build features or fix bugs test-first, mentions "red-green-refactor", or wants integration tests.
---

# Test-Driven Development

TDD is the red → green loop. This skill is the reference that makes that loop produce tests worth keeping: what a good test is, where tests go, the anti-patterns, and the rules of the loop. Every section applies on every cycle: consult them before and during the loop, not after.

When exploring the codebase, read `GLOSSARY.md` (if it exists) so test names and interface vocabulary match the project's domain language, and respect ADRs in the area you're touching.

## What a good test is

Tests verify behavior through public interfaces, not implementation details. Code can change entirely; tests shouldn't. A good test reads like a specification: "user can checkout with valid cart" tells you exactly what capability exists, and it survives refactors because it doesn't care about internal structure.

See [tests.md](tests.md) for examples and [mocking.md](mocking.md) for mocking guidelines.

## Seams: where tests go

A **seam** is the public boundary you test at: the interface where you observe behavior without reaching inside. Tests live at seams, never against internals.

**Test only at pre-agreed seams.** Before writing any test, write down the seams under test and confirm them with the user. No test is written at an unconfirmed seam. You can't test everything, so agreeing the seams up front is how testing effort lands on the critical paths and complex logic instead of every edge case.

Ask: "What's the public interface, and which seams should we test?" Give each proposed seam a one-line note on what it catches and what it misses.

When the shape of that interface is itself in question (how deep the module is, where the seam belongs, what the interface should expose), call the Skill tool with "codebase-design" for the vocabulary. It is the shared source of the module, interface, depth, seam, adapter, leverage and locality terms, and it is a reference to consult, not a session to run.

## Test Honesty & Adversarial Seams

- **No raw substring assertions on structured formats:** Never verify YAML, JSON, XML, TOML, firewall rulesets, or shell/CI pipelines solely with `"foo" in raw_text`. Parse with a real parser (`yaml.safe_load`, `xml.etree.ElementTree`, `tomllib`, or a chain/AST parser) and assert structural placement, precedence, and absence of bypasses — or run the real binary (`git`, `gitleaks`, loopback HTTP server, `nft -c`) against throwaway fixtures.
- **Adversarial & Edge-Case Matrix (mandatory for any guard, parser, or security boundary):** Before calling a suite complete, write red-first tests for:
  1. **Malformed, missing, and non-finite inputs (`missing != zero`):** `None`, `""`, `"nan"`, `inf`/`-inf`, out-of-range values, non-UTF-8 bytes, and missing external tools/binaries must fail closed rather than defaulting to `0` or `allow`.
  2. **Domain bypass vectors:** renames (`--no-renames`), symlinks and multi-hop symlink chains, repo-controlled ignore files or inline suppression comments, commit history vs `HEAD`, and rule ordering/precedence.
  3. **Real-fixture execution over circular mocks:** Exercise real tools/scripts inside `TemporaryDirectory` repos or loopback servers instead of mocking a tool to return the exact string your parser expects.
- **Mutation sanity check:** Before declaring green, verify that commenting out or weakening the core guard condition causes at least one test to fail (and run `mutmut`/`stryker` + `hypothesis` property tests where installed).
- **Discovery integrity:** Test filenames must match the runner's discovery pattern (e.g., `test_*.py`) and execute from one top-level command (`make test`) that fails if `0` tests run.

## Anti-patterns

- **Implementation-coupled**: mocks internal collaborators, tests private methods, or verifies through a side channel (querying the database instead of using the interface). The tell: the test breaks when you refactor but behavior hasn't changed.
- **Tautological**: the assertion recomputes the expected value the way the code does (`expect(add(a, b)).toBe(a + b)`, a snapshot derived by hand the same way, a constant asserted equal to itself), so it passes by construction and can never disagree with the code. Expected values must come from an independent source of truth: a known-good literal, a worked example, the spec.
- **String-grep / circular mock theater**: asserts a keyword exists anywhere in generated text (passing even if commented out or in the wrong chain) or mocks a CLI tool to echo what the parser expects.
- **Horizontal slicing**: writing all tests first, then all implementation. Bulk tests verify _imagined_ behavior: you test the _shape_ of things rather than user-facing behavior, the tests go insensitive to real changes, and you commit to test structure before understanding the implementation. Work in **vertical slices** instead: one test → one implementation → repeat, each test a **tracer bullet** that responds to what the last cycle taught you.

## Rules of the loop

- **Red before green.** Write the failing test first, then only enough code to pass it. Don't anticipate future tests or add speculative features.
- **One slice at a time.** One seam, one test, one minimal implementation per cycle.
- **Refactoring is not part of the loop.** It belongs to the review stage (see the `code-review` skill), not the red → green implementation cycle.
