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
