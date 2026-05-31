# AGENTS.md

## Cursor Cloud specific instructions

### Repository overview

**hashclaw** is a documentation-only knowledge repository for AI Agent assets (skills, prompt templates, naming conventions). It contains **no runnable code, no dependencies, and no services**. The primary development workflow is editing Markdown files and committing via the PR-first process.

### Key facts

- **No build / lint / test commands exist.** There is no `package.json`, `requirements.txt`, `Makefile`, or CI pipeline.
- **The only tool required is `git`** (and optionally `gh` for creating PRs).
- All content is Markdown; validation is human review via PR.
- The repo-level Cursor rule at `.cursor/rules/github-pr-first.mdc` enforces a branch-then-PR workflow — never push directly to `main`.
- Sensitive data (API keys, tokens, `.env` files) must never be committed; see `.gitignore` and `README.md` for policy.

### Directory layout

| Directory | Purpose |
|-----------|---------|
| `skills/` | One sub-directory or file per public Agent Skill (`SKILL.md` + optional `README.md`). |

Future directories (`prompts/`, `workflows/`, etc.) will be documented in the root `README.md` when added.

### Validating changes

There is no automated test suite. To verify a skill or doc change locally:

1. Confirm Markdown renders correctly and YAML frontmatter (if present) is valid.
2. Ensure no secrets or internal URLs appear in the diff (`git diff`).
3. Follow the PR-first workflow: branch → push → `gh pr create` → review → merge.
