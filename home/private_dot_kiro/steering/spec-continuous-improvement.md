---
inclusion: auto
name: spec-continuous-improvement
description: Apply when creating or revising a Kiro implementation spec with requirements, design, or tasks.
---

# Continuous Improvement for Implementation Specs

When creating or revising an implementation spec, add a final, dependency-last task named **Continuous improvement review** unless the human explicitly excludes it. Place the task after implementation, validation, and any checkpoint/review tasks; it is not a substitute for validating the feature itself.

The continuous-improvement task must require the executor to:

1. Review the completed spec, its task history, and relevant project `.agents/skill-review`, `.agents/steering-review`, and `.agents/workflow-review` records.
2. Identify only evidence-backed lessons that could improve existing skills, steering, workflows, or future task planning.
3. Classify every candidate as global, framework-specific, repository-specific, or task-specific before proposing a destination.
4. Prefer a small update to an existing artifact over a new skill, steering rule, or workflow. Record deliberate no-change, duplicate, speculative, or deferred candidates.
5. Keep project conventions in project-scoped guidance. Do not promote a single project’s names, paths, services, tools, or architecture into personal/global guidance without representative evidence.
6. If the human approves collection from completed sessions, use `kiro-session-retrospective` and validate retrospective claims against final artifacts before accepting them as lessons. Do not query sessions without approval.

If the feature predates `tasks.md` or otherwise has no task file, fall back to the completed spec's `.kiro/task.md` Status/history as the task history and record that fallback; do not treat the absence as a blocker.

The spec task should name the expected review artifacts and state that a no-change outcome is valid. It must not require invented improvements, new tests, or new workflows merely to complete the task.

## Completion criteria

The continuous-improvement task is complete when the executor has recorded the evidence reviewed, accepted improvements and their destinations, and rejected or deferred candidates with rationale. Any skill, steering, or workflow update must be validated according to its own guidance; otherwise, record the validation gap.
