#!/usr/bin/env bash

set -euo pipefail

PATCH="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/custom-frontend.patch"
TAG="v0.1.19-nightly.20261226.6820"
DEST="${1:-$HOME/t3code-custom}"

command -v vp >/dev/null || {
  printf 'Vite+ is missing. Install it first: https://viteplus.dev/guide/\n' >&2
  exit 1
}

if [[ -e $DEST ]]; then
  printf '%s already exists. Pass another folder: ./setup.sh <folder>\n' "$DEST" >&2
  exit 1
fi

# The patch fits the tag's exact files, so line endings must stay as they are.
git clone --quiet --depth 1 --branch "$TAG" --config core.autocrlf=false --config core.longpaths=true \
  https://github.com/pingdotgg/t3code "$DEST"
git -C "$DEST" switch --quiet --create custom-frontend
git -C "$DEST" apply --index "$PATCH"
(cd -- "$DEST" && vp i)

printf '\nReady. Start it with:\n  cd %q && vp run dev:web\n' "$DEST"
printf 'Then open View > Use Custom Frontend in T3 Code and paste the Local URL.\n'
