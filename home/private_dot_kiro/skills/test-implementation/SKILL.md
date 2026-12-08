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

## Test boundaries

- Classify a test by the external boundary it exercises, not by its framework, build flag, test helper, or executable name.
- Unit tests keep external interfaces outside the exercised behavior under test; integration tests retain one or more real transport, process, device, network, persistence, or service boundaries.
- Keep real boundaries only when their behavior is the acceptance target. Otherwise, replace the immediate external dependency with an appropriate test double and retain the real production behavior being verified.

## Asynchronous behavior

- Define the observable event or terminal state that proves asynchronous work occurred before beginning the test.
- Protect producer and observer state with one consistent synchronization protocol, such as a mutex with a condition variable or documented atomic operations.
- Wait for the observed event with a bounded, event-driven timeout. Do not use arbitrary sleeps as proof that background work completed.
- Do not tear down a fixture, shared resource, or collaborator until the test has observed the result or cleanly stopped the asynchronous work.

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
