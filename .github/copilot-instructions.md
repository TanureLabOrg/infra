Repository workflow is issues-first by default.

Execution model is hybrid:
- Always-on governance in instruction files
- Repository orchestration via `.github/agents/repo-planning-delegate.agent.md`
- Repository-specific operational overlays via `.github/skills/repo-local-overrides/SKILL.md`

Use central customization-pack policy as source of truth for compatibility and upgrade behavior.

Before planning or coding:
1. Retrieve shared context from the solution Copilot Space when available.
2. Apply repository policy from `config/workflow-mode.yml`.
3. Use issue forms and labels to structure all new work.

Requirements:
- Every Epic, Feature, Task, and Architecture issue must include acceptance criteria.
- Architecture issue is required for cross-cutting decisions.
- Feature issues must reference Epic; Task issues must reference Feature.

Fallback behavior:
If Copilot Space is unavailable, read central solution context from the configured central repository using GitHub MCP.
In fallback mode, local planning may continue, but cross-repository mutations require topology confirmation first.
