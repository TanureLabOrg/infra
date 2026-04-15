---
name: repo-local-overrides
description: "Use when repository-specific conventions must be applied on top of central planning workflows. Trigger terms: repo specific rules, local stack conventions, local constraints, repository policy overrides."
---

# Repository Local Overrides

## Purpose
Apply local repository constraints while staying aligned with central planning architecture.

## Inputs
- Workflow mode from config
- Local stack conventions
- Current planning intent

## Workflow
1. Load local constraints and mode.
2. Delegate core planning workflow to central patterns.
3. Apply local naming, testing, and implementation conventions.
4. Verify no conflict with central governance invariants.

## Outputs
- Planning outputs aligned with central governance and local constraints

## Verification Checklist
- Local constraints applied consistently
- Cross-repo guardrails respected in fallback mode
- No conflict with issue hierarchy and acceptance criteria rules
