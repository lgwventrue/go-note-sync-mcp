#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${ROOT}/.." && pwd)"
SRC="${REPO_ROOT}/mcp-skill"
DST="${ROOT}/note-sync"

if [[ ! -f "${SRC}/SKILL.md" ]]; then
  echo "Source not found: ${SRC}/SKILL.md" >&2
  exit 1
fi

echo "Syncing ${SRC}/references -> ${DST}/references"
mkdir -p "${DST}/references"
rsync -a --delete "${SRC}/references/" "${DST}/references/" 2>/dev/null || \
  cp -r "${SRC}/references/." "${DST}/references/"

echo "Synced references. Review note-sync/SKILL.md and manifest.json before publish."
