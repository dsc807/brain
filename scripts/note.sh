#!/usr/bin/env bash
# note.sh — create a new note in ~/Brain
# usage:
#   ./scripts/note.sh              # daily note in life/daily/
#   ./scripts/note.sh life "title" # life note (topic template)
#   ./scripts/note.sh code "title" # code note (snippet template)
#   ./scripts/note.sh topic "title"# life/ideas/ from topic template
#   ./scripts/note.sh review "title"
set -euo pipefail

ROOT="${BRAIN_ROOT:-$HOME/Brain}"
TODAY="$(date +%Y-%m-%d)"
STAMP="$(date +%Y-%m-%d-%H%M)"

slugify() {
  # python on macOS is guaranteed at /usr/bin/python3; no deps.
  python3 - "$1" <<'PY'
import re, sys
s = sys.argv[1].lower()
s = re.sub(r"\s+", "-", s)
s = re.sub(r"[\\/]+", "-", s)
s = re.sub(r"[?&=+]+", "", s)
s = re.sub(r"-+", "-", s).strip("-")
print(s)
PY
}

pick_template() {
  case "$1" in
    daily)   printf '%s' "$ROOT/templates/daily.md" ;;
    code)    printf '%s' "$ROOT/templates/snippet.md" ;;
    topic)   printf '%s' "$ROOT/templates/topic.md" ;;
    review)  printf '%s' "$ROOT/templates/review.md" ;;
    life|"") printf '%s' "$ROOT/templates/topic.md" ;;
    *)       printf '%s' "$ROOT/templates/topic.md" ;;
  esac
}

pick_dir() {
  case "$1" in
    daily)   printf '%s' "$ROOT/life/daily" ;;
    code)    printf '%s' "$ROOT/code/snippets" ;;
    topic)   printf '%s' "$ROOT/life/ideas" ;;
    review)  printf '%s' "$ROOT/life" ;;
    life|"") printf '%s' "$ROOT/life" ;;
    *)       printf '%s' "$ROOT/life" ;;
  esac
}

KIND="${1:-daily}"
TITLE="${2:-}"
TPL="$(pick_template "$KIND")"
DIR="$(pick_dir "$KIND")"
mkdir -p "$DIR"

if [ -z "$TITLE" ] && [ "$KIND" = "daily" ]; then
  FILE="$DIR/${TODAY}.md"
  TITLE="Daily $TODAY"
elif [ -z "$TITLE" ]; then
  echo "title required for kind=$KIND" >&2
  exit 2
else
  SLUG="$(slugify "$TITLE")"
  FILE="$DIR/${TODAY}-${SLUG}.md"
fi

if [ -e "$FILE" ]; then
  echo "exists: $FILE" >&2
  exit 1
fi

sed -e "s/YYYY-MM-DD/${TODAY}/g" "$TPL" > "$FILE"
printf '%s' "$TITLE" > /dev/null  # body title is filled by user

echo "$FILE"
