---
name: test-implementation
description: Use when adding, updating, reviewing, or validating unit, integration, system, or regression tests for requirements, behavior, edge cases, or security without modifying production code.
---

# Test Implementation

Implement the smallest test scope that gives confidence in the requested behavior, following the repository's framework and conventions.

## Test design

- Test one behavior or requirement per test where practical.
- Cover explicit requirements, observable behavior, edge cases, boundaries, and failure paths.
- Prefer fast unit tests when they adequately verify behavior.
- Add regression tests for identified bugs.
- Treat security requirements as first-class test requirements.
- Use framework idioms, fixtures, parameterization, and reusable test doubles where appropriate.

## External interfaces

Test hardware, syscalls, operating-system behavior, and network interfaces when practical without fragile hacks. If an interface cannot be fully tested, test the available behavior, document the limitation, and use an explanatory skipped or conditional test when the framework supports it.

## Execution

Run the smallest relevant set of tests: new or modified tests first, then directly related tests, then broader tests when the change warrants it. Do not alter a test merely to accommodate a failing implementation.

## Non-test code

Do not modify production code or other non-test files. If non-test code prevents the intended test, find another test route and report the implementation problem.

## Completion report

Include:

### Implemented
- Tests added or modified.
- Behaviors and requirements covered.
- Significant edge cases covered.

### Executed
- Commands run and results.
- Warnings or failures.

### Gaps
- Important untested cases and environmental limitations.

### Problems and uncertainty
- Suspected bugs, unmet requirements, and assumptions.
