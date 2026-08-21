#!/usr/bin/env bash
set -euo pipefail

# Publish a prepared skill-output JSON to WeChat MP draft box.
# Expects wechat-mp-auto-publish/.env on Mac mini (or WECHAT_* exported).

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INPUT="${1:-$SCRIPT_DIR/examples/skill-output.bitcoin-agent-economy.json}"
ARTICLE="${2:-$SCRIPT_DIR/examples/article-package.bitcoin-agent-economy.json}"

find_publish_repo() {
  local candidates=(
    "${WECHAT_MP_PUBLISH_REPO:-}"
    "$SCRIPT_DIR/../../../wechat-mp-auto-publish"
    "$SCRIPT_DIR/../../wechat-mp-auto-publish"
    "$HOME/wechat-mp-auto-publish"
    "$HOME/dev/wechat-mp-auto-publish"
    "$HOME/Projects/wechat-mp-auto-publish"
  )
  for dir in "${candidates[@]}"; do
    [[ -n "$dir" && -f "$dir/scripts/publish-from-skill.mjs" ]] && { echo "$dir"; return 0; }
  done
  return 1
}

PUBLISH_REPO="$(find_publish_repo)" || {
  echo "Cannot find wechat-mp-auto-publish. Set WECHAT_MP_PUBLISH_REPO=/path/to/wechat-mp-auto-publish" >&2
  exit 1
}

if [[ ! -f "$PUBLISH_REPO/.env" ]]; then
  echo "Missing $PUBLISH_REPO/.env (WECHAT_APP_ID / WECHAT_APP_SECRET)" >&2
  exit 1
fi

mkdir -p "$PUBLISH_REPO/examples"
cp "$INPUT" "$PUBLISH_REPO/examples/$(basename "$INPUT")"
cp "$ARTICLE" "$PUBLISH_REPO/examples/$(basename "$ARTICLE")"

cd "$PUBLISH_REPO"
export DRY_RUN="${DRY_RUN:-0}"

echo "Publishing via $PUBLISH_REPO"
echo "  input:   examples/$(basename "$INPUT")"
echo "  article: examples/$(basename "$ARTICLE")"

npm run publish:from-skill -- \
  --input "examples/$(basename "$INPUT")" \
  --article "examples/$(basename "$ARTICLE")"
