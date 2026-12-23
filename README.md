# `agent-configs`

Universal agent practices, rules, skills, lifecycle guardrails, and governance standards applied across every repository.

- **Always-on invariants:** [AGENTS.md](./AGENTS.md) (capped at 10 invariants)
- **On-demand rules:** [.agents/rules/](./.agents/rules/) (`trigger: model_decision`)
- **Agent personas:** [.agents/personas/](./.agents/personas/) (triage, plan, implement, QA, advisory security/deps, adversarial review)
- **External & shared skills:** [.agents/skills/README.md](./.agents/skills/README.md)
- **Accident guardrails:** [.agents/hooks.json](./.agents/hooks.json) *(prevent accidents only — never a security boundary)*
- **Governance standards:** [docs/governance/](./docs/governance/)

## Credits & Upstream Skills

Third-party skills vendored verbatim under [.agents/skills/](./.agents/skills/) remain the work of their respective authors:

- **Matt Pocock** — [`mattpocock/skills`](https://github.com/mattpocock/skills) (pinned commit `58af1d77d729302e277e034758973e42561a63f8`, MIT License — [LICENSE-mattpocock.txt](./.agents/skills/LICENSE-mattpocock.txt)): SDLC workflow and design skills (`grill-me`, `grilling`, `to-spec`, `to-tickets`, `implement`, `tdd`, `codebase-design`, `code-review`, `setup-matt-pocock-skills`).
- **Anthropic** — [`anthropics/skills`](https://github.com/anthropics/skills) (pinned commit `6e83444ffacecd38b93d1be8381967de84a427f6`, Apache-2.0 License): engineering, UI, MCP, and authoring skills (`skill-creator`, `frontend-design`, `webapp-testing`, `doc-coauthoring`, `mcp-builder`, `web-artifacts-builder`).

## Deployment Model

This repository holds **zero** server topology, **zero** secrets, and **zero** untrusted research notes.

- **Desktop:** Point `~/.gemini/config/` at a timer-refreshed **read-only clone** at `~/.local/share/agent-configs-ro` (never a read-write symlink from interactive child repos).
- **Autonomous `cage` VMs:** Mount `.agents/` read-only inside the isolated VM.
- **Repo-specific overrides:** Repositories with domain-specific rules (such as an infrastructure or application repository) add a concise repo-local `AGENTS.md` or `.agents/` overlay.

## License

Repository-authored configuration, rules, hooks, and governance documentation are licensed under the [MIT License](./LICENSE). Vendored third-party skills under `.agents/skills/` retain their respective upstream license notices ([LICENSE-mattpocock.txt](./.agents/skills/LICENSE-mattpocock.txt) for Matt Pocock's skills and per-folder `LICENSE.txt` files for Anthropic's skills).
