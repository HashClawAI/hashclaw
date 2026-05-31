#!/usr/bin/env bash
# Lightweight structure check for hashclaw (no secrets, no network).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

required=(
  README.md
  skills/README.md
  .gitignore
  .cursor/rules/github-pr-first.mdc
)

for path in "${required[@]}"; do
  if [[ ! -f "$path" ]]; then
    echo "validate-repo: missing required file: $path" >&2
    exit 1
  fi
done

if grep -rE '(sk-[a-zA-Z0-9]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN (RSA |OPENSSH )?PRIVATE KEY-----)' \
  --include='*.md' --include='*.yaml' --include='*.yml' . 2>/dev/null; then
  echo "validate-repo: possible secret pattern in tracked docs" >&2
  exit 1
fi

echo "hashclaw repo structure: OK"
exit 0
