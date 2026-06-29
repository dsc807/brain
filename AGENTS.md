# AGENTS.md — for Codex and any other agent working inside this repo

This is the user's **second brain**. Plain Markdown, single git repo, two halves:
- `code/` — engineering
- `life/` — personal

Read this file end-to-end before touching anything. Then read `INDEX.md`.

## Hard rules

1. **Append, do not rewrite.** When the user asks to fix or extend a note,
   edit in place only if the correction is unambiguous (typo, broken link).
   Otherwise add a new note that references and supersedes the old one.
2. **Never delete original text.** You may move it under a `## superseded`
   heading inside the same file. The user may want to see what they used
   to believe.
3. **Frontmatter is the only structured field.** Don't invent a new schema.
   Allowed keys: `tags`, `created`, `source`, `status`. Everything else
   goes in the body.
4. **Files live where the INDEX says they live.** Don't create top-level
   files outside the existing layout. If you need a new area, ask first.
5. **00-inbox/ is throwaway.** Don't promote it into `code/` or `life/`
   without showing the user the draft.
6. **Don't run commands that leave external side-effects** (push, publish,
   `rm -rf`, network uploads) without explicit per-command confirmation.
   Reading, grep, and local file edits are always fine.

## Soft conventions

- One H1 per file. H2 for sections. Avoid deeper nesting unless it's data.
- Filename slug is lowercase, hyphens, ASCII.
- Chinese and English are both welcome; don't translate the user's own words.
- When summarizing, link the source file with a relative path:
  `[[code/post-mortems/2025-01-04-nginx-502]]` works in Obsidian; plain
  Markdown readers will render it as a link if the file ends in `.md`.

## When the user asks "remember this"

- Single fact / reminder → `life/references/` or append to relevant file.
- Idea / half-thought → `life/ideas/<slug>.md` with `status: seedling`.
- Engineering insight → `code/snippets/<slug>.md` or append to project.
- Task you (Codex) just did → `code/projects/<project>/archive/<date>.md`
  with one paragraph: goal / what you did / what's still open.

## When you don't know

Say "I don't know" or "I need to read X first". Do not invent files you
didn't see. This is a memory system; fabricated content is worse than no
content.
