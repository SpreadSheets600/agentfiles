# agentfiles

<div align="center">
  <img src=".github/images/design-guide.png" alt="Sample screen built from the design guide: dark bento tiles around a line drawing of nested corners, with a glass dock below" width="100%"/>
</div>

> [!NOTE]
> My coding agent setup, the companion to my
> [Dotfiles](https://github.com/SpreadSheets600/Dotfiles). One set of rules and
> one design guide shared by Claude Code, Codex and OpenCode, plus the skills,
> plugins and T3 Code theme I use.

## Install

```bash
git clone https://github.com/SpreadSheets600/agentfiles ~/agentfiles
cd ~/agentfiles
./install.sh --dry-run    # show what would happen
./install.sh              # back up conflicts, then link and merge
./skills.sh               # install skills and plugins from their sources
```

On Windows, copy `agents/` to `~/.agents` and run `~/.agents/setup.ps1`.

Replaced files are kept in `~/.local/state/agentfiles-backups/<timestamp>/`.
Needs `bash`, `git`, `python3`, Node.js for `npx`, and the `claude` CLI for plugins.

> [!WARNING]
> `claude/settings.json` turns on Claude Code's auto permission mode, which runs
> many actions without asking. Remove `permissions` from it if you don't want that.

## Layout

| Repo path | Target | How |
| :-- | :-- | :-- |
| `agents/AGENTS.md` | `~/.agents/AGENTS.md`, then `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md` and `~/.config/opencode/AGENTS.md` | link |
| `agents/DESIGN.md` | `~/.agents/DESIGN.md` | link |
| `agents/UI.md` | `~/.agents/UI.md` | link |
| `agents/templates/` | `~/.agents/templates` | link |
| `agents/LESSONS.md` | `~/.agents/LESSONS.md` | link |
| `agents/setup.ps1` | `~/.agents/setup.ps1` | link |
| `claude/agents/` | `~/.claude/agents` | link |
| `claude/statusline-command.py` | `~/.claude/statusline-command.py` | link |
| `claude/rules/pstack-models.md` | `~/.claude/rules/pstack-models.md` | link |
| `claude/settings.json` | `~/.claude/settings.json` | merge, other keys stay |
| `codex/config.toml` | `~/.codex/config.toml` | copy, only if missing |
| `t3/themes/` | `~/.t3/userdata/themes` | copy |
| `t3/frontend/` | a patched T3 Code checkout | run `t3/frontend/setup.sh` yourself |

Settings are not linked because the apps write to them, and what they write can
name private repos.

## How it works

- **Rules:** `AGENTS.md` loads in every session, so it stays short. A project's own file wins.
- **Workers:** in Claude Code the main model (Sonnet) plans and reviews, `builder` (Sonnet) takes big building jobs and `helper` (Haiku) does small jobs.
- **Design:** `DESIGN.md` is read only for UI work and outranks design skills.
- **Project memory:** lasting projects keep `CONTEXT.md`, `RESEARCH.md` and `DESIGN.md`, started from `agents/templates/`.
- **Tokens:** Claude Code compacts at 200k tokens, and shell output over 12,000 characters goes to a file.
  Design-system, `make-*` and `find-skills` skills run only from their slash command in Claude Code, so they add nothing to a new session.

## Skills

| Skill | Use it for | Source |
| :-- | :-- | :-- |
| `design-taste-frontend` | new UI and landing pages | [taste-skill](https://github.com/Leonxlnx/taste-skill) |
| `taste-copywriting` | website and interface copy | [taste-skill](https://github.com/Leonxlnx/taste-skill) |
| `ui-review` | reviewing a screen before shipping | [design.how](https://design.how) |
| `design-system-boss` | whole-app design system work | [design.how](https://design.how) |
| `build-design-system`, `migrate-design-system` | making a design system, moving an app onto one | [design.how](https://design.how) |
| `token-mapping`, `component-docs` | token audits, component docs | [design.how](https://design.how) |
| `make-logo`, `make-font`, `make-motion` | logos, fonts, product videos | [design.how](https://design.how) |
| `better-typography`, `better-writing` | type and interface copy | [jakubkrehel/skills](https://github.com/jakubkrehel/skills) |
| `emil-design-eng`, `improve-animations`, `gestures` and other motion and UI skills | interaction polish | [emilkowalski/skills](https://github.com/emilkowalski/skills) |
| `interface-design` | dashboards and app UI | [interface-design](https://interface-design.dev) |
| `transitions-dev` | ready CSS transitions | [transitions.dev](https://transitions.dev/skill) |
| `fixing-accessibility`, `fixing-motion-performance` | pre-ship fixes | [ibelick/skills](https://github.com/ibelick/skills) |
| `find-skills` | finding more skills | [skills](https://github.com/vercel-labs/skills) |
| `quiet-md` | my Quiet notes library | [quiet-md](https://github.com/s1dashu/quiet-md) |

## Claude Code plugins

| Plugin | Start with | Source |
| :-- | :-- | :-- |
| pstack | `/pstack:poteto-mode` for bugs and risky work | [cursor/plugins](https://github.com/cursor/plugins) |
| mattpocock-skills | `/mattpocock-skills:grill-with-docs` for unclear ideas | [mattpocock/skills](https://github.com/mattpocock/skills) |
| ponytail | always on, keeps changes small | [ponytail](https://github.com/DietrichGebert/ponytail) |
| unslop | `/unslop:unslop` for UI that looks generic | [unslop](https://github.com/heydamir/unslop) |
| frontend-design | loads itself for new UI | [claude-plugins-official](https://github.com/anthropics/claude-plugins-official) |

## Tools

| Tool | Role |
| :-- | :-- |
| [T3 Code](https://github.com/pingdotgg/t3code) | the app I run every agent from |
| Claude Code, Codex, OpenCode | the agents |
| [agent-browser](https://github.com/vercel-labs/agent-browser) | browser checks and screenshots |
| `gh`, `git`, `rg` | issues and PRs, history, search |
| `uv`, `bun`, `node` | Python and JavaScript |

## T3 Code

<div align="center">
  <img src=".github/images/t3-code.png" alt="T3 Code with the Cloudbreaker Cosmos theme and my frontend, showing demo data: dark flower background glowing through glass panels, CPU, memory and disk rings in one row, a finished turn card, and a smiling character for the agent" width="100%"/>
</div>

`install.sh` copies the **Cloudbreaker Cosmos** theme: my own flower photo, dimmed
and lightly blurred with the green turned to near-black, crimson accents, restyled usage
panels, and black glass that lets the flowers glow through. The CPU, memory and disk rings turn amber from 85%.

1. Pick **Cloudbreaker Cosmos** in **Settings → Appearance**.
2. Open a thread, right-click the thread details card and tick **Machine load**,
   **Context window** and **Usage limits**.

The theme is based on [Cloudbreaker](https://github.com/Haaris-7/Cloudbreaker) by
Haaris-7, under the MIT license in [`t3/themes/LICENSE`](t3/themes/LICENSE). It
overrides T3 Code's own CSS classes, so an app update can break parts of it.

### My frontend

`t3/frontend/custom-frontend.patch` changes the app itself:

- A character with googly eyes for each agent in the thread details panel. It reads,
  types, searches or runs tests along with the agent, and worries when tests fail.
- A card under a finished turn with the files changed, the test result, and buttons to
  review, commit or fix the tests.
- **Pick up where you left off** on a new thread, with threads that wait for you.
- Tool calls in a row fold into one line while an agent works.
- The message box glides down on the first message, and new cards ease in. All of this
  holds still when the system asks for reduced motion.

It needs `git` and [Vite+](https://viteplus.dev/guide/). On Windows, use Git Bash.

```bash
./t3/frontend/setup.sh ~/t3code-custom    # clone T3 Code, apply the patch, install
cd ~/t3code-custom && vp run dev:web
```

Then open **View → Use Custom Frontend…** in T3 Code and paste the Local URL.

The patch fits T3 Code `v0.1.19-nightly.20261226.6820` and may not apply to another
version. T3 Code is under the MIT license in [`t3/frontend/LICENSE`](t3/frontend/LICENSE).
