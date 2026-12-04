# `agent-configs`

Universal agent practices, rules, skills, lifecycle guardrails, and governance standards applied across every repository.

- **Always-on invariants:** [AGENTS.md](./AGENTS.md) (capped at 10 invariants)
- **On-demand rules:** [.agents/rules/](./.agents/rules/) (`trigger: model_decision`)
- **External & shared skills:** [.agents/skills/README.md](./.agents/skills/README.md)
- **Accident guardrails:** [.agents/hooks.json](./.agents/hooks.json) *(prevent accidents only — never a security boundary)*
- **Governance standards:** [docs/governance/](./docs/governance/)

## Deployment Model

This repository holds **zero** server topology, **zero** secrets, and **zero** untrusted research notes.

- **Desktop:** Point `~/.gemini/config/` at a timer-refreshed **read-only clone** at `~/.local/share/agent-configs-ro` (never a read-write symlink from interactive child repos).
- **Autonomous `cage` VMs:** Mount `.agents/` read-only inside the isolated VM.
- **Repo-specific overrides:** Repositories with domain-specific rules (such as an infrastructure or application repository) add a concise repo-local `AGENTS.md` or `.agents/` overlay.

## License

Repository-authored configuration, rules, hooks, and governance documentation are licensed under the [MIT License](./LICENSE). Vendored third-party skills under `.agents/skills/` retain their respective `LICENSE.txt` notices.
