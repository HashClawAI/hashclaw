# hashclaw

组织内 **AI Agent 相关资料** 的公共存放处：可分享的 **Skill**、提示词片段、工作流说明、工具约定等非代码或轻量脚本内容。

## 适合放什么

- **Skill 文档**（`SKILL.md` 风格）：给 Cursor / OpenClaw 等 Agent 看的操作说明、检查清单。
- **可公开的** prompt 模板、分类约定、命名规范。
- 与 Agent 相关的 **小工具脚本**（不含密钥、不含生产环境地址与账号）。

## 不要放什么

- **任何密钥**：API Key、token、私钥、Cookie、连接串、`.env` 全文。
- **个人隐私**、未脱敏的客户数据、内部未公开商业信息。
- 仅个人使用且含敏感路径/主机名的配置文件。

不确定是否敏感时，**默认不要提交**；可放占位符并在说明里写「本地配置项名称」。

## 目录约定

| 目录 | 用途 |
|------|------|
| `skills/` | 每个子目录或单文件一项 skill；优先 `SKILL.md` + 简短 `README` 说明适用场景。 |

之后若增加 `prompts/`、`workflows/` 等，在本 README 补一行即可。

## 协作

有内容后请 **先分支 → PR → 再合并**（仓库内 `.cursor/rules/github-pr-first.mdc` 对 Agent 同样生效）。

---

*HashClawAI internal — non-sensitive agent assets only.*
