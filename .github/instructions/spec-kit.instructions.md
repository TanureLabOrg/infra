---
applyTo: "**"
---

# spec-kit Setup and Usage

## Installation (one-time per machine)

Install spec-kit CLI:
```bash
npm install -g @spec-kit/cli
```

Install the `gh-issues` extension for this project:
```bash
specify extension add gh-issues --from https://github.com/TanureLabOrg/spec-kit-gh-issues/releases/latest/download/gh-issues.zip
```

Install the `hackathon-workshop` preset (distributed separately):
```bash
specify preset add hackathon-workshop --from https://github.com/TanureLabOrg/spec-kit-hackathon-preset/releases/latest/download/hackathon-workshop-preset.zip
```

For local development of the extension itself:
```bash
specify extension add gh-issues --dev /path/to/spec-kit-gh-issues
```

For local development of the preset:
```bash
specify preset add hackathon-workshop --dev /path/to/spec-kit-hackathon-preset
```

Verify installation:
```bash
specify extension list
specify preset list
```

## Available Commands

Invoke these in the Copilot agent chat to drive structured planning in this repository:

| Command | Purpose |
|---------|---------|
| `speckit.spec` | Create Epic + Architecture issues from spec inputs |
| `speckit.plan` | Create Feature issues linked to a parent Epic |
| `speckit.tasks` | Create Task issues linked to a parent Feature |
| `speckit.sync` | Full flow: spec → plan → tasks in one pass |
| `speckit.wiki-sync` | Generate wiki source payload for documentation |
| `speckit.start` | Start implementation: prompt for optional branch creation |

## Agent Behavior with spec-kit

When spec-kit and the `gh-issues` extension are installed, agents MUST:

1. **Use spec-kit commands** to create all planning artifacts — do not generate ad-hoc markdown files in `src/` or project root to represent work.
2. **Follow issues-first**: every Epic, Feature, Task, and Architecture decision lives in GitHub Issues.
3. **Apply the correct labels** (`type:*`, `phase:*`, `status:*`) to every created issue.
4. **Maintain parent-child links** inside each issue body on every create/update.
5. **Check for existing issues** before creating — spec-kit embeds `<!-- spec-kit-id: <id> -->` markers for idempotency.

### Preset Customization

The `hackathon-workshop` preset customizes command behavior for this workshop:
- Prevents branch creation during spec/plan/tasks flows (only in `speckit.start`)
- Enforces issues-only planning (no planning markdown files)
- Overrides interaction prompts with batch-question support and strict sequential fallback
- Provides template scaffolds for Epic, Feature, Task, and Constitution artifacts

If the preset is not installed, the extension falls back to Spec-Kit defaults with an explicit warning shown to the user.

## Issues vs. Markdown — Decision Rule

| Use GitHub Issues (spec-kit commands) | Use `wiki-source/` Markdown |
|---------------------------------------|----------------------------|
| Epics, Features, Tasks, Bugs | Architecture guidelines |
| Architecture decision records | Onboarding documentation |
| Sprint work items | API references |
| Acceptance criteria | Meeting notes |

Never duplicate planning content between issues and markdown files.

## Quick Reference: Typical Planning Flow

```
1. User describes capability
   → Run: speckit.spec
   → Result: Epic issue (#N) + optional Architecture issue

2. Epic is refined
   → Run: speckit.plan  (provide Epic #N)
   → Result: Feature issues linked to Epic

3. Feature is approved
   → Run: speckit.tasks  (provide Feature #N)
   → Result: Task issues with DoD checklists

4. Milestone reached / documentation needed
   → Run: speckit.wiki-sync
   → Result: Wiki source payload committed to wiki-source/
```

Or run everything in one shot:
```
speckit.sync
```

## GitHub MCP Requirement

All spec-kit gh-issues commands require the GitHub MCP server to be active.
The server is pre-configured in `.vscode/mcp.json`. Ensure it is connected before invoking any spec-kit command.

## Space Fallback Guardrail

If Copilot Space context is unavailable:
- Continue single-repository planning in lenient fallback mode.
- Require successful central topology read before any cross-repository mutation.

