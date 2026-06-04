# spec-driven-scaffold Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Create a stack-agnostic GitHub template repository that carries a spec-driven development workflow (OpenSpec, ADRs, convention docs, `.claude` rules) with zero app code — ready to fork for any new project.

**Architecture:** All files live at repo root or in `docs/`, `openspec/`, `.claude/`, `.github/`. No `src/`, no app code, no package manager. `scaffold-init.sh` substitutes `{{TOKENS}}` across all files, then self-deletes. `.claude/rules/spec-driven-workflow.md` carries process knowledge (always loaded). The real `/init` generates `CLAUDE.md`; `/init-project` appends `@`-imports afterward.

**Tech Stack:** Shell (bash), Markdown, YAML. No runtime dependencies.

---

### Task 1: Initialize the git repo and create directory structure

**Files:**
- Create: `.gitkeep` files in `docs/plans/`, `docs/research/`, `openspec/specs/`, `openspec/changes/archive/`

- [ ] **Step 1: Initialize git repo**

```bash
cd /Users/khalithartmann/Desktop/Projects/spec-driven-scaffold
git init
```

- [ ] **Step 2: Create the full directory skeleton**

```bash
mkdir -p docs/adrs docs/plans docs/research
mkdir -p openspec/specs openspec/changes/archive
mkdir -p .claude/commands .claude/rules
mkdir -p .github/workflows
touch docs/plans/.gitkeep docs/research/.gitkeep
touch openspec/specs/.gitkeep openspec/changes/archive/.gitkeep
```

- [ ] **Step 3: Commit**

```bash
git add -A
git commit -m "chore: initialize directory skeleton"
```

---

### Task 2: Create `.gitignore`

**Files:**
- Create: `.gitignore`

This is a generic, stack-agnostic `.gitignore`. No Node/Python/Flutter specifics — those get added per project.

- [ ] **Step 1: Write `.gitignore`**

```gitignore
# Environment
.env
.env.local
.env.production
!.env.example
!.env.test

# Coverage
coverage/

# IDE
.vscode/
.idea/
*.swp
*.swo
*~

# OS
.DS_Store
Thumbs.db

# Logs
*.log

# Build output (generic)
dist/
build/
```

- [ ] **Step 2: Commit**

```bash
git add .gitignore
git commit -m "chore: add stack-agnostic .gitignore"
```

---

### Task 3: Create `.gitattributes`

**Files:**
- Create: `.gitattributes`

- [ ] **Step 1: Write `.gitattributes`**

```gitattributes
# OpenSpec specs/changes are generated planning artifacts, not shipped code.
# Collapse them in GitHub diffs/PRs and exclude them from language statistics.
openspec/** linguist-generated=true
```

- [ ] **Step 2: Commit**

```bash
git add .gitattributes
git commit -m "chore: add .gitattributes (collapse openspec in diffs)"
```

---

### Task 4: Create `.gitleaks.toml`

**Files:**
- Create: `.gitleaks.toml`

Genericized from grip-king: drop Billbee/Neon/Upstash-specific rules, keep the universal patterns (database URLs, SMTP, generic secrets) and safe-path allowlists.

- [ ] **Step 1: Write `.gitleaks.toml`**

```toml
minVersion = "8.25.0"

[extend]
useDefault = true

# Generic database connection URL with credentials
[[rules]]
id = "generic-database-url"
description = "Generic database connection URL with credentials"
regex = '''(?:postgres(?:ql)?|mysql|mongodb(?:\+srv)?)://[^:]+:[^@]+@[a-zA-Z0-9][^\s"']+'''
tags = ["database"]

# SMTP credentials
[[rules]]
id = "smtp-password"
description = "SMTP password or credential"
regex = '''(?i)smtp_(?:password|pass|credential|secret)\s*=\s*[^\s"']{8,}'''
tags = ["smtp", "email"]

# Globally safe paths and placeholder tokens
[[allowlists]]
description = "Globally safe paths and placeholder tokens"
paths = [
  '''\.env\.example$''',
  '''\.env\.test$''',
  '''docs/.*\.md$''',
  '''openspec/.*\.md$''',
]
regexTarget = "match"
regexes = [
  '''placeholder''',
  '''change-me-to''',
  '''localhost''',
  '''test-.*-secret''',
]
```

- [ ] **Step 2: Commit**

```bash
git add .gitleaks.toml
git commit -m "chore: add generic gitleaks secret-scanning config"
```

---

