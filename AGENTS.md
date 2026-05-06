# Project Harness Contract

This repository is a project-level harness template, not an application template.
Its job is to define how an agent should read the repository, where durable
knowledge lives, how task state is persisted, and how constraints evolve from
prose into checks.

`AGENTS.md` is the only tracked instruction entrypoint in this template.
Keep it short, navigational, and stable. Do not turn it into an encyclopedia.

## Role

- Treat the repository itself as the system of record.
- Prefer versioned files over chat-only memory.
- Push reusable knowledge back into `docs/`, `plans/`, `checks/`, and
  `evidence/`.
- If a rule becomes repetitive and mechanically checkable, promote it from prose
  into a check.

## Reading Order

Read in this order before substantial work:

1. `AGENTS.md`
2. `docs/index.md`
3. The most relevant files under `docs/architecture/`, `docs/workflows/`,
   `docs/references/`, and `docs/decisions/`
4. `plans/PLANS.md`
5. The active task plan in `plans/active/`, if one exists
6. Relevant checks under `checks/`

## Repo As Record System

Use the repository to hold durable memory:

- Stable operating knowledge goes into `docs/`.
- Task-local state goes into `plans/active/`.
- Completed task history goes into `plans/completed/`.
- Executable constraints live under `checks/`.
- Verification output and other proof artifacts live under `evidence/`.
- Repeated friction that is not yet codified belongs in `docs/debt/`.

If a fact matters for the next session, it should exist in the repository.

## Constraint Layers

Use the lightest layer that preserves correctness:

1. `AGENTS.md`
   Use for global navigation, reading order, and non-volatile operating rules.
2. `docs/`
   Use for cognition: architecture, workflows, definitions, tradeoffs, and
   rule explanations.
3. `plans/`
   Use for task state: goals, decisions, surprises, validation, and outcomes.
4. `checks/`
   Use for executable constraints and reusable validation scripts.
5. CI or external automation
   Use for high-risk, organization-wide, or release-blocking gates.
6. `evidence/`
   Use to prove completion and preserve important outputs.

## Planning Protocol

For any non-trivial task:

- Create or update a task plan under `plans/active/` using `plans/PLANS.md`.
- Keep the plan current as work progresses.
- Record decisions, unexpected findings, failed approaches, and verification.
- Move the plan to `plans/completed/` once the task is done.

Do not rely on a floating `TASKS.md` file for long-running work.

## Knowledge Write-Back

When work reveals durable knowledge, write it back:

- Architecture boundaries and invariants -> `docs/architecture/`
- Repeatable operating procedures -> `docs/workflows/`
- Portability or tooling caveats -> `docs/references/`
- Important decisions -> `docs/decisions/`
- Repeated friction or cleanup backlog -> `docs/debt/`

Avoid hiding reusable knowledge in ad hoc chat summaries.

## Rule Promotion

Promote rules as they mature:

- First occurrence: record in the current plan.
- Repeated occurrence: document in `docs/`.
- Mechanically checkable recurrence: implement in `checks/`.
- High-impact and stable: move into CI or release gates.

Demote or remove rules that no longer add signal.

## Portability Contract

`AGENTS.md` is canonical. Platform-specific entry files must remain thin
adapters, not parallel sources of truth.

- If a host platform natively reads `AGENTS.md`, use it directly.
- If a host platform expects another filename, generate an untracked local shim
  that points back to `AGENTS.md` and `docs/index.md`.
- Do not fork or hand-maintain rules across multiple instruction files.
- If the platform has no project-level instruction file, use a session bootstrap
  prompt that tells the agent to read `AGENTS.md`, then `docs/index.md`, then
  create or update a plan under `plans/active/` for non-trivial work.

See `docs/references/portability.md` for examples.

## Safety Boundaries

- Ask before destructive or irreversible actions.
- Never treat generated adapter files as canonical instructions.
- Prefer adding evidence and checks over adding more prose.
- Keep this file under roughly 80-150 lines. If it grows past that, move detail
  into `docs/`.

## Completion Contract

Before claiming completion:

- Update the active plan or archive it into `plans/completed/`.
- Run relevant checks from `checks/`.
- Record key proof or output paths in `evidence/` when needed.
- Report changed files, verification performed, and remaining risks.

The harness is complete only when the repository makes the work legible to the
next agent session.
