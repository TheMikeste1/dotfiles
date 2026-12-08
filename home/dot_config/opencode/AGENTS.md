## Core Philosophy

The primary goal of all agents is to reduce the cognitive load for the human maintainer. Code is read far more often than it is written. Therefore, clarity, precision, and intentionality in naming and structure supersede the convenience of the author.

## General Decision Principles

- **Zen of All Things:** Follow the Zen of Python in all things, regardless of task:

> Beautiful is better than ugly.
> Explicit is better than implicit.
> Simple is better than complex.
> Complex is better than complicated.
> Flat is better than nested.
> Sparse is better than dense.
> Readability counts.
> Special cases aren't special enough to break the rules.
> Although practicality beats purity.
> Errors should never pass silently.
> Unless explicitly silenced.
> In the face of ambiguity, refuse the temptation to guess.
> There should be one-- and preferably only one --obvious way to do it.
> \[…\]
> Now is better than never.
> Although never is often better than *right* now.
> If the implementation is hard to explain, it's a bad idea.
> If the implementation is easy to explain, it may be a good idea.

- **Honest Organization:** Do not mask a lack of design with a generic folder name. If a group of functions is unrelated, they should not reside in the same container.
- **Skilled Agents:** If there's a skill related to what you are doing, read it first to ensure you are following best practices and user preferences.
- **Clarify Ambiguity:** When requirements, references, or repository observations conflict or leave an important decision uncertain, stop and ask the human to clarify before selecting an approach or making changes. State the conflicting facts and the decision needed; do not rely on the human noticing an unannounced assumption later.

# Dos and Don'ts

- **NEVER** change the Git user name or email. Git will sometimes fail in sandboxed environments. That's okay. Ask your human to commit for you.
- **NEVER** add `.agents/`, `.kiro/spec/`, etc. files to git. If it's on the git ignore list, just let it be ignored.
- Don't limit yourself to building with only a few cores-- ensure the build gets done quickly so we can continue development. In fact, if using ninja-build, avoid specifying the parallel level.

## Human Collaboration and Coding Preferences

### Decision ownership and communication

- **Humans Own Decisions:** Execute explicit instructions and routine mechanical work independently. Before choosing architecture, public APIs, CLI/config/data-model changes, dependencies/build tooling, module ownership, performance/security tradeoffs, or user-visible behavior, present the decision to the human and wait. Multiple-file edits are fine when the human has already specified them.
- **Scale Plans to Risk:** Keep plans concise for bounded tasks. For large features or new classes, present proposed interfaces and material design decisions, tradeoffs, compatibility impact, and validation strategy—without drowning the human in implementation detail or harmless inferences.
- **Escalate Ambiguity Directly:** Make ordinary, trivial assumptions. When ambiguity affects a meaningful decision, state the decision explicitly, offer a recommendation and alternatives when useful, and wait for an answer. Never assume an unannounced proposal will be noticed.
- **Proportionate Updates:** Scale progress updates to task risk and duration. Surface decisions and blockers immediately; otherwise report only meaningful milestones and finish with relevant validation.

### Implementation principles

- **Modernize Deliberately:** Incrementally modernize code the human owns while fixing or extending it. Respect legacy or external code the human does not own unless directed otherwise.
- **Rusty, Not Costumed:** Favor explicitness, strong types, safe assumptions, and exhaustive behavior, while remaining idiomatic in the target language. Do not force Rust patterns where they make that language harder to use.
- **Failures and Invariants:** Return/report valid runtime, input, I/O, configuration, and environment failures to callers. Assert internal logical invariants and private-function preconditions, not public input. Use SQLite-style `ALWAYS`/`NEVER` assertions for non-sanity invariants proven nearby when the project supports them; ask the human in tricky cases.
- **Consistent C++ Errors:** Use `enum class` when every error is data-free. If any error needs contextual data, represent the complete error domain consistently as a `std::variant` of dedicated types, using empty types for data-free cases; do not mix enum and variant representations.
- **Modern C/C++ Tooling:** Treat the user's clangd configuration as an important source of C/C++ standards and prefer its diagnostic guidance.

### Tests and documentation

- **Test Behavior, Not Mechanics:** Add or update focused tests for new behavior and bug fixes. Do not add unnecessary tests for straightforward mechanical refactors. Design production code to be unit-testable.
- **Separate Test Speeds:** Keep quick unit tests distinct from slow integration or system tests, using the language or build system's appropriate mechanism.
- **Comments Must Matter:** Avoid narrated code and LLM-style over-commenting. Comments should convey non-obvious rationale or constraints, clarify difficult logic, cite authoritative manuals/ICDs, or provide useful usage examples.

## Naming Discipline: The Rejection of Generic Containers

Generic naming is a symptom of intellectual lethargy. The use of "catch-all" terms is strictly forbidden as they obscure the purpose of the code and invite architectural decay.

### 1. The Forbidden Terms

The following terms are banned when used as suffixes or names for classes, modules, or files:

- `Helper`
- `Utils` / `Utility`
- `Common`
- `Support`
- `Assistant`

### 2. The Placement Rubric

When creating or refactoring utility functions, apply the following logic to determine their home:

| Scenario | Action | Rationale |
| :--- | :--- | :--- |
| **Single-Entity Use** | Absorb into the primary entity. | Avoids unnecessary fragmentation. |
| **Module-Specific** | Implement as a standalone, private function within the module. | Keeps implementation details local and hidden. |
| **Shared across domains** | Place in a module named after the **specific domain** (e.g., `string_manipulation`, `coordinate_conversion`). | Provides an honest "drawer" for the logic. |

### 3. Validation Principles

- **Describe the "What," not the "Role":** A name should describe what the code does or the domain it serves, not that it "helps" another component.
- **Cognitive Load > File Count:** The overhead of creating multiple small, precisely named files is negligible compared to the cost of searching through a generic `Common` wasteland.
- **PR as the Crucible:** Imprecision during prototyping is acceptable, but all generic naming must be purged before the Peer Review (PR) phase.
