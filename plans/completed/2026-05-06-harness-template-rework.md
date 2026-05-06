# Task Plan: Harness Template Rework

## Goal

Turn the repository from a prompt-template layout into a project-level harness
template with a single tracked instruction entrypoint, a repo-backed record
system, a plan lifecycle, and a minimal executable validation surface.

## Scope

- In scope:
  - Rewrite `AGENTS.md`
  - Replace the old `CLAUDE.md` and `TASKS.md` model
  - Add `docs/`, `plans/`, `checks/`, and `evidence/` scaffolding
  - Update the README to explain the new harness model
- Out of scope:
  - Full CI integration
  - Platform-specific adapter generators

## Phases

- [x] Phase 1: Confirm target design and migration direction
- [x] Phase 2: Replace the old template structure with harness scaffolding
- [x] Phase 3: Verify the layout and archive the task record

## Decisions

- Keep `AGENTS.md` as the only tracked instruction entrypoint.
- Move durable memory into versioned repo files instead of mirrored prompt files.

## Surprises

- The repository still carried a mirrored `CLAUDE.md` and a static `TASKS.md`,
  which made the source of truth ambiguous.

## Validation

- `bash checks/scripts/validate-harness-layout.sh` -> passed
- Validation record written to `evidence/reports/2026-05-06-layout-validation.md`

## Outcomes

- Replaced the mirrored prompt-template layout with a single-entrypoint harness
  layout.
- Added durable knowledge surfaces under `docs/`.
- Added plan lifecycle scaffolding under `plans/`.
- Added a minimal executable structure check under `checks/`.
- Added evidence storage conventions under `evidence/`.

## Status

Current phase: Completed
Next action: None