### Task 5: Create `docs/adrs/ADR-000-template.md` and `docs/adrs/README.md`

**Files:**
- Create: `docs/adrs/ADR-000-template.md`
- Create: `docs/adrs/README.md`

- [ ] **Step 1: Write the ADR template**

Copy the template verbatim from grip-king — it's already generic:

```markdown
# ADR-NNN: Title

## Status

Proposed | Accepted | Superseded by [ADR-NNN](ADR-NNN-title.md)

## Date

YYYY-MM-DD

## Context

What is the issue that we are seeing that motivates this decision or change?

## Decision

What is the change that we are proposing and/or doing?

## Consequences

### Positive

- ...

### Negative

- ...

### Neutral

- ...
```

- [ ] **Step 2: Write `docs/adrs/README.md`**

```markdown
# Architecture Decision Records

Lightweight records of non-trivial technical and architectural decisions.

## When to write an ADR

- Vendor or tool selection
- Integration approach choices
- Data ownership boundaries
- Deferred features with rationale
- Storage, hosting, or infrastructure decisions

## When NOT to write an ADR

- Code style choices (linter handles this)
- Naming conventions (already in AGENTS.md)
- Routine implementation patterns

## Conventions

- Follow the template: `ADR-000-template.md`
- Number sequentially: `ADR-NNN-kebab-case-title.md`
- Status: `Proposed` for pending decisions, `Accepted` for finalized
- When a decision is superseded, update the old ADR's status to
  `Superseded by [ADR-NNN](link)` and link to the new one
```

- [ ] **Step 3: Commit**

```bash
git add docs/adrs/
git commit -m "docs: add ADR template and practice guide"
```

---

### Task 6: Create `docs/domain-knowledge.md` skeleton

**Files:**
- Create: `docs/domain-knowledge.md`

- [ ] **Step 1: Write the skeleton**

```markdown
# Domain Knowledge: {{PROJECT_NAME}}

> Document domain rules, business invariants, and industry-specific knowledge
> that agents must understand to implement features correctly. This is the
> single source of truth for "how the business works" — not code comments,
> not scattered across PRs.

<!-- Replace the sections below with your project's domain rules. -->

## Key Concepts

<!-- Define the core entities and their relationships. -->

## Business Rules

<!-- Document invariants that must be enforced in code. -->

## Regulatory / Compliance

<!-- Any legal, tax, or industry requirements that affect implementation. -->
```

- [ ] **Step 2: Commit**

```bash
git add docs/domain-knowledge.md
git commit -m "docs: add domain-knowledge skeleton"
```

---

### Task 7: Create `openspec/config.yaml`

**Files:**
- Create: `openspec/config.yaml`

- [ ] **Step 1: Write the templated config**

```yaml
schema: spec-driven

context: |
  {{PROJECT_NAME}}.
  Tech stack: {{STACK}}
  Domain rules: docs/domain-knowledge.md
  Architecture decisions: docs/adrs/
  Architecture: ARCHITECTURE.md
  Coding conventions: AGENTS.md
```

- [ ] **Step 2: Commit**

```bash
git add openspec/config.yaml
git commit -m "chore: add templated openspec config"
```

---

### Task 8: Create `AGENTS.md` (genericized)

**Files:**
- Create: `AGENTS.md`

Universal coding conventions only — no NestJS, Prisma, SvelteKit, tire-domain specifics. Retains: Error Handling principles, Environment & Configuration, Naming Conventions, Import Conventions, Testing, Logging, ADR practice, Git Conventions, Code Style. Adds placeholder heading for stack-specific conventions.

- [ ] **Step 1: Write `AGENTS.md`**

