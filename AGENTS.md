# AGENTS.md

## Cursor Cloud specific instructions

This is a **documentation-only repository** for HashClawAI. It stores shareable AI Agent skills, prompt snippets, workflow descriptions, and tool conventions. There is **no runnable application, no build system, and no automated tests**.

### Repository structure

| Path | Purpose |
|------|---------|
| `skills/` | One sub-directory or single file per public Agent Skill (prefer `SKILL.md` + optional `README.md`). |
| `.cursor/rules/` | Cursor workspace rules enforced on agents. |

### Key conventions

- **PR-first workflow**: All changes must go through a feature branch and PR before merging to `main`. See `.cursor/rules/github-pr-first.mdc` for enforcement details.
- **No secrets**: Never commit API keys, tokens, private keys, `.env` contents, or connection strings. Use environment variable name placeholders instead.
- **No dependencies to install**: There are no `package.json`, `requirements.txt`, `Makefile`, or similar files. The only tool needed is `git`.

### Development workflow

1. Create a branch off `main`.
2. Add or edit Markdown files (skills, prompts, workflows).
3. Open a PR and merge after review.

No lint, build, or test commands exist for this repository.
