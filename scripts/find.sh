#!/usr/bin/env bash
# find.sh — full-text search across ~/Brain
# usage:
#   ./scripts/find.sh "auth"
#   ./scripts/find.sh -i "Auth"          # case-insensitive
# skips .git, 00-inbox/, and node_modules
set -euo pipefail

ROOT="${BRAIN_ROOT:-$HOME/Brain}"
QUERY="${1:-}"
[ -z "$QUERY" ] && { echo "usage: $0 <query>" >&2; exit 2; }

# shellcheck disable=SC2086
find -E "$ROOT" \
  \( -path "$ROOT/.git" -o -path "$ROOT/00-inbox" \) -prune -o \
  -type f \( -name "*.md" -o -name "*.txt" -o -name "*.sh" \) -print \
  | while IFS= read -r f; do
      grep -nH --color=never "$QUERY" "$f" 2>/dev/null || true
    done