```markdown
# AGENTS.md

Universal coding conventions for AI agents working on {{PROJECT_NAME}}.

## Architecture Pattern

<!-- Define your project's architecture pattern here.
     Examples: vertical slice, layered, hexagonal, microservices. -->

## Stack-Specific Conventions

<!-- Fill in per project: framework patterns, ORM usage, frontend conventions,
     component library rules, API conventions, etc. -->

## Error Handling

- Define a standard error envelope for your API (status code, error type, message, details)
- Validation errors: return field-level details
- Business logic errors: throw typed exceptions with error codes, not raw errors
- Never expose internal details (stack traces, SQL errors) to API consumers
- External API errors: catch in the integration layer, log with context, re-throw or queue for retry
- Webhook receivers: return 200 immediately, process asynchronously, log failures for retry

## Environment & Configuration

- Validate all environment variables at startup — fail fast, not at first use
- `.env.example` committed with placeholder values. `.env` is gitignored
- Never import environment variables directly in business logic — use a config service/module
- Secrets (API keys, DB credentials): `.env` only, never in code or config files

## Naming Conventions

- Files: `kebab-case`
- Classes/types: `PascalCase`
- Functions/variables: `camelCase` (or `snake_case` for Python projects)
- Database columns: `snake_case`
- Test files: co-located with source, named `*.spec.*` or `*.test.*`

## Import Conventions

- Use path aliases where the language/tooling supports it — avoid deep relative imports
- Group imports: standard library, external packages, internal modules, relative imports
- No barrel files (re-export index files) unless they define a module's public API

## Testing

- **Test-first workflow:** write failing tests that specify behavior, then implement to pass them
- Tests are executable specifications — read tests before implementing, not after
- Coverage thresholds: 80% lines/functions/branches/statements for business logic
- Descriptive test names: one behavior per test
- Co-locate unit tests with source
- See `TESTING.md` for full strategy

## Logging

- One logger instance per class/module
- Log levels: `error` (unrecoverable), `warn` (degraded but recoverable), `info` (business events), `debug` (dev only)
- Structured context: always include relevant IDs as structured fields
- Never log secrets, tokens, payment data, or PII

## Architecture Decision Records

When making or encountering a non-trivial technical or architectural decision, document it as an ADR in `docs/adrs/`:

- Follow the template in `docs/adrs/ADR-000-template.md`
- Number sequentially: `ADR-NNN-kebab-case-title.md`
- Use status `Proposed` for decisions pending confirmation, `Accepted` for finalized decisions
- When a decision supersedes an earlier one, update the old ADR's status to `Superseded by [ADR-NNN](link)`
- See `docs/adrs/README.md` for guidance on when to write (and not write) an ADR

## Git Conventions

- Conventional commits: `feat:`, `fix:`, `refactor:`, `test:`, `docs:`, `chore:`
- One logical change per commit
- Branch naming: `feature/{feature-name}`, `fix/{bug-name}`
- Never force-push to `main`

## Code Style

- Enforce via linter + formatter (not documented here — configure per stack)
- Max file length: ~300 lines — split if larger
- Prefer composition over inheritance
- No fire-and-forget async calls — use a job queue for background work
```

- [ ] **Step 2: Commit**

```bash
git add AGENTS.md
git commit -m "docs: add genericized AGENTS.md (universal coding conventions)"
```

---

### Task 9: Create `ARCHITECTURE.md` skeleton

**Files:**
- Create: `ARCHITECTURE.md`

- [ ] **Step 1: Write the templated skeleton**

```markdown
# {{PROJECT_NAME}} — System Architecture

> System architecture decisions, data model design, tech stack choices, and
> infrastructure planning for {{PROJECT_NAME}}.

---

## 1. Systems Overview

<!-- List the major systems/components your project needs.
     Example table:
     | # | System | Purpose |
     | - | ------ | ------- |
     | 1 | API    | ...     |
-->

---

## 2. Build vs. Buy Decisions

<!-- For each system above, document whether you build or buy, and why.
     | Category | Solution | Status |
     | -------- | -------- | ------ |
-->

---

## 3. Data Model

### Design Principles

<!-- Document your data model's guiding principles.
     Examples: ledger pattern for audit trails, soft deletes, tenant isolation. -->

<!-- Add your data model layers/tables here. -->

---

## 4. Tech Stack

<!-- Document your chosen technologies and why.

### Backend
### Frontend
### Infrastructure
-->

---

## 5. Resolved Architecture Decisions

<!-- Link to ADRs for decisions already made.
     - [x] **Decision name:** summary. See [ADR-NNN](docs/adrs/ADR-NNN-title.md).
-->

---

_Created from spec-driven-scaffold template._
```

- [ ] **Step 2: Commit**

```bash
git add ARCHITECTURE.md
git commit -m "docs: add ARCHITECTURE.md skeleton"
```

---

### Task 10: Create `TASKS.md` skeleton

**Files:**
- Create: `TASKS.md`

- [ ] **Step 1: Write the templated skeleton**

