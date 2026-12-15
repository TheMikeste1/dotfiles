---
name: kiro-session-retrospective
description: Gather and validate durable lessons from user-approved completed Kiro sessions.
category: global
scope: cross-repository
dependencies: []
---

# Gather Kiro Session Retrospectives

Use this skill after multi-session work when prior session context may identify durable improvements to skills, steering, workflows, or task planning. Treat a retrospective as historical testimony, not as proof of the final repository state.

Use it only to fill gaps that task history, `.agents/friction.log`, review records, and final artifacts cannot explain. If those already identify the friction, record that and stop.

## Establish the collection boundary

Before seeking approval or contacting a session, establish the complete candidate-session set:

1. Verify the session-list command against the installed CLI with `kiro-cli chat --help`, then list saved sessions with `kiro-cli chat --list-sessions`; record the actual command if it differs.
2. Reconcile that session list with task-status history and execution metadata. Include distinct specification, implementation, validation, and review sessions that contributed to the completed work; exclude unrelated sessions.
3. Identify the completed task, feature, or review being examined; the work each candidate session performed; the final artifacts and validation results that can verify claims; and the intended destinations for accepted lessons.

Present the complete session list, purpose, and expected output in one message and ask for a single approval covering every session. Do not query a session that was not part of the approved set.

Do not query unrelated sessions, delete sessions, or use a retrospective prompt to resume implementation work.

## Request a no-tools retrospective

For each user-approved, available session, submit one concise prompt through `kiro-cli` in non-interactive, no-tools mode. Query sessions sequentially unless the user explicitly accepts concurrent session activity.

```sh
kiro-cli chat --resume-id <session-id> --no-interactive --trust-tools= --output-format text "<contents of references/retrospective-prompt.md>"
```

### Interpret session-query output

Ignore CLI banners and informational lines. The usable response is a numbered list of zero to five observations. Each observation must identify **Friction**, **Evidence**, **Candidate improvement**, **Scope**, and **Recurrence**, as requested by `references/retrospective-prompt.md`. A shorter response is valid only when it explicitly reports fewer supported observations or none.

Some `kiro-cli` session queries may print an `INVALID_MODEL_ID` diagnostic before the session's numbered response, even when the command exits successfully. Do not treat that diagnostic as the retrospective itself. When a complete response follows it, retain the response, record the diagnostic as a collection caveat, and validate every observation against final artifacts. Do not retry solely to remove the diagnostic. When no response in the required form follows, record the session as unavailable; do not retry a model, ownership, region, or session-messaging error without a material change.

NOTE: Sometimes if the user has Kiro IDE open, it will prevent `kiro-cli` from opening the session, even if the session is not currently active.
In this case, have the user close Kiro IDE and resume this chat from command line.
Instruct them on the command to do it: `kiro-cli chat --resume` if this is the most recent chat, otherwise `kiro-cli chat --resume-id <id of this chat>`.

Use the canonical prompt in `references/retrospective-prompt.md`. It prohibits tool use and file modifications and asks for no more than five evidence-backed observations covering friction or ambiguity, validation gaps, a candidate improvement, recommended scope, and why the lesson could recur.

Resuming a session appends a prompt to its history and consumes session resources. Do not resume a session held by another client, and do not retry a session-messaging, ownership, model, or region error without a material change. Record unavailable sessions as collection gaps.

## Validate and classify observations

For every response:

1. Separate the stated observation from its suggested improvement.
2. Check claims about final behavior, files, tests, or validation against the final artifacts and command results; quote the claim and the artifact line that verifies or contradicts it.
3. Discard stale findings that were resolved later in the task.
4. Classify supported lessons as global, framework-specific, repository-specific, or task-specific.
5. Check existing skills, steering, and workflow guidance before proposing a new artifact.
6. Apply the smallest justified change; record deliberate no-change decisions and deferred candidates.

Do not generalize a project convention merely because a session called it reusable. A lesson must be supported by final evidence and match the proposed scope.

## Completion record

Write a concise collection record that includes:

- approved and successfully queried session IDs, plus unavailable sessions and their error;
- the final artifacts used to validate retrospective claims;
- accepted improvements with their scope and destination;
- rejected, duplicate, stale, or deferred candidates; and
- any validation not possible in the current environment.

A session retrospective is complete when its accepted lessons are reflected in the relevant guidance or explicitly deferred for more representative evidence.
