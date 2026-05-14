#!/usr/bin/env bash
set -euo pipefail

INPUT_PATH="${1:-.}"

cd "$GITHUB_WORKSPACE"

if [[ ! -e "$INPUT_PATH" ]]; then
  echo "Path does not exist: $INPUT_PATH" >&2
  exit 1
fi

HASH="$(
  tar \
    --sort=name \
    --mtime='UTC 1970-01-01' \
    --owner=0 \
    --group=0 \
    --numeric-owner \
    --mode='u=rwX,go=rX' \
    -cf - \
    --directory "$(dirname "$INPUT_PATH")" \
    "$(basename "$INPUT_PATH")" \
  | sha256sum \
  | cut -d ' ' -f 1
)"

echo "hash=$HASH" >> "$GITHUB_OUTPUT"
echo "$HASH"