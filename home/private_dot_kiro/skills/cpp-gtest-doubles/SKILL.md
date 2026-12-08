---
name: cpp-gtest-doubles
description: Use when writing or reviewing C++ GoogleTest or GoogleMock tests, selecting fakes versus mocks, injecting dependencies, or naming and placing test doubles.
---

# C++ Test Doubles & GTest Implementation

This skill provides the standard for creating test doubles (Fakes, Mocks, Stubs) within C++. The primary goal is to maintain test maintainability and reduce fragility.
Refer to the `test-double-principles` skill for guidance on which doubles to use when.

## Technical Constraints

### 1. Double Selection Strategy

- **Prefer Fakes over Mocks**: Use handwritten Fake implementations (state-based verification) by default.
- **Use GMock only for Interaction Verification**: Only use `MOCK_METHOD` when you must verify *that* a call occurred, the *order* of calls, or specific *arguments* of a call (behavioral verification).
- **Avoid Over-Mocking**: Do not mock simple data holders or value types.

### 2. Dependency Injection

- **Constructor Injection**: For a unit that owns behavior, pass externally controlled dependencies through its constructor when substituting the dependency isolates the behavior under test.
- **Interface-Based**: Introduce an abstract interface only when a stable substitution boundary is needed by production design or focused tests; do not introduce one solely to test a concrete collaborator.
- **Composition Roots**: Do not retrofit constructor injection or interfaces into `main`/startup composition merely for testability. Extract a narrowly named private assembly function or object, then test project-owned wiring at its immediate external boundary.

### 3. Boundary Selection

- **Double the Immediate External Boundary**: Put a fake, stub, or mock at the closest hardware, operating-system, network, persistence, or remote-service dependency that the test does not intend to verify.
- **Retain Relevant Production Dispatch**: When the behavior under test includes production routing, callback dispatch, validation, or state transitions, exercise that real path instead of directly invoking an internal handler.
- **Do Not Recreate Unrelated Systems**: A focused test double must not emulate discovery, middleware routing, protocol stacks, or other collaborators that are outside the behavior being tested. Move that coverage to an integration test when the real boundary matters.

### 4. Naming Discipline

- **Casing**: All classes (Interfaces, Fakes, Mocks) must use `PascalCase`.
- **Interface Naming**: Prefix with `I` (e.g., `ITelemetryService`).
- **Double Naming**: Explicitly name the double based on its type (e.g., `FakeTelemetryService`, `MockTelemetryService`).
- **Forbidden Terms**: The use of `Common`, `Utils`, `Helper`, or `Support` in test double filenames or class names is strictly prohibited.
- **Header Naming**: Shared fakes must be in headers named exactly after the entity they fake (e.g., `FakeTelemetryService.hpp`).

### 5. Placement & Scope

- **Local Fakes**: If a fake is only used by one test suite, implement it directly within the `.cpp` test file.
- **Shared Fakes**: If a fake is used across multiple test suites, place it in a dedicated header/source pair in the test directory.

## Implementation Pattern

Follow this sequence for implementing a test double and injecting it into the UUT.

### Example Pattern

**1. The Interface (`IEntity.hpp`)**

```cpp
class IEntity {
public:
    virtual ~IEntity() = default;
    virtual bool performAction(int value) = 0;
};
```

**2. The Fake Implementation (`FakeEntity.hpp/cpp`)**

```cpp
class FakeEntity : public IEntity {
public:
    bool performAction(int value) override {
        lastValue = value;
        return mockReturn;
    }
    // State for verification
    int lastValue = 0;
    bool mockReturn = true;
};
```

**3. The Unit Under Test (`UUT.hpp/cpp`)**

```cpp
class UUT {
public:
    explicit UUT(IEntity& entity) : entity_(entity) {}

    bool execute() {
        return entity_.performAction(42);
    }
private:
    IEntity& entity_;
};
```

**4. The GTest (`uut_test.cpp`)**

```cpp
TEST(UutTest, ExecuteCallsEntityWithCorrectValue) {
    FakeEntity fake;
    fake.mockReturn = true;

    UUT uut(fake);

    EXPECT_TRUE(uut.execute());
    EXPECT_EQ(fake.lastValue, 42);
}
```

## Verification Checklist for Reviews

- [ ] Is the dependency injected via the constructor?
- [ ] Does the UUT depend on an interface (`I...`) rather than a concrete class?
- [ ] Is a handwritten Fake used instead of a Mock where interaction verification is unnecessary?
- [ ] Is the test double placed at the immediate external boundary rather than reproducing unrelated infrastructure?
- [ ] Does the test retain the real production dispatch needed to verify the requested behavior?
- [ ] Are there any forbidden terms (`Helper`, `Utils`, etc.) in the names?
- [ ] Are classes named using `PascalCase`?
- [ ] Is the fake placed correctly (local vs. shared)?
