# Design: spec-driven-scaffold

> Status: Approved (brainstorming) — 2026-06-04
> A stack-agnostic, fork-able GitHub template repo that carries a spec-driven
> development workflow and documentation discipline, with zero stack-specific code.

## 1. Goal

Provide a GitHub **template repository** that any new project can spin up from
("Use this template" → run one init script → ready to work). It carries the
*workflow and documentation discipline* extracted from `grip-king-ecom` —
OpenSpec, ADRs, the `CLAUDE.md` → docs orientation system, and universal agent
coding conventions — but **no application code and no stack assumptions**.

New projects will span Flutter, Python, and web, so the scaffold must be
genuinely stack-agnostic.

## 2. Decisions (from brainstorming)

| Axis | Decision |
| --- | --- |
| Target stack | Stack-agnostic — no app code |
| Convention docs | Genericized to universal principles (no TS/NestJS/Svelte specifics) |
| Distribution | GitHub **template repository** + init script |
| Placeholder fill-in | `scaffold-init.sh` substitutes `{{TOKENS}}`, then self-deletes |
| OpenSpec `.claude` glue | **Not vendored** — run `openspec init` to generate it (always current) |
| Repo name | `spec-driven-scaffold` |
| CLAUDE.md generation | Use the real `/init` — never reimplement it (see §7) |
| Spec-driven process knowledge | Lives in `.claude/rules/spec-driven-workflow.md` — always loaded, upstream-proof |

## 3. File Tree

```
spec-driven-scaffold/
├── SCAFFOLD.md                 # How to use the template; deleted by init script.
├── scaffold-init.sh            # Prompts for name/desc/email/stack, substitutes
│                               #   {{TOKENS}} across all files, swaps in README,
│                               #   then deletes SCAFFOLD.md, README.tpl.md, itself.
├── README.tpl.md               # Becomes README.md after init (templated).
├── AGENTS.md                   # Universal conventions: test-first, error envelopes,
│                               #   ADR practice, naming, logging, env/config, git,
│                               #   import grouping. NO stack specifics.
├── ARCHITECTURE.md             # Skeleton: systems overview · data model ·
│                               #   tech stack · resolved decisions. Templated.
├── TASKS.md                    # Roadmap skeleton (slice-based format).
├── TESTING.md                  # Universal: test pyramid, mocking strategy,
│                               #   coverage thresholds, test-first workflow.
├── .gitignore
├── .gitattributes
├── .gitleaks.toml              # Secret-scanning config (generic).
├── docs/
│   ├── adrs/
│   │   ├── ADR-000-template.md
│   │   └── README.md           # ADR practice: numbering, statuses, when to write.
│   ├── domain-knowledge.md     # Skeleton (project domain rules).
│   ├── plans/                  # Design-doc location (this file lives here).
│   │   └── .gitkeep
│   └── research/
│       └── .gitkeep
├── openspec/
│   ├── config.yaml             # Templated `context` block.
│   ├── specs/
│   │   └── .gitkeep
│   └── changes/
│       └── archive/
│           └── .gitkeep
├── .claude/
│   ├── commands/
│   │   └── init-project.md     # Setup entry point. Orchestrates:
│   │                           #   (1) run scaffold-init.sh,
│   │                           #   (2) run `openspec init`,
│   │                           #   (3) tell user to run `/init`,
│   │                           #   (4) append @-imports to the generated CLAUDE.md.
│   └── rules/
│       ├── architecture-diagrams.md   # Generic (kept from grip-king).
│       └── spec-driven-workflow.md    # Spec-driven process knowledge:
│                                      #   key-docs table, OpenSpec workflow,
│                                      #   safety rules. Always loaded into context.
└── .github/
    └── workflows/
        └── adr-proposed-check.yml      # Genericized: {{PROJECT_NAME}}, email via secret.
```

## 4. Placeholder Tokens

Substituted by `scaffold-init.sh` in a single pass across all files:

| Token | Meaning | Example |
| --- | --- | --- |
| `{{PROJECT_NAME}}` | Human-readable name | `Acme Widgets` |
| `{{PROJECT_SLUG}}` | kebab-case repo slug | `acme-widgets` |
| `{{PROJECT_DESCRIPTION}}` | One-line description | `Widget inventory tracker` |
| `{{AUTHOR_EMAIL}}` | Notification/contact email | `dev@example.com` |
| `{{STACK}}` | Free-text tech-stack summary | `Python + FastAPI + Postgres` |

## 5. Dropped From grip-king (stack/domain-specific)

`apps/`, `prisma/`, `docker-compose*.yml`, `Caddyfile`, `eslint*`, `.prettierrc`,
`tsconfig.json`, `.husky/`, `package.json`, `pnpm-*`, the build/deploy CI
(`ci.yml`, `cd.yml`, `security-scan.yml`), `.claude/settings.json` hooks, the
`gk/test` command, `.claude/rules/billbee-integration.md`, and all tire / Billbee /
tax / design-reference docs. The OpenSpec `opsx` commands and `openspec-*` skills
are **not** copied — `openspec init` regenerates them.

