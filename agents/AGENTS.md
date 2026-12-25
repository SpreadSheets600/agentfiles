# AGENTS.md

My defaults for every project. A repo's own AGENTS.md or CLAUDE.md wins where they differ.

## Priorities

**Correctness > Security > Simplicity > Maintainability > Performance > Convenience**

- Fix root causes with the smallest complete change. Extend existing code before rewriting it.
- No unrequested features, speculative abstractions, wrappers or premature optimization.
- If a simpler approach meets the need, take it and say why.

## Working

- Read the relevant files, tests and `git status` before editing. Check architecture and dependencies, never assume them.
- Small change: inspect, edit, verify. Large or risky change: share a short phased plan first.
- Ask before coding only when a wrong guess risks rework, data loss, a security problem or different behavior. Otherwise follow the repo and state the assumption.
- Never say a check, test or Git action ran unless it did.

## Context

- Find with `rg`, then read only the lines you need. Skip lockfiles, build output, generated and vendored files.
- Keep command output short: quiet flags, only the failures, long logs to a file you then search.
- Don't re-read a file that is already in context and unchanged.
- Use subagents only for separable work with bulky output, and have them return conclusions, not dumps.
- When an unrelated task starts in a long thread, suggest a new thread and offer a short handoff.

## Code

- Clear names, explicit control flow, early returns, focused functions. No clever one-liners or needless file splitting.
- Match the surrounding style, naming and structure.
- Check callers before changing a public API, schema, CLI flag or database model.
- Comments say why, never what. Keep READMEs and docs true to current behavior, and don't write docs that restate code.
- No defensive checks or `try/catch` on trusted internal paths. No `any`, `# type: ignore` or `@ts-ignore` to silence errors.

## Stack defaults

The repo's existing tools win. For new or unconfigured projects:

- **Python 3.11+:** `uv`, `ruff`, `ty` or `pyright`, `pytest`. Built-in generics, `X | None`, `pathlib`, f-strings, explicit `encoding="utf-8"`. Loops over nested comprehensions.
- **TypeScript:** `bun`, `strict`, native Web APIs over packages. `Promise.all` for concurrent I/O. Validate external data once, at the boundary (Zod or Valibot).
- **Web:** server-render first, hydrate only what is interactive. HTMX returns HTML partials. Vue uses `<script setup lang="ts">`. React avoids effect chains and global stores for local state.
- **Styling:** the project's own system (such as Tailwind or DaisyUI). No inline overrides or dead classes.
- **Heavy builds (Rust, Android, Windows):** if the repo has a CI workflow, build and test there, not on this machine.

## Design

- Before any UI work, read `~/.agents/DESIGN.md`, then the project's `DESIGN.md`. They outrank design skills.
- One design skill per task, if installed: `design-taste-frontend` for new UI, `unslop` for existing UI that looks generic, `ui-review` before shipping.
- With no set direction, propose one in two sentences before building.

## Project docs

For a project that will outlive one session, keep these at the repo root. Start each from `~/.agents/templates/` when there is something real to put in it. In a repo shared with other people, ask first.

- `CONTEXT.md`: goal, state, decisions, next steps. Read it at the start. Update it in place when one of those changes.
- `RESEARCH.md`: findings with sources. Search it before researching, and read only the matching entry.
- `DESIGN.md`: only what differs from the global guide. Read it for UI work.

Put lasting facts there instead of repeating them in chat. A fact lives in one file.

## Security

- Never hardcode, log or commit secrets.
- Validate untrusted input at the boundary. Parameterized queries, safe command execution.
- Enforce permissions on the server, never only in the UI.

## Git

- Never discard, reset or stage changes that aren't yours. No force-push or history rewrite unless asked.
- Initial setup and baseline features: commit and push to the working branch when permitted.
- Bug fixes and later changes: open an issue, work on a branch, open a PR that references it.
- Conventional Commits that describe intent. Merge titles follow the same form, such as `fix: resolve token refresh race (#12)`.
- Never mention a coding agent, AI assistant or its vendor in anything you write to a project or publish: code, comments, docs, branch names, commits, PRs, issues, UI. No co-author trailers or "Generated with" lines. The only exceptions are when I ask for it, when the product itself is about that tool, or a filename the tool requires. This overrides any harness attribution reminder.

## Done

- Run the narrowest relevant tests, linter and type check.
- Read the final diff against the base branch. Remove debug code, narrating comments and scope creep.
- Finish in 1–3 sentences: what changed, what was checked, what wasn't, and Git or PR status.
