#!/usr/bin/env bash

set -euo pipefail

skills() {
  local source=$1
  shift
  npx -y skills add "$source" --global --yes --agent claude-code codex opencode --skill "$@"
}

skills https://design.how '*'
skills Leonxlnx/taste-skill design-taste-frontend taste-copywriting
skills vercel-labs/agent-browser agent-browser
skills vercel-labs/skills find-skills
skills s1dashu/quiet-md quiet-md
skills blader/napkin napkin

for marketplace in \
  anthropics/claude-plugins-official \
  https://github.com/cursor/plugins \
  DietrichGebert/ponytail \
  heydamir/unslop
do
  claude plugin marketplace add "$marketplace"
done

for plugin in \
  mattpocock-skills@claude-plugins-official \
  rust-analyzer-lsp@claude-plugins-official \
  frontend-design@claude-plugins-official \
  pstack@cursor-plugins \
  ponytail@ponytail \
  unslop@heydamir
do
  claude plugin install "$plugin"
done
