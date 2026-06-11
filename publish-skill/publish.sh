#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MANIFEST="${ROOT}/manifest.json"
DRY_RUN=false

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=true ;;
  esac
done

if ! command -v clawhub >/dev/null 2>&1; then
  echo "clawhub CLI not found. Run: npm i -g clawhub" >&2
  exit 1
fi

if ! command -v jq >/dev/null 2>&1; then
  echo "jq not found. Install: sudo apt install jq" >&2
  exit 1
fi

SLUG="$(jq -r '.slug' "$MANIFEST")"
NAME="$(jq -r '.name' "$MANIFEST")"
VERSION="$(jq -r '.version' "$MANIFEST")"
CHANGELOG="$(jq -r '.changelog' "$MANIFEST")"
SKILL_DIR="$(jq -r '.skillDir' "$MANIFEST")"
SKILL_PATH="${ROOT}/${SKILL_DIR}"

if [[ ! -f "${SKILL_PATH}/SKILL.md" ]]; then
  echo "SKILL.md not found: ${SKILL_PATH}/SKILL.md" >&2
  exit 1
fi

ARGS=(
  skill publish "${SKILL_PATH}"
  --slug "${SLUG}"
  --name "${NAME}"
  --version "${VERSION}"
  --changelog "${CHANGELOG}"
)

if [[ "${DRY_RUN}" == true ]]; then
  ARGS+=(--dry-run)
fi

echo "Running: clawhub ${ARGS[*]}"
clawhub "${ARGS[@]}"

echo "Done. Slug: ${SLUG} v${VERSION}"
