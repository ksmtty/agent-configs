# Skills Inventory (`.agents/skills/`)

Universal skills installed unmodified into `.agents/skills/` apply across all repositories via a read-only config clone and read-only agent environment mounts.

## Installed External Skills (Unmodified)

### 1. Matt Pocock SDLC Stage Spine
- **Upstream:** `https://github.com/mattpocock/skills`
- **Pinned commit:** `58af1d77d729302e277e034758973e42561a63f8`
- **License:** MIT ([LICENSE-mattpocock.txt](./LICENSE-mattpocock.txt))

| Skill | Purpose |
|---|---|
| [grill-me](./grill-me/SKILL.md) | Entry wrapper that invokes `grilling` to stress-test plans or designs |
| [grilling](./grilling/SKILL.md) | Relentlessly interview the user round-by-round across the decision tree |
| [to-spec](./to-spec/SKILL.md) | Synthesize agreed requirements into a structured spec with clear test seams |
| [to-tickets](./to-tickets/SKILL.md) | Slice specs into vertical-slice, independently testable implementation tickets |
| [implement](./implement/SKILL.md) | Execute vertical-slice implementation workflows cleanly |
| [tdd](./tdd/SKILL.md) | Enforce Red → Green → Refactor test-driven development at agreed seams |
| [codebase-design](./codebase-design/SKILL.md) | Shared vocabulary for deep modules, clean seams, and testable interfaces |
| [code-review](./code-review/SKILL.md) | Audit diffs against specs, invariants, and test integrity |
| [setup-matt-pocock-skills](./setup-matt-pocock-skills/SKILL.md) | Configure a repo's issue tracker, triage labels, and domain doc layout |

### 2. Official Anthropic Engineering & Authoring Skills
- **Upstream:** `https://github.com/anthropics/skills`
- **Pinned commit:** `6e83444ffacecd38b93d1be8381967de84a427f6`
- **License:** Apache-2.0 (`LICENSE.txt` in skill folders; open-source Apache-2.0 per upstream `README.md`)

| Skill | Purpose |
|---|---|
| [skill-creator](./skill-creator/SKILL.md) | Author, test, and benchmark new `SKILL.md` packages cleanly |
| [frontend-design](./frontend-design/SKILL.md) | Build intentional, high-craft web UI layouts, typography, and components |
| [webapp-testing](./webapp-testing/SKILL.md) | Test live web applications via automated Playwright workflows |
| [doc-coauthoring](./doc-coauthoring/SKILL.md) | Structured collaborative workflow for drafting specs, ADRs, and technical docs |
| [mcp-builder](./mcp-builder/SKILL.md) | Design and build Model Context Protocol (MCP) servers cleanly |
| [web-artifacts-builder](./web-artifacts-builder/SKILL.md) | Structure and bundle multi-file interactive HTML/React web artifacts |

## Repo-Specific Skills

Skills tied to a single domain or system live inside that repository's own `.agents/skills/` directory rather than this universal repository.
