# Parallel AI PR reviews

`.github/workflows/ai-pr-review.yml` runs independent, tool-disabled Pi reviews with Gemini, OpenAI, and Claude.

Configure these repository secrets:

- `GEMINI_API_KEY`
- `OPENAI_API_KEY`
- `ANTHROPIC_API_KEY`

A missing secret skips only its reviewer and updates that reviewer's sticky comment. Model defaults are pinned in the workflow and can be overridden with repository variables:

- `GEMINI_REVIEW_MODEL`
- `OPENAI_REVIEW_MODEL`
- `CLAUDE_REVIEW_MODEL`

The context-building job has no secrets. It supplies each reviewer with `CLAUDE.md`, a bounded sanitized diff, an endpoint inventory, and deterministic validation output. Reviewer jobs do not check out or execute pull request code; each starts a fresh Pi process with tools, extensions, MCP, skills, prompt templates, themes, context discovery, and session persistence disabled.
