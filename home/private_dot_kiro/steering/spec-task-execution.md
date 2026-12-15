---
inclusion: auto
name: spec-task-execution
description: Apply when writing, executing, retrying, or validating an implementation task from a Kiro specification.
---

# Reliable Specification Task Execution

Apply these rules only while executing, retrying, or validating a task defined by a Kiro implementation specification.

## Discover specification metadata

1. List the specification directory before reading its metadata; do not assume a metadata filename.
2. Prefer `.config.kiro` when it exists.
3. Fall back to `.config` only when `.config.kiro` is absent.
4. If both files exist and their relevant values conflict, stop and ask the human which metadata is authoritative. Record the selected file in the task's durable evidence record.
5. If neither file exists, record the missing metadata as a validation or execution gap; do not infer its values from the task title.

## Resolve task identifiers before dispatch

1. Treat the visible numeric label in `tasks.md` (for example, `3.1`) as a human-facing reference, not necessarily the task executor's accepted identifier.
    - When writing `tasks.md`, prefer keeping waves together under a parent task, e.g. `2.1` should be under task `2`.
2. Read `tasks.md` and obtain the complete matching task entry before dispatching it.
3. Use the executor's documented canonical identifier. When the executor requires the complete task text, pass that complete text rather than retrying a numeric label.
4. If the task entry is absent, ambiguous, or does not match the executor's accepted identifier, stop and report the mismatch instead of guessing or repeating failed dispatches.

## Preserve execution evidence

Record the metadata file selected, the resolved task identifier, dispatched command or operation, result, and any unavailable validation in the work's durable evidence location. Do not rely on build, cache, temporary, or generated-output directories as the only durable record.
