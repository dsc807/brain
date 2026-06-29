# Brain — Index

This is your second brain. Single git repo, plain Markdown.

## Layout

- `code/` — engineering notes, snippets, post-mortems, Codex task archives
- `life/` — diary, books, podcasts, ideas, personal reference
- `00-inbox/` — scratch area; throw things here before triaging (gitignored)
- `templates/` — note templates: `daily.md`, `topic.md`, `snippet.md`, `review.md`
- `scripts/` — `note.sh` (new note), `find.sh` (search), `inbox-triage.sh` (sort)

## Conventions

- File names: `YYYY-MM-DD-slug.md` for dated notes, `slug.md` for evergreen
- Frontmatter: `tags`, `created`, `source`, `status`
- Append-first. Don't rewrite history; if something is wrong, link to a new note that contradicts it.
- When in doubt, drop into `00-inbox/` and triage later.

## Quick commands (from `~/Brain`)

```
./scripts/note.sh life "今天有点意思的想法"   # create a new life note
./scripts/note.sh code "nginx 502 排查"
./scripts/find.sh "auth"                      # full-text search
./scripts/inbox-triage.sh                     # sort 00-inbox/ -> code/ or life/
```

## Codex

Codex reads `AGENTS.md` at the repo root before doing anything in here.
