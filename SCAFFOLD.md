# spec-driven-scaffold

A stack-agnostic project template for spec-driven development with OpenSpec, ADRs, and Claude Code conventions.

## Quick Start

1. Click **"Use this template"** on GitHub to create your new repo
2. Clone it locally
3. Open in Claude Code and run:

```
/init-project
```

This single command:
- Prompts for your project name, description, email, and tech stack
- Substitutes all `{{PLACEHOLDER}}` tokens across files
- Swaps in your project README
- Cleans up scaffold files (including this one)

4. Run `openspec init` to generate the OpenSpec commands and skills
5. Run `/init` to generate your `CLAUDE.md`
6. Start building: `/opsx:propose` or `/superpowers:brainstorming`

## What's Included

- **Convention docs** — `AGENTS.md`, `ARCHITECTURE.md`, `TESTING.md`, `TASKS.md` (all generic skeletons)
- **OpenSpec setup** — `openspec/config.yaml` ready for `openspec init`
- **ADR practice** — template + guide in `docs/adrs/`
- **Domain knowledge skeleton** — `docs/domain-knowledge.md`
- **Claude Code rules** — `.claude/rules/spec-driven-workflow.md` (always-loaded process knowledge)
- **CI** — ADR proposed-status email notifier

## What's NOT Included

No app code, no package manager, no runtime, no build tooling, no stack-specific config. Add those per project.