```markdown
# {{PROJECT_NAME}} — Development Roadmap

> Vertical slices, not layers. Every slice ships an independently usable
> capability. Slice size follows OpenSpec's rule: one capability per change,
> independently shippable.

## How to read this roadmap

- **Epic** = a thematic feature area (preserves strategy + dependency story).
- **Slice** = one capability, one OpenSpec change, one demoable feature.
- **`(infra)`** = infrastructure task with no user-facing UI.
- Each non-infra slice lists its **Demo:** — the thing you can do once it lands.

---

## Completed Infrastructure

- [ ] Project scaffold (repo, CI, basic tooling)

---

## Epic 1: [First Feature Area]

<!-- Break into slices. Each slice = one OpenSpec change.

### Slice 1.1: [Capability Name]

**Demo:** [What can you do after this lands?]

**Scope:**
- [ ] ...
-->
```

- [ ] **Step 2: Commit**

```bash
git add TASKS.md
git commit -m "docs: add TASKS.md roadmap skeleton"
```

---

### Task 11: Create `TESTING.md` (genericized)

**Files:**
- Create: `TESTING.md`

Universal testing spine — no Vitest/Playwright/MSW config blocks. References "choose per stack" for tooling.

- [ ] **Step 1: Write `TESTING.md`**

```markdown
# Testing Guide

## Test Pyramid

| Layer       | What to Test                                         |
| ----------- | ---------------------------------------------------- |
| Unit        | Services, business logic, utilities, components      |
| Integration | Modules + real database + mocked external APIs       |
| E2E         | Full application stack, critical user journeys       |

Choose test runner, assertion library, and mocking tools per stack.

## Mocking Strategy

- **Database (unit tests):** use mocks or in-memory substitutes — never hit a real database
- **Database (integration tests):** use a real database with transaction rollback or test containers
- **External APIs:** mock all HTTP calls to third-party services. Set unhandled-request mode to `error` to catch accidental real calls
- **Never call real external services** in automated tests

## Test Data

- Use **factories** to generate typed, realistic test data
- Store recorded API responses as **fixtures** for deterministic replay
- Define **custom matchers** for domain-specific assertions

## Coverage

- Thresholds: 80% lines, functions, branches, statements for business logic
- Coverage gates block merging if thresholds drop

## Test-First Workflow

1. Write a failing test that specifies behavior
2. Implement the minimal code to make it pass
3. CI validates no regressions
4. Review the implementation

## File Conventions

- Co-locate unit tests with source (e.g. `foo.spec.ts` next to `foo.ts`)
- Integration tests in a dedicated `test/integration/` directory
- E2E tests in a dedicated `tests/e2e/` directory
- Factories in `test/factories/`
- Mock handlers in `test/mocks/`

## Running Tests

<!-- Fill in per stack:
```bash
# Unit tests
# Integration tests
# E2E tests
# Coverage
```
-->
```

- [ ] **Step 2: Commit**

```bash
git add TESTING.md
git commit -m "docs: add genericized TESTING.md"
```

---

### Task 12: Create `.claude/rules/spec-driven-workflow.md`

**Files:**
- Create: `.claude/rules/spec-driven-workflow.md`

This is the most important file — it carries the spec-driven process knowledge that is always loaded into context. References OpenSpec docs rather than manually documenting the workflow.

- [ ] **Step 1: Write the rules file**

```markdown
# Spec-Driven Development Workflow

This project follows spec-driven development using OpenSpec.

## Key Documents

Read these before starting work:

| Document                   | Purpose                                           | When to Read                              |
| -------------------------- | ------------------------------------------------- | ----------------------------------------- |
| `TASKS.md`                 | Development roadmap — epics, slices, scope, order | Before starting new work                  |
| `ARCHITECTURE.md`          | Data model, tech stack, infra, resolved decisions | Before cross-module or architectural work |
| `TESTING.md`               | Test tools, pyramid, mocking strategy, conventions| Before writing or modifying tests         |
| `AGENTS.md`                | Universal coding conventions for AI agents        | At session start                          |
| `docs/domain-knowledge.md` | Domain rules and business invariants              | When implementing domain features         |
| `docs/adrs/`               | Architecture Decision Records                     | Before making design choices              |
| `openspec/`                | Feature specs + changes (OpenSpec)                | Before implementing a feature             |

## Development Workflow

Follow the spec-driven development workflow defined by OpenSpec. The OpenSpec
commands and skills in `.claude/commands/` and `.claude/skills/` (generated by
`openspec init`) are the authoritative reference for the workflow steps. Use them
to propose, implement, and archive changes.

Write or update tests before (or alongside) implementation — tests are
executable specifications.

## Safety Rules

- Never commit secrets, API keys, or credentials (use `.env` files)
- Never force-push to `main`
- Never run destructive database operations without explicit confirmation
- Always run tests and type-check before marking work complete
- When making non-trivial technical or architectural decisions, document them as
  ADRs in `docs/adrs/` following `ADR-000-template.md`
```

