---
name: wechat-mp-publish
description: Publish prepared articles to WeChat Official Account draft box via wechat-mp-auto-publish. Use when the user asks to post to 微信公众号, create a WeChat draft, or run the publish pipeline. Mac mini/local runs use ~/.env in wechat-mp-auto-publish; Cloud Agent runs need WECHAT_* secrets in the Cursor environment dashboard.
---

# WeChat MP Publish

## Prerequisites

- Local clone: `wechat-mp-auto-publish` with `.env` containing `WECHAT_APP_ID`, `WECHAT_APP_SECRET`
- Optional: `WECHAT_THUMB_MEDIA_ID` (cover image permanent media id)
- Article package JSON under `examples/` (see `examples/skill-output.*.json`)

## Mac mini / local (recommended when `.env` is configured locally)

From the directory that contains both repos (typical HashClaw layout):

```bash
cd ~/path/to/wechat-mp-auto-publish

# Copy article input from hashclaw if needed:
# cp ../hashclaw/skills/wechat-mp-publish/examples/skill-output.bitcoin-agent-economy.json examples/

export DRY_RUN=0
npm run publish:from-skill -- \
  --input examples/skill-output.bitcoin-agent-economy.json \
  --article examples/article-package.bitcoin-agent-economy.json
```

If cover is missing, upload first:

```bash
node scripts/upload-media.mjs thumb /path/to/cover.jpg
# paste returned media_id into .env as WECHAT_THUMB_MEDIA_ID=
```

Dry-run check (no draft created):

```bash
npm run publish:from-skill -- \
  --input examples/skill-output.bitcoin-agent-economy.json \
  --article examples/article-package.bitcoin-agent-economy.json \
  --dry-run-only
```

## Cloud Agent

Cloud pods do **not** read Mac mini `.env`. Add the same values as environment secrets:

- `WECHAT_APP_ID`
- `WECHAT_APP_SECRET`
- `WECHAT_THUMB_MEDIA_ID` (optional)

Then clone `wechat-mp-auto-publish` in the pod and run the same `npm run publish:from-skill` command.

## After publish

Draft appears in 微信公众平台 → 内容管理 → 草稿箱. Human review and send from the web UI.
