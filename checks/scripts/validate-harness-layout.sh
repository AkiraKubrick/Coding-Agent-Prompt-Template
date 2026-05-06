#!/usr/bin/env bash

set -euo pipefail

root_dir="${1:-.}"

required_files=(
  "AGENTS.md"
  "README.md"
  "docs/index.md"
  "docs/architecture/constraint-model.md"
  "docs/workflows/harness-evolution.md"
  "docs/references/portability.md"
  "docs/decisions/adr-0001-canonical-agents-entrypoint.md"
  "docs/debt/README.md"
  "plans/PLANS.md"
  "plans/templates/task-plan-template.md"
  "checks/README.md"
  "evidence/README.md"
)

required_dirs=(
  "plans/active"
  "plans/completed"
  "checks/scripts"
  "evidence/baselines"
  "evidence/reports"
  "evidence/incidents"
)

for path in "${required_files[@]}"; do
  if [[ ! -f "${root_dir}/${path}" ]]; then
    echo "missing file: ${path}" >&2
    exit 1
  fi
done

for path in "${required_dirs[@]}"; do
  if [[ ! -d "${root_dir}/${path}" ]]; then
    echo "missing directory: ${path}" >&2
    exit 1
  fi
done

if ! grep -q "docs/index.md" "${root_dir}/AGENTS.md"; then
  echo "AGENTS.md must point to docs/index.md" >&2
  exit 1
fi

if ! grep -q "plans/PLANS.md" "${root_dir}/AGENTS.md"; then
  echo "AGENTS.md must point to plans/PLANS.md" >&2
  exit 1
fi

echo "harness layout ok"