- [ ] **Step 2: Commit**

```bash
git add .claude/rules/spec-driven-workflow.md
git commit -m "chore: add spec-driven-workflow rule (always-loaded process knowledge)"
```

---

### Task 13: Create `.claude/rules/architecture-diagrams.md`

**Files:**
- Create: `.claude/rules/architecture-diagrams.md`

- [ ] **Step 1: Write the rule**

```markdown
---
paths:
  - 'docs/architecture-*'
  - 'ARCHITECTURE.md'
---

# Architecture Diagram Sync Rule

When changing system architecture (adding/removing services, changing data flows,
renaming components, modifying integration paths), update all architecture diagrams
in `docs/` to reflect the change.

Do not leave diagrams stale after architecture changes.
```

- [ ] **Step 2: Commit**

```bash
git add .claude/rules/architecture-diagrams.md
git commit -m "chore: add architecture-diagrams sync rule"
```

---

### Task 14: Create `.github/workflows/adr-proposed-check.yml`

**Files:**
- Create: `.github/workflows/adr-proposed-check.yml`

Genericized from grip-king: replace `Grip King` → `{{PROJECT_NAME}}`, hardcoded email → `{{AUTHOR_EMAIL}}` (or repo secret).

- [ ] **Step 1: Write the workflow**

```yaml
# ADR Proposed Status Notifier
#
# Scans docs/adrs/ for ADRs still in "Proposed" status and sends an email notification.
# Runs weekdays at 08:00 UTC. Can also be triggered manually.
#
# Required repository secrets:
#   SMTP_SERVER   - SMTP host (e.g. smtp.gmail.com)
#   SMTP_PORT     - SMTP port (e.g. 587)
#   SMTP_USERNAME - SMTP login username
#   SMTP_PASSWORD - SMTP app password or credential

name: ADR Proposed Status Check

on:
  schedule:
    - cron: '0 8 * * 1-5'
  workflow_dispatch:

jobs:
  check-proposed-adrs:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Scan ADRs for Proposed status
        id: scan
        run: |
          summary=""
          details=""
          count=0
          for file in docs/adrs/ADR-*.md; do
            filename=$(basename "$file")
            if [ "$filename" = "ADR-000-template.md" ]; then
              continue
            fi

            status_text=$(sed -n '/^## Status$/,/^## /{ /^## Status$/d; /^## /d; p; }' "$file" | head -5)

            if echo "$status_text" | grep -qi "Proposed"; then
              title=$(grep -m1 '^# ' "$file" | sed 's/^# //')
              adr_number=$(echo "$filename" | grep -o 'ADR-[0-9]*')
              short_title="${title#*: }"
              status_line=$(echo "$status_text" | grep -i "Proposed" | sed 's/^[[:space:]]*//')

              context=$(sed -n '/^## Context$/,/^## /{ /^## Context$/d; /^## /d; p; }' "$file" | sed '/^$/d' | head -20)
              decision=$(sed -n '/^## Decision$/,/^## /{ /^## Decision$/d; /^## /d; p; }' "$file" | sed '/^$/d' | head -10)

              context_html=$(echo "$context" | sed 's/$/<br>/')
              decision_html=$(echo "$decision" | sed 's/$/<br>/')

              summary="${summary}<li><strong>${adr_number}</strong> — ${short_title}</li>\n"
              details="${details}<tr><td style=\"padding:16px 0 4px 0;\"><h3 style=\"margin:0;\">${title}</h3></td></tr>\n"
              details="${details}<tr><td><strong>Status:</strong> ${status_line}</td></tr>\n"
              details="${details}<tr><td><strong>Context:</strong><br>${context_html}</td></tr>\n"
              details="${details}<tr><td><strong>Decision:</strong><br>${decision_html}</td></tr>\n"
              details="${details}<tr><td><hr></td></tr>\n"

              count=$((count + 1))
            fi
          done

          if [ -z "$summary" ]; then
            echo "found=false" >> "$GITHUB_OUTPUT"
            echo "No ADRs in Proposed status."
          else
            echo "found=true" >> "$GITHUB_OUTPUT"
            echo "count=${count}" >> "$GITHUB_OUTPUT"
            {
              echo "summary<<EOF"
              echo -e "$summary"
              echo "EOF"
            } >> "$GITHUB_OUTPUT"
            {
              echo "details<<EOF"
              echo -e "$details"
              echo "EOF"
            } >> "$GITHUB_OUTPUT"
            echo "Found ${count} proposed ADR(s)."
          fi

      - name: Send email notification
        if: steps.scan.outputs.found == 'true'
        uses: dawidd6/action-send-mail@v3
        with:
          server_address: ${{ secrets.SMTP_SERVER }}
          server_port: ${{ secrets.SMTP_PORT }}
          username: ${{ secrets.SMTP_USERNAME }}
          password: ${{ secrets.SMTP_PASSWORD }}
          subject: '{{PROJECT_NAME}}: ${{ steps.scan.outputs.count }} ADR(s) pending decision'
          to: '{{AUTHOR_EMAIL}}'
          from: ${{ secrets.SMTP_USERNAME }}
          html_body: |
            <html><body style="font-family:sans-serif;margin:0;padding:24px;background:#f8fafc;">
              <h1 style="font-size:18px;">{{PROJECT_NAME}} — ADR Review</h1>
              <p><strong>${{ steps.scan.outputs.count }}</strong> ADR(s) in Proposed status:</p>
              <ul>${{ steps.scan.outputs.summary }}</ul>
              <table width="100%">${{ steps.scan.outputs.details }}</table>
              <p style="color:#94a3b8;font-size:12px;margin-top:24px;">
                Automated daily check from <code>adr-proposed-check</code> workflow
              </p>
            </body></html>
```

