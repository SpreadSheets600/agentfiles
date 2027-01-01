#!/usr/bin/env bash

set -euo pipefail

skills() {
  local source=$1
  shift
  npx -y skills add "$source" --global --yes --agent claude-code codex opencode --skill "$@"
}

skills https://design.how '*'
skills Leonxlnx/taste-skill design-taste-frontend taste-copywriting
skills vercel-labs/skills find-skills
skills s1dashu/quiet-md quiet-md
skills jakubkrehel/skills better-typography better-writing
skills emilkowalski/skills animate-expo animation-vocabulary apple-design ask-emil \
  ask-sonner break-ui choreograph emil-design-eng fix-layout-shift gestures \
  improve-animations learn-taste mobile-native pick-ui-library prototype ui-research
skills Dammyjay93/interface-design interface-design
skills Jakubantalik/transitions.dev transitions-dev
skills ibelick/skills fixing-accessibility fixing-motion-performance

# Claude Code gets these two from plugins.
npx -y skills add mattpocock/skills --global --yes --agent codex opencode --skill diagnosing-bugs
npx -y skills add heydamir/unslop --global --yes --agent codex opencode --skill unslop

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
  frontend-design@claude-plugins-official \
  pstack@cursor-plugins \
  ponytail@ponytail \
  unslop@heydamir
do
  claude plugin install "$plugin"
done
