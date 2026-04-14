# skills

在此目录下为每个 **可公开** 的 Agent Skill 建子目录或单文件，例如：

```text
skills/
  my-skill/
    SKILL.md      # 主说明（YAML frontmatter + 正文）
    README.md     # 可选：人类读的简介、维护者
```

## SKILL 内容注意

- 不写真实 API Key；用环境变量名占位（如 `WECHAT_APP_ID`）。
- 引用外部链接时确认可公开。
- 若 skill 依赖私有仓库或内网，在文档里标明「仅内网可用」，并避免把内网 URL 写进本仓库（可用「联系维护者」代替）。
