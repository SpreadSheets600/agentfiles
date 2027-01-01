#!/usr/bin/env bash

set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
T3_THEMES="${T3CODE_HOME:-$HOME/.t3}/userdata/themes"
BACKUP_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/agentfiles-backups/$(date +%Y%m%d-%H%M%S)"

DRY_RUN=0

usage() {
  printf '%s\n' \
    'Usage:' \
    '  ./install.sh            back up conflicting files, then link and merge' \
    '  ./install.sh --dry-run  show what would happen' \
    '' \
    'Existing files are moved to:' \
    '  ~/.local/state/agentfiles-backups/<timestamp>/'
}

ok() { printf '  \033[32m✓\033[0m %s\n' "$*"; }
moved() { printf '  \033[33m↳\033[0m %s\n' "$*"; }
dry() { printf '  \033[36m·\033[0m %s\n' "$*"; }

for arg in "$@"; do
  case $arg in
    -n|--dry-run) DRY_RUN=1 ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'unknown option: %s\n' "$arg" >&2; exit 1 ;;
  esac
done

backup_path() {
  local dest=$1 rel=${1#"$HOME"/}
  mkdir -p -- "$BACKUP_DIR/$(dirname -- "$rel")"
  cp -a -- "$dest" "$BACKUP_DIR/$rel"
  moved "backed up $dest"
}

link_path() {
  local src=$1 dest=$2

  if [[ -L $dest && $(readlink -f -- "$dest") == $(readlink -m -- "$src") ]]; then
    ok "$dest (already linked)"
    return
  fi

  if [[ $DRY_RUN == 1 ]]; then
    dry "would link $dest -> $src"
    return
  fi

  if [[ -e $dest || -L $dest ]]; then
    backup_path "$dest"
    rm -rf -- "$dest"
  fi

  mkdir -p -- "$(dirname -- "$dest")"
  ln -s -- "$src" "$dest"
  ok "$dest -> $src"
}

copy_path() {
  local src=$1 dest=$2

  if cmp -s -- "$src" "$dest"; then
    ok "$dest (up to date)"
    return
  fi

  if [[ $DRY_RUN == 1 ]]; then
    dry "would copy $src to $dest"
    return
  fi

  [[ -e $dest ]] && backup_path "$dest"
  mkdir -p -- "$(dirname -- "$dest")"
  cp -- "$src" "$dest"
  ok "copied $dest"
}

# Claude Code writes to its settings and they can name private repos, so they are merged, not linked.
merge_claude_settings() {
  local src=$REPO_DIR/claude/settings.json dest=$HOME/.claude/settings.json merged

  merged=$(python3 - "$src" "$dest" <<'PY'
import json
import sys
from pathlib import Path


def merge(base, extra):
    for key, value in extra.items():
        if isinstance(value, dict) and isinstance(base.get(key), dict):
            merge(base[key], value)
        else:
            base[key] = value
    return base


source, target = map(Path, sys.argv[1:])
current = json.loads(target.read_text(encoding="utf-8")) if target.exists() else {}
before = json.dumps(current)
merged = merge(current, json.loads(source.read_text(encoding="utf-8")))
if json.dumps(merged) != before:
    print(json.dumps(merged, indent=2, ensure_ascii=False))
PY
  )

  if [[ -z $merged ]]; then
    ok "$dest (up to date)"
  elif [[ $DRY_RUN == 1 ]]; then
    dry "would merge claude/settings.json into $dest"
  else
    [[ -e $dest ]] && backup_path "$dest"
    mkdir -p -- "$(dirname -- "$dest")"
    printf '%s\n' "$merged" > "$dest"
    ok "merged settings into $dest"
  fi
}

printf '\n\033[1mAgentfiles installer\033[0m\n'
printf 'repo:   %s\n' "$REPO_DIR"
printf 'backup: %s\n\n' "$BACKUP_DIR"

for name in AGENTS.md DESIGN.md UI.md LESSONS.md setup.ps1 templates; do
  link_path "$REPO_DIR/agents/$name" "$HOME/.agents/$name"
done

for dest in "$HOME/.claude/CLAUDE.md" "$HOME/.codex/AGENTS.md" "$CONFIG_HOME/opencode/AGENTS.md"; do
  link_path "$HOME/.agents/AGENTS.md" "$dest"
done

link_path "$REPO_DIR/claude/statusline-command.py" "$HOME/.claude/statusline-command.py"
link_path "$REPO_DIR/claude/rules/pstack-models.md" "$HOME/.claude/rules/pstack-models.md"
for name in builder helper; do
  link_path "$REPO_DIR/claude/agents/$name.md" "$HOME/.claude/agents/$name.md"
done
merge_claude_settings

if [[ -e $HOME/.codex/config.toml ]]; then
  ok "$HOME/.codex/config.toml kept (compare with codex/config.toml by hand)"
else
  copy_path "$REPO_DIR/codex/config.toml" "$HOME/.codex/config.toml"
fi

for src in "$REPO_DIR"/t3/themes/*.{json,png}; do
  copy_path "$src" "$T3_THEMES/$(basename -- "$src")"
done

printf '\nDone. Run ./skills.sh for skills and plugins, then start a new session.\n'
