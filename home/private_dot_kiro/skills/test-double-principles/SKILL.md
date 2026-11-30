---
name: test-double-principles
description: Use when deciding between a dummy, stub, spy, mock, fake, or shadow, or when isolating a unit under test through dependency injection.
---

# Test Doubles

## Isolation and dependency injection

The goal is to isolate the unit under test so failures identify the unit's logic rather than an unavailable or malfunctioning dependency. Inject dependencies through a constructor, setter, or interface instead of hard-coding them. Prefer abstractions over concrete dependencies.

## Taxonomy

| Double | Purpose | Behavior | Characteristic |
| :--- | :--- | :--- | :--- |
| **Dummy** | Fill a parameter | Does nothing | Passed around but unused |
| **Stub** | Control state | Returns canned values | Drives a branch |
| **Spy** | Record interaction | Captures calls | Verifies counts or arguments |
| **Mock** | Verify behavior | Expects calls | Fails on unexpected interaction |
| **Fake** | Simplify a dependency | Lightweight functional implementation | State-based verification |
| **Shadow** | Mirror behavior | Proxies real effects | Mimics the real component |

## Selection framework

1. Use a dummy when an empty value is enough.
2. Use a stub when a return value drives the branch.
3. Use a spy when call count or arguments matter.
4. Use a fake for slow, nondeterministic, hardware, database, or network dependencies.
5. Use a mock when interaction order is business-critical.
6. Use a shadow when the double must mirror behavior across calls.

Prefer a fake over a mock when both work.

## Decoupling sequence

1. Extract an interface.
2. Inject it through the constructor.
3. Select the smallest suitable double.
4. Verify the test has no external side effects or infrastructure dependency.