## 6. Genericization Notes per Doc

- **`.claude/rules/spec-driven-workflow.md`** — NEW file. Carries project-level
  process knowledge that must always be in context:
  - A **Key Documents table** pointing at `TASKS.md`, `ARCHITECTURE.md`,
    `TESTING.md`, `AGENTS.md`, `docs/adrs/`, `openspec/`, `docs/domain-knowledge.md`.
  - A **Development Workflow** section that **references the official OpenSpec
    documentation** (e.g. `openspec/` directory and whatever `openspec init`
    generates) rather than manually documenting the workflow steps. This keeps
    the scaffold aligned with upstream OpenSpec changes — same principle as using
    the real `/init` instead of reimplementing it.
  - **Safety Rules** (no secrets committed, no force-push to main, tests before
    "done", ADR-worthy decisions get an ADR).
  This file is **always loaded into context** by Claude Code (`.claude/rules/`
  files load automatically), so it does not depend on `CLAUDE.md` existing or
  containing any specific content. It is permanent — not deleted during init.
- **AGENTS.md** — retain the universal sections only: Error Handling (standard
  envelope concept), Environment & Configuration, Naming Conventions, Import
  Conventions, Testing (test-first, coverage), Logging, ADR practice, Git
  Conventions, Code Style. Drop NestJS/Prisma/SvelteKit/SEO/a11y sections; replace
  with a short "Stack-specific conventions — fill in per project" placeholder
  heading.
- **ARCHITECTURE.md** — keep section headers (Systems Overview, Build vs Buy,
  Data Model with Design Principles, Tech Stack, Resolved Architecture Decisions)
  as empty/templated skeleton.
- **TESTING.md** — keep the stack-agnostic spine: Test Pyramid (unit/integration/
  e2e), Mocking Strategy (mock external APIs, don't hit real services), Test Data
  (factories/fixtures), Coverage thresholds, Test-First Workflow. Drop Vitest/
  Playwright/MSW config blocks; reference them as "choose per stack."
- **openspec/config.yaml** — templated `context` block referencing
  `{{PROJECT_NAME}}`, `{{STACK}}`, and the doc map.
- **adr-proposed-check.yml** — same scan logic; replace `Grip King` →
  `{{PROJECT_NAME}}`, `development@khal.it` → `{{AUTHOR_EMAIL}}` (or a repo secret).

## 7. Init Flow

### 7.1 Steps

1. GitHub → **Use this template** → fresh repo, clean history.
2. Open in Claude Code, run `/init-project`. The command orchestrates:
   1. Runs `scaffold-init.sh`: prompts for the five token values, substitutes
      `{{TOKENS}}` across all tracked files, renames `README.tpl.md` → `README.md`,
      deletes `SCAFFOLD.md`, `README.tpl.md`, and `scaffold-init.sh`.
   2. Runs `openspec init` to generate the `.claude` OpenSpec commands/skills.
   3. Tells the user to run the built-in `/init` to generate `CLAUDE.md`.
   4. After `/init` completes, appends `@ARCHITECTURE.md`, `@AGENTS.md`,
      `@TESTING.md` import lines to the generated `CLAUDE.md`.
3. Begin: `/superpowers:brainstorming` or `/opsx:propose`.

### 7.2 Why this stays upstream-proof

Earlier designs reimplemented `/init`'s `CLAUDE.md` generation inside
`/init-project` — which would drift from Anthropic's upstream as Claude Code
evolves. The current design avoids this by **never reimplementing `/init`**:

- **Spec-driven process knowledge** (key-docs table, OpenSpec workflow, safety
  rules) lives in `.claude/rules/spec-driven-workflow.md`, which is always loaded
  into context by Claude Code's rules mechanism — no dependency on `CLAUDE.md`
  containing it.
- **`CLAUDE.md` is generated by the real `/init`** — always up to date with
  the latest Claude Code version.
- **`/init-project`'s only post-`/init` action** is appending three `@`-import
  lines to `CLAUDE.md` — a trivial, mechanical step that won't drift.

The `@`-imports are the one piece that MUST live in `CLAUDE.md` (it's the only
file whose `@`-imports auto-load other docs into context). Everything else is
in the rules file.

## 8. Out of Scope (YAGNI)

- No language runtime, package manager, or build tooling.
- No CI beyond the ADR-proposed process check.
- No vendored OpenSpec glue.
- No worked-example ADRs beyond `ADR-000-template.md`.

## 9. Open Risks

- `scaffold-init.sh` must work in a POSIX shell on macOS (BSD `sed`) and Linux.
  Use a portable substitution approach (e.g. `perl -pi` or `sed` with explicit
  in-place handling) and test on macOS.
- `openspec init` behavior/version may evolve; SCAFFOLD.md should pin the command,
  not the output.
- `/init-project` tells the user to run `/init` as a separate step (slash commands
  can't invoke other slash commands). The UX is two commands, not one, but both are
  explicit and documented in the command's output.
