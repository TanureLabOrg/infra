# Agent Instructions

## Core Rule
Always follow issues-first workflow unless `config/workflow-mode.yml` explicitly selects another mode.

## Execution Order
1. Load context from Copilot Space when available.
2. Read repository-level instructions in `.github/copilot-instructions.md`.
3. Use spec-kit `gh-issues` extension commands to create or update all planning artifacts.
4. Create or update Epic, Architecture, Feature, and Task issues with required labels.
5. Keep acceptance criteria explicit and testable in each issue.

## Hybrid Execution Model
- Governance invariants remain in instruction files.
- Repository routing is handled by `.github/agents/repo-planning-delegate.agent.md`.
- Repository-specific overlays are handled by `.github/skills/repo-local-overrides/SKILL.md`.

## spec-kit Usage

spec-kit CLI with the `gh-issues` extension is the primary tool for structured planning.

**Setup** (run once per machine):
```bash
npm install -g @spec-kit/cli
specify extension add gh-issues --from https://github.com/TanureLabOrg/spec-kit-gh-issues/releases/latest/download/gh-issues.zip
```
Or use the included script:
```powershell
.\scripts\setup-speckit.ps1
```

**Command reference (preset entry points):**
- `speckit.spec` — Epic + Architecture issues from spec inputs
- `speckit.plan` — Feature issues from planning inputs
- `speckit.tasks` — Task issues with DoD checklists
- `speckit.sync` — Full spec → plan → tasks in one flow
- `speckit.wiki-sync` — Wiki source payload
- `speckit.start` — Implementation start: prompts user for optional branch creation, then applies default naming convention if no name is provided

**Extension internals (invoked internally via handoffs):**
- The preset routes to the `gh-issues` extension implementation internally.

> **Preset dependency**: The `hackathon-workshop` preset is distributed from the separate `spec-kit-hackathon-preset` repository and must be installed alongside the extension (`specify preset list` to verify). The preset governs interaction policy (branch prompts, planning markdown enforcement). The extension handles issue creation. If the preset is absent, the extension falls back to Spec-Kit defaults with an explicit warning.
>
> **File naming note**: Preset command files use `speckit.*` naming (e.g., `speckit.spec.md`), overriding base spec-kit commands. The extension package keeps its own internal `gh-issues.*` file pattern. Preset commands call extension logic via handoffs.

See `.github/instructions/spec-kit.instructions.md` for full details.

## Traceability
- Feature issues must reference parent Epic.
- Task issues must reference parent Feature.
- Architecture decisions must link to impacted Epic/Feature issues.

## Scope
This file applies to all work in the repository.

