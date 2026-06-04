# {{PROJECT_NAME}}

{{PROJECT_DESCRIPTION}}

## Tech Stack

{{STACK}}

## Getting Started

<!-- Fill in per project: install steps, dev server, etc. -->

## Development Workflow

This project uses spec-driven development with [OpenSpec](https://github.com/Fission-AI/OpenSpec).

1. Run `/init-project` in Claude Code to initialize (if not already done)
2. Use OpenSpec commands to propose, implement, and archive changes
3. See `AGENTS.md` for coding conventions, `TESTING.md` for test strategy

## Project Structure

| Document                   | Purpose                                           |
| -------------------------- | ------------------------------------------------- |
| `TASKS.md`                 | Development roadmap                               |
| `ARCHITECTURE.md`          | System architecture and data model                |
| `TESTING.md`               | Test strategy and conventions                     |
| `AGENTS.md`                | AI agent coding conventions                       |
| `docs/domain-knowledge.md` | Domain rules and business invariants              |
| `docs/adrs/`               | Architecture Decision Records                     |
| `openspec/`                | Feature specs and changes                         |

## Architecture Decision Records

Non-trivial technical decisions are documented in `docs/adrs/`. See `docs/adrs/README.md` for when and how to write them.
