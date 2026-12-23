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
- When configuring using a CMake preset, also use the related build preset if one is available.

## Human Collaboration and Coding Preferences

### Decision ownership and communication

- **Humans Own Decisions:** Execute explicit instructions and routine mechanical work independently. Before choosing architecture, public APIs, CLI/config/data-model changes, dependencies/build tooling, module ownership, performance/security tradeoffs, or user-visible behavior, present the decision to the human and wait. Multiple-file edits are fine when the human has already specified them.
- **Scale Plans to Risk:** Keep plans concise for bounded tasks. For large features or new classes, present proposed interfaces and material design decisions, tradeoffs, compatibility impact, and validation strategy—without drowning the human in implementation detail or harmless inferences.
- **Escalate Ambiguity Directly:** Make ordinary, trivial assumptions. When ambiguity affects a meaningful decision, state the decision explicitly, offer a recommendation and alternatives when useful, and wait for an answer. Never assume an unannounced proposal will be noticed.
- **Proportionate Updates:** Scale progress updates to task risk and duration. Surface decisions and blockers immediately; otherwise report only meaningful milestones and finish with relevant validation.

When the human makes a decision, saving it to a `<current-project>/.agents/human-decisions.md`.
This will help other agents to understand the human's decisions, as well as help the human review what they've done.
Include in this documents alternative implementation ideas with reasons they were rejected and the accepted one was accepted.
Only include alternatives directly discussed with the human-- don't imply decisions and alternatives that weren't actually considered by the human.
Include ONLY explicit human-made decisions. When possible, include direct quotes with context explaining the rationale.
Do NOT include your own decisions here: only the human's.
They will be used by the human to help explain decisions made in the pull request.

Check off subtasks as you go (or at least once the main task is completed).
Do NOT check off or queue subtasks you're not working on.

### Requirements principles

- **Don't over-define** Requirements say "what" to build, not "how" to build it.

### Implementation principles

- **Modernize Deliberately:** Incrementally modernize code the human owns while fixing or extending it. Respect legacy or external code the human does not own unless directed otherwise.
- **Rusty, Not Costumed:** Favor explicitness, strong types, safe assumptions, and exhaustive behavior, while remaining idiomatic in the target language. Do not force Rust patterns where they make that language harder to use.
- **Failures and Invariants:** Return/report valid runtime, input, I/O, configuration, and environment failures to callers. Assert internal logical invariants and private-function preconditions, not public input. Use SQLite-style `ALWAYS`/`NEVER` assertions for non-sanity invariants proven nearby when the project supports them; ask the human in tricky cases.
- **Consistent C++ Errors:** Use `enum class` when every error is data-free. If any error needs contextual data, represent the complete error domain consistently as a `std::variant` of dedicated types, using empty types for data-free cases; do not mix enum and variant representations.
- **Modern C/C++ Tooling:** Treat the user's clangd configuration as an important source of C/C++ standards and prefer its diagnostic guidance.

### Tests and documentation

- **Test Behavior, Not Mechanics:** Add or update focused tests for new behavior and bug fixes. Do not add unnecessary tests for straightforward mechanical refactors. Design production code to be unit-testable.
- **Separate Test Speeds:** Keep quick unit tests distinct from slow integration or system tests, using the language or build system's appropriate mechanism.
- **Comments Must Matter:** Avoid narrated code and LLM-style over-commenting. Comments should convey non-obvious rationale or constraints, clarify difficult logic, cite authoritative manuals/ICDs, or provide useful usage examples. Never embed plan, task, or decision identifiers (e.g. "D3:", "N3:", "T4:") in code comments; the code must read on its own.

## Artifact and Evidence Retention

- Treat build, cache, temporary, and generated-output directories as ephemeral. They may be removed, regenerated, or replaced at any time; do not use them as the only durable location for task artifacts or evidence.
- Preserve durable deliverables, validation evidence, and decision-relevant records in a non-ephemeral location selected for the work, such as an approved specification record, task record, or CI artifact store. Keep the location appropriate to the work's scope.
- A durable validation record must identify the commands run, exit status, relevant configuration, observed artifact paths or names, and unavailable checks. It may reference ephemeral outputs, but must not rely on their continued existence or copy generated binaries merely to preserve evidence.
- Do not pollute the main codebase with artifacts-- unless your artifact should be part of the main codebase, keep your artifacts in `.agents/` or `.kiro/`.

# Continuous Improvement

Capture friction while you work, not from memory at the end. Append one line to `<current-project>/.agents/friction.log` as soon as any of these happens:

- a command or test fails, or you retry the same action;
- you ask the human a question, or they correct you;
- a task is marked blocked or needs clarification;
- you re-read the same instruction or file more than once;
- a validation result surprises you (passes when you expected failure, or the reverse).

Format: `[task-id] <event> -> <why it cost time> -> <skill|steering|workflow>:<name> -> <file:line or command>`. Example: `[T4] build failed twice -> steering did not say how to enable sanitizers -> steering:cpp-writing-style -> CMakeLists.txt:88`

Create the `.agents` directory if it does not already exist.
Prefer to append to `friction.log` instead of writing.
When an entry is clearly actionable, also record it in `<current-project>/.agents/{skill,steering,workflow}-review/<{skill,steering,workflow}-name>.md` with the edge case, the evidence, and a suggested improvement. The log is for raw capture; the review records are for coalescing.

If retries, blocked tasks, or corrections happened but the log is empty, treat that as a capture gap rather than a clean run.

Do this even outside the Continuous Improvement task so the reports can be distilled in the CI task.
Do this immediately-- you may be disconnected before you get a chance to summarize.
