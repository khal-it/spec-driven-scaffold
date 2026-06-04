# spec-driven-scaffold

A stack-agnostic project template for spec-driven development with [OpenSpec](https://github.com/Fission-AI/OpenSpec), ADRs, and Claude Code conventions.

No app code, no runtime, no build tooling — just the workflow discipline and documentation structure. Works with any stack.

## Usage

1. Click **"Use this template"** on GitHub to create your new repo
2. Clone it and open in Claude Code
3. Run `/init-project` — it prompts for your project name, description, email, and tech stack, substitutes all placeholders, and cleans up scaffold files
4. Run `openspec init` to generate OpenSpec commands and skills
5. Run `/init` to generate your `CLAUDE.md`
6. Start building: `/opsx:propose` or `/superpowers:brainstorming`

## What's Included

| File / Directory | Purpose |
| --- | --- |
| `AGENTS.md` | Universal coding conventions for AI agents (generic skeleton) |
| `ARCHITECTURE.md` | System architecture skeleton (systems, data model, tech stack, ADRs) |
| `TASKS.md` | Development roadmap skeleton (epic/slice format) |
| `TESTING.md` | Test strategy skeleton (pyramid, mocking, coverage, test-first) |
| `docs/adrs/` | ADR template + practice guide |
| `docs/domain-knowledge.md` | Domain rules skeleton |
| `openspec/config.yaml` | OpenSpec configuration (templated) |
| `.claude/rules/` | Always-loaded process rules (key-docs table, safety rules) |
| `.claude/commands/init-project.md` | Setup entry point |
| `.github/workflows/adr-proposed-check.yml` | Weekly email for ADRs still in "Proposed" status |
| `scaffold-init.sh` | Token substitution script (self-deletes after use) |

## Testing the Template

To verify the template works end-to-end:

```bash
# Create a test repo from the template
gh repo create my-test-project --template khal-it/spec-driven-scaffold --public --clone
cd my-test-project

# Run the init script with test values
./scaffold-init.sh

# Verify: no {{TOKENS}} remaining, README.md exists, SCAFFOLD.md deleted
grep -rn '{{' --include='*.md' --include='*.yaml' . | grep -v '.git/' | grep -v 'init-project.md'

# Clean up
cd ..
gh repo delete my-test-project --yes
rm -rf my-test-project
```

## What's NOT Included

No app code, no package manager, no language runtime, no build tooling, no stack-specific config. Add those per project after init.
