#!/usr/bin/env bash
# inbox-triage.sh — for each file in 00-inbox/, ask once: code or life?
# then move to a dated file under the right tree.
set -euo pipefail

ROOT="${BRAIN_ROOT:-$HOME/Brain}"
INBOX="$ROOT/00-inbox"
TODAY="$(date +%Y-%m-%d)"

# collect regular files only, sorted
files=()
while IFS= read -r -d '' f; do
  [ -f "$f" ] && files+=("$f")
done < <(find "$INBOX" -maxdepth 1 -type f -print0 | sort -z)

if [ "${#files[@]}" -eq 0 ]; then
  echo "inbox empty"
  exit 0
fi

for f in "${files[@]}"; do
  echo "-----"
  echo "FILE: $f"
  echo "-----"
  head -n 20 "$f" || true
  echo
  read -r -p "[c]ode / [l]ife / [s]kip / [d]elete ? " ans
  case "$ans" in
    c|code)
      slug="$(basename "$f" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9一-鿿.]+/-/g')"
      dest="$ROOT/code/inbox/${TODAY}-${slug}"
      mkdir -p "$ROOT/code/inbox"
      mv "$f" "$dest"
      echo "→ $dest"
      ;;
    l|life)
      slug="$(basename "$f" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9一-鿿.]+/-/g')"
      dest="$ROOT/life/inbox/${TODAY}-${slug}"
      mkdir -p "$ROOT/life/inbox"
      mv "$f" "$dest"
      echo "→ $dest"
      ;;
    d|delete)
      rm "$f"; echo "deleted"
      ;;
    *)
      echo "skipped"
      ;;
  esac
done
