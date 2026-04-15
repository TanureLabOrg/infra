# hackathon-repo-template

Template repository for solution repos (frontend, backend, infra, shared) in an issues-first, spec-driven workflow.

## Defaults
- Workflow mode: `issues-first`
- Primary planning artifacts: GitHub Issues and GitHub Project fields
- AI context source: Copilot Space + repository instructions

## Included
- Issue forms for epic, feature, task, architecture, and bug.
- Label taxonomy seed config.
- Copilot and agent instructions.
- MCP settings for GitHub and Copilot Spaces toolsets.
- Setup scripts for labels and basic validation.

## Validation
- Run `scripts/validate-local-customization.ps1` to validate local hybrid customization assets.
- Run `scripts/setup-speckit.ps1` and `scripts/setup-labels.ps1` before planning operations.

## Prompt Entry Point
- `.github/prompts/repo-plan.prompt.md`

## Workflow Modes
Configured in `config/workflow-mode.yml`.
- `issues-first` (default)
- `hybrid`
- `markdown-first`