- [ ] **Step 2: Commit**

```bash
git add .github/workflows/adr-proposed-check.yml
git commit -m "ci: add ADR proposed-status email notifier (genericized)"
```

---

### Task 15: Create `README.tpl.md`

**Files:**
- Create: `README.tpl.md`

This becomes `README.md` after `scaffold-init.sh` runs.

- [ ] **Step 1: Write the template README**

```markdown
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
```

- [ ] **Step 2: Commit**

```bash
git add README.tpl.md
git commit -m "docs: add README template (becomes README.md after init)"
```

---

### Task 16: Create `SCAFFOLD.md`

**Files:**
- Create: `SCAFFOLD.md`

The pre-init README. Tells the user exactly what to do. Deleted by `scaffold-init.sh`.

- [ ] **Step 1: Write `SCAFFOLD.md`**

```markdown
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
```

- [ ] **Step 2: Commit**

```bash
git add SCAFFOLD.md
git commit -m "docs: add SCAFFOLD.md (pre-init usage guide)"
```

---

### Task 17: Create `scaffold-init.sh`

**Files:**
- Create: `scaffold-init.sh`

The core init script. Prompts for five token values, substitutes them across all tracked files using `perl` (portable across macOS and Linux — avoids BSD vs GNU `sed` issues), renames `README.tpl.md` → `README.md`, deletes `SCAFFOLD.md`, `README.tpl.md`, and itself.

- [ ] **Step 1: Write `scaffold-init.sh`**

```bash
#!/usr/bin/env bash
set -euo pipefail

# spec-driven-scaffold init script
# Prompts for project details, substitutes {{TOKENS}}, cleans up scaffold files.

echo "=== spec-driven-scaffold init ==="
echo ""

# Prompt for values
read -rp "Project name (human-readable, e.g. 'Acme Widgets'): " PROJECT_NAME
read -rp "Project slug (kebab-case, e.g. 'acme-widgets'): " PROJECT_SLUG
read -rp "One-line description: " PROJECT_DESCRIPTION
read -rp "Author email (for notifications): " AUTHOR_EMAIL
read -rp "Tech stack (free text, e.g. 'Python + FastAPI + Postgres'): " STACK

if [[ -z "$PROJECT_NAME" || -z "$PROJECT_SLUG" ]]; then
  echo "Error: project name and slug are required."
  exit 1
fi

echo ""
echo "Substituting tokens..."

# Find all tracked text files (exclude .git, binary files, and this script's temp state)
# Use perl for portable in-place editing (works on macOS + Linux without sed -i differences)
find . -type f \
  -not -path './.git/*' \
  -not -path './node_modules/*' \
  -not -name '*.png' \
  -not -name '*.jpg' \
  -not -name '*.ico' \
  -not -name '*.woff*' \
  -not -name 'scaffold-init.sh' \
  -print0 | while IFS= read -r -d '' file; do
    perl -pi -e "
      s/\\{\\{PROJECT_NAME\\}\\}/$PROJECT_NAME/g;
      s/\\{\\{PROJECT_SLUG\\}\\}/$PROJECT_SLUG/g;
      s/\\{\\{PROJECT_DESCRIPTION\\}\\}/$PROJECT_DESCRIPTION/g;
      s/\\{\\{AUTHOR_EMAIL\\}\\}/$AUTHOR_EMAIL/g;
      s/\\{\\{STACK\\}\\}/$STACK/g;
    " "$file" 2>/dev/null || true
done

echo "Renaming README.tpl.md -> README.md..."
if [[ -f "README.tpl.md" ]]; then
  mv README.tpl.md README.md
fi

echo "Cleaning up scaffold files..."
rm -f SCAFFOLD.md

echo "Staging changes..."
git add -A

echo ""
echo "Done! Next steps:"
echo "  1. Run 'openspec init' to generate OpenSpec commands/skills"
echo "  2. Run '/init' in Claude Code to generate CLAUDE.md"
echo "  3. Review and commit the changes"
echo ""

# Self-delete
rm -f "$0"
```

