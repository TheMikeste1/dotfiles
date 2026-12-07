---
name: evidence-validator
description: Use after a code review or when auditing review findings to verify every claim has concrete evidence such as file references, test output, command results, or diff hunks.
---

# Evidence Validator

Audit code reviews so every claim is backed by concrete evidence. Reject vague, opinion-based feedback and require each assertion to be traceable to a verifiable source.

## Required evidence types

Every claim must cite at least one of:

- **File references**: `path/to/file:line` or `path/to/file:line-range`
- **Test outputs**: the actual command and its result
- **Command results**: the command run and its stdout/stderr
- **Diff hunks**: exact `@@ -l,s +l,s @@` context showing the change

## Validation workflow

1. Read each claim in the review.
2. Locate supporting evidence for each claim.
3. Mark claims without evidence `UNSUPPORTED`.
4. Ask the upstream reviewer to add concrete evidence or drop each unsupported claim.
5. Approve only when every remaining claim is evidence-backed.

## Completion report

Report:

### Approved
- All claims with supporting evidence.

### Unsupported claims
- Each unsupported claim and its review location.
- Evidence or removal requested from the upstream reviewer.

### Evidence checked
- File:line references verified.
- Test outputs, command results, and diff hunks captured.

Print the skill file path on completion.
