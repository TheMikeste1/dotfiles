---
inclusion: auto
name: spec-continuous-improvement
description: Apply when creating or revising a Kiro implementation spec with requirements, design, or tasks, or executing the continuous improvement task.
---

# Continuous Improvement for Implementation Specs

When creating or revising an implementation spec, add a final, dependency-last task named **Continuous improvement review** unless the human explicitly excludes it. Place it after implementation, validation, and any checkpoint/review tasks; it is not a substitute for validating the feature itself.
Name this steering file to ensure the implementers of the task understand their job.

The goal of this task is to improve future work, not to ensure the current task was completed correctly.
We want to extract, improve, and create new
- Steering instructions
- Skills
- Workflows
- User preferences and style

The task must require the executor to:

1. Read the final artifacts, not only the spec: the spec files, `.kiro/task.md` or `tasks.md` status history, `.agents/friction.log`, relevant `.agents/{skill,steering,workflow}-review/` records, and the files, test output, and command results the feature produced.
2. Answer these questions in writing before proposing anything:
   - Where did I have to guess?
   - Which instruction was ambiguous, missing, or wrong?
   - What failed or was retried more than once?
   - What did I re-read or re-derive?
   - Where did validation not actually validate?
3. Propose at most five candidates, ranked by evidence strength.
4. Attach evidence to every candidate: a task-history entry, a review-record line, `file:line`, or command output. A candidate without evidence is dispositioned `rejected: unsupported`, not silently dropped.
5. Classify every candidate as global, framework-specific, repository-specific, or task-specific before proposing a destination.
6. Prefer a small update to an existing artifact over a new skill, steering rule, or workflow. Record deliberate no-change, duplicate, speculative, or deferred candidates.
7. Check recurrence and adoption: search prior `.agents/continuous-improvement/` records for the same lesson and note whether the previous spec's accepted improvements were applied. The same lesson in two or more specs is the signal to promote task-specific -> repository -> global.
8. Keep project conventions in project-scoped guidance. Do not promote a single project's names, paths, services, tools, or architecture into personal/global guidance without representative evidence.
9. Always use `skill::kiro-session-retrospective` for every continuous-improvement review, including when the final artifacts appear complete. The skill must discover available candidate sessions and reconcile them with task history before the human approves one complete session set. Validate retrospective claims against final artifacts before accepting them. If approval is not provided, record the unavailable retrospective and its resulting evidence gap rather than treating the retrospective as completed.
10. Before selecting a candidate's destination, verify that the intended skill, steering, or workflow source is editable. If the target is built in, immutable, or unavailable, record that constraint and propose the narrowest appropriately scoped guidance workaround rather than leaving an actionable improvement indefinitely unimplemented.
11. When final code differs from task or design wording, first trace the relevant API, lifecycle, and cleanup behavior. Record the mismatch, then classify it as either a demonstrated behavior defect or a task/design alignment issue. Do not dismiss an explicit requirement solely because the implementation appears safe; ask the human to decide whether an intentional difference requires documentation alignment.
12. Before marking the CI task complete, implement or defer every accepted candidate, update the outcome record with its final disposition, and validate every modified guidance artifact. Do not mark the task complete while accepted follow-through remains pending.
13. Establish a **retrospective execution boundary** before delegating: the work is evidence and documentation review. Any mutation may update only the durable outcome, decision/friction records, task status, and explicitly accepted guidance. Do not use a coding agent or repeat/fix loop that can modify production source, tests, build files, or configuration.
14. Snapshot and classify the worktree before reviewing it. Identify pre-existing diffs and their owner or status; never attribute one to the retrospective or treat it as a task defect solely because it differs from historical task/design wording. Ask the human to decide whether an intentional final-code difference needs documentation alignment.

Write the outcome to `<current-project>/.agents/continuous-improvement/<spec-name>.md`:

```markdown
# Continuous improvement: <spec>

Reviewed: <paths and evidence read>

## Candidates

| id | observation | evidence | scope | destination | decision | rationale |
| -- | ----------- | -------- | ----- | ----------- | -------- | --------- |

## Rejected / deferred

## Validation gaps
```

If the feature predates `tasks.md` or otherwise has no task file, fall back to the completed spec's `.kiro/task.md` Status/history as the task history and record that fallback; do not treat the absence as a blocker.

The spec task should name the expected review artifacts and state that a no-change outcome is valid. It must not require invented improvements, new tests, or new workflows merely to complete the task.

## Completion criteria

The continuous-improvement task is complete only when every question above has been answered; every candidate has a final, evidence-backed disposition; each accepted candidate has been implemented or explicitly deferred; the outcome record reflects those results; and every changed guidance artifact has been validated. A no-change outcome is valid only after that work. An empty `.agents/friction.log` when the task history shows retries, blocked tasks, or human corrections is a capture gap to record, not a clean run. Any skill, steering, or workflow update must be validated according to its own guidance; otherwise, record the validation gap.
