# Customization Pack Compatibility

This repository follows the central customization-pack contract.

## Policy
- Keep this repository pinned to an approved pack version.
- Apply migration notes before changing pinned version.
- Run fallback and routing checks after each upgrade.

## Required Local Assets
- .github/copilot-instructions.md
- .github/agents/repo-planning-delegate.agent.md
- .github/skills/repo-local-overrides/SKILL.md
- .github/instructions/spec-kit.instructions.md
- .github/instructions/issues-first.instructions.md
- .github/instructions/mode-switch.instructions.md

## Upgrade Flow
1. Read central release notes.
2. Apply local compatibility changes.
3. Validate planning flows and fallback guardrail.
4. Roll back if critical checks fail.
