---
applyTo: "**"
---

Read `config/workflow-mode.yml` before executing planning commands.

Mode behavior:
- issues-first: issues are canonical artifacts.
- hybrid: maintain issue artifacts and markdown artifacts in sync.
- markdown-first: markdown is canonical, issues are optional export.

If mode is not recognized, fail safely and request explicit mode selection.
