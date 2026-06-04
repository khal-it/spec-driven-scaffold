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