- [ ] **Step 2: Make it executable**

```bash
chmod +x scaffold-init.sh
```

- [ ] **Step 3: Commit**

```bash
git add scaffold-init.sh
git commit -m "feat: add scaffold-init.sh (token substitution + cleanup)"
```

---

### Task 18: Create `.claude/commands/init-project.md`

**Files:**
- Create: `.claude/commands/init-project.md`

The Claude Code slash command that orchestrates the full setup.

- [ ] **Step 1: Write the command**

```markdown
# Initialize Project from Scaffold

Run the scaffold init script, then guide the user through the remaining setup steps.

## Steps

1. **Run the init script.** Execute `./scaffold-init.sh` in the project root. It will prompt for project name, slug, description, email, and tech stack, then substitute all `{{PLACEHOLDER}}` tokens across files and clean up scaffold files.

2. **Run `openspec init`.** This generates the OpenSpec `.claude` commands and skills. Run: `openspec init`

3. **Tell the user to run `/init`.** You cannot invoke `/init` yourself (slash commands cannot call other slash commands). Tell the user: "Now run `/init` to generate your CLAUDE.md. Once it's done, I'll add the @-imports."

4. **After the user confirms `/init` is done**, append these lines to the end of `CLAUDE.md`:

```
## Imported Context

@ARCHITECTURE.md
@AGENTS.md
@TESTING.md
```

5. **Stage and summarize.** Run `git add -A` and tell the user what was set up. Suggest they review and commit.
```

- [ ] **Step 2: Commit**

```bash
git add .claude/commands/init-project.md
git commit -m "feat: add /init-project command (scaffold setup orchestrator)"
```

---

### Task 19: Verify the full file tree

- [ ] **Step 1: List all files and confirm against spec**

```bash
find . -not -path './.git/*' -type f | sort
```

Expected output (order may vary):

```
./.claude/commands/init-project.md
./.claude/rules/architecture-diagrams.md
./.claude/rules/spec-driven-workflow.md
./.gitattributes
./.github/workflows/adr-proposed-check.yml
./.gitignore
./.gitleaks.toml
./AGENTS.md
./ARCHITECTURE.md
./README.tpl.md
./SCAFFOLD.md
./TASKS.md
./TESTING.md
./docs/adrs/ADR-000-template.md
./docs/adrs/README.md
./docs/domain-knowledge.md
./docs/plans/.gitkeep
./docs/plans/2026-06-04-spec-driven-scaffold-design.md
./docs/plans/2026-06-04-spec-driven-scaffold-plan.md
./docs/research/.gitkeep
./openspec/changes/archive/.gitkeep
./openspec/config.yaml
./openspec/specs/.gitkeep
./scaffold-init.sh
```

- [ ] **Step 2: Verify no grip-king-specific content leaked in**

```bash
grep -r "Grip King\|grip-king\|tire\|Billbee\|NestJS\|SvelteKit\|Prisma\|BullMQ\|Vitest\|Playwright" \
  --include='*.md' --include='*.yaml' --include='*.yml' --include='*.toml' --include='*.sh' \
  . | grep -v '.git/' | grep -v 'docs/plans/'
```

Expected: no matches (the design/plan docs in `docs/plans/` are allowed to reference grip-king).

