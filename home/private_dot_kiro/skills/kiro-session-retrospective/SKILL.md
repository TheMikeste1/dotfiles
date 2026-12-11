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

Before contacting a session, obtain the user’s approval for the session IDs and the retrospective purpose. Identify:

- the completed task, feature, or review being examined;
- the session IDs and the work each session performed;
- the final artifacts and validation results that can verify claims; and
- the intended destinations for accepted lessons, such as a skill review or workflow review record.

Present the session list, purpose, and expected output in one message and ask for a single approval covering all of it, rather than asking per session.

Do not query unrelated sessions, delete sessions, or use a retrospective prompt to resume implementation work.

## Request a no-tools retrospective

List candidate sessions with:

```sh
kiro-cli chat --list-sessions
```

Verify the subcommand against the installed CLI (`kiro-cli chat --help`); record the actual command if it differs.

For each user-approved, available session, submit one concise prompt through `kiro-cli` in non-interactive, no-tools mode. Query sessions sequentially unless the user explicitly accepts concurrent session activity.

```sh
kiro-cli chat --resume-id <session-id> --no-interactive --trust-tools= --output-format text "<contents of references/retrospective-prompt.md>"
```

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
