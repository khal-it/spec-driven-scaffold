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