- [ ] **Step 3: Verify all `{{TOKENS}}` are present where expected**

```bash
grep -rn '{{PROJECT_NAME}}\|{{PROJECT_SLUG}}\|{{PROJECT_DESCRIPTION}}\|{{AUTHOR_EMAIL}}\|{{STACK}}' \
  --include='*.md' --include='*.yaml' --include='*.yml' --include='*.sh' . | grep -v '.git/'
```

Expected: tokens appear in `AGENTS.md`, `ARCHITECTURE.md`, `TASKS.md`, `README.tpl.md`, `docs/domain-knowledge.md`, `openspec/config.yaml`, `.github/workflows/adr-proposed-check.yml`. NOT in `.claude/rules/` (those are permanent, token-free).

---

### Task 20: Test `scaffold-init.sh` end-to-end

- [ ] **Step 1: Create a temporary test copy**

```bash
cd /tmp
git clone /Users/khalithartmann/Desktop/Projects/spec-driven-scaffold scaffold-test
cd scaffold-test
```

- [ ] **Step 2: Run the init script with test values**

```bash
echo -e "Test Project\ntest-project\nA test project\ntest@example.com\nPython + Flask" | ./scaffold-init.sh
```

- [ ] **Step 3: Verify token substitution worked**

```bash
grep -rn '{{' . --include='*.md' --include='*.yaml' --include='*.yml' | grep -v '.git/'
```

Expected: no `{{` tokens remaining (except possibly in `docs/plans/` design docs which reference the token syntax in prose).

- [ ] **Step 4: Verify scaffold cleanup**

```bash
ls SCAFFOLD.md 2>/dev/null && echo "FAIL: SCAFFOLD.md still exists" || echo "OK: SCAFFOLD.md deleted"
ls scaffold-init.sh 2>/dev/null && echo "FAIL: scaffold-init.sh still exists" || echo "OK: scaffold-init.sh deleted"
ls README.md && echo "OK: README.md exists" || echo "FAIL: README.md missing"
ls README.tpl.md 2>/dev/null && echo "FAIL: README.tpl.md still exists" || echo "OK: README.tpl.md deleted"
```

Expected: all OK lines.

- [ ] **Step 5: Verify substituted content**

```bash
head -3 README.md
# Should show: # Test Project
head -1 AGENTS.md
# Should show: # AGENTS.md (content should reference "Test Project")
head -5 openspec/config.yaml
# Should show context with "Test Project" and "Python + Flask"
```

- [ ] **Step 6: Clean up test copy**

```bash
rm -rf /tmp/scaffold-test
```

---

### Task 21: Remove plan docs from the scaffold and commit final state

The `docs/plans/` directory contains the design spec and this implementation plan — they document the scaffold's creation and should not ship in the template.

- [ ] **Step 1: Move plan docs out of the scaffold**

```bash
cp docs/plans/2026-06-04-spec-driven-scaffold-design.md /tmp/
cp docs/plans/2026-06-04-spec-driven-scaffold-plan.md /tmp/
rm docs/plans/2026-06-04-spec-driven-scaffold-design.md
rm docs/plans/2026-06-04-spec-driven-scaffold-plan.md
```

- [ ] **Step 2: Commit the clean scaffold**

```bash
git add -A
git commit -m "chore: remove scaffold creation docs from template"
```

- [ ] **Step 3: Restore plan docs for reference (outside the template)**

The plan docs are useful for reference but shouldn't be in the template. They've been backed up to `/tmp/`. Optionally move them to a non-tracked location or keep them in git history.

---

### Task 22: Create GitHub remote and push

- [ ] **Step 1: Create the GitHub repo**

```bash
gh repo create spec-driven-scaffold --public --source=. --description "Stack-agnostic project template for spec-driven development with OpenSpec, ADRs, and Claude Code conventions"
```

- [ ] **Step 2: Push**

```bash
git push -u origin main
```

- [ ] **Step 3: Mark as template repository**

```bash
gh repo edit spec-driven-scaffold --template
```

- [ ] **Step 4: Verify**

Open the repo on GitHub and confirm "Use this template" button appears.

---

Plan complete and saved to `docs/plans/2026-06-04-spec-driven-scaffold-plan.md`. Two execution options:

**1. Subagent-Driven (recommended)** - I dispatch a fresh subagent per task, review between tasks, fast iteration

**2. Inline Execution** - Execute tasks in this session using executing-plans, batch execution with checkpoints

Which approach?