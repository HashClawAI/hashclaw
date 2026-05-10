---
name: hermes-models-hashclaw
description: 在 Hermes Agent 中为 Hashclaw 工作流配置主模型、推理提供商与辅助模型（本地 ~/.hermes/config.yaml）。
---

# Hermes：为 Hashclaw 配置模型

Hermes 从 **`~/.hermes/config.yaml`** 读取配置。不要在仓库里提交真实密钥或完整本地配置；API Key 留在环境变量或各提供商的登录方式中。

## 快速修改默认模型

```bash
# 编辑配置文件（$EDITOR）
hermes config edit

# 只改默认模型 slug（示例）
hermes config set model anthropic/claude-opus-4.6

# schema 升级与缺省字段补全
hermes config migrate
```

## 主模型（对话默认）

可用**字符串**（仅 slug）或**对象**（slug + 提供商 + 可选自定义网关）。

```yaml
# 简单写法
model: "anthropic/claude-opus-4.6"

# 完整写法（OpenRouter 等）
model:
  default: "anthropic/claude-opus-4.6"
  provider: "openrouter"           # 见下文 inference provider 列表
  base_url: "https://openrouter.ai/api/v1"
```

**推理提供商 `provider` 常见取值**：`auto`、`openrouter`、`nous`、`anthropic`、`openai-codex`、`zai`、`kimi-coding`、`minimax`、`ai-gateway`、`custom` 等（以当前 Hermes 版本文档为准）。

也可用环境变量覆盖提供商：**`HERMES_INFERENCE_PROVIDER`**，或运行时 **`--provider`**。

**自定义 OpenAI 兼容端点**：在对象形式里设置 `base_url`（例如自建网关、兼容聚合服务）。

## 辅助模型（强烈建议一并检查）

Hermes 对看图、网页抽取、上下文压缩、审批等使用**独立轻量模型**。若只改主模型而不改辅助模型，可能出现「主模型很新、辅助任务仍用旧默认」的不一致。

```yaml
auxiliary:
  vision:
    provider: "auto"    # auto | openrouter | nous | codex | main
    model: ""           # 例："google/gemini-2.5-flash"；空则用提供商默认
  web_extract:
    provider: "auto"
    model: ""
  compression:
    provider: "auto"
    model: ""
  approval:
    provider: "auto"
    model: ""             # 建议快且便宜的模型
```

另有一处与「压缩摘要」相关：**`compression.summary_model`**（全文压缩时用），需保证上下文长度够用：

```yaml
compression:
  enabled: true
  threshold: 0.50
  summary_model: "google/gemini-3-flash-preview"
```

## 子代理 / 委派模型（若使用 delegate）

```yaml
delegation:
  model: ""           # 空则继承父会话模型
  provider: ""
  max_turns: ...
```

## 更换模型后的检查清单

1. **`hermes config migrate`**：补齐新 schema 字段、更新 `_config_version`。
2. 确认对应提供商已登录或已设置 API Key（勿写入本仓库）。
3. 若使用 **`provider: custom`** 或自建 **`base_url`**，用一条简单对话验证连通性。
4. 需要「推理强度」时，核对 **`agent.reasoning_effort`** 与运行时 `/reasoning` 是否与所选模型能力匹配。

## 参考

- 官方完整选项说明：[Configuration options](https://nousresearch-hermes-agent.mintlify.app/reference/configuration-options)（`~/.hermes/config.yaml` 全部字段）。
