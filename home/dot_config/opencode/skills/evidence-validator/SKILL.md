---
name: evidence-validator
description: Audits code reviews to eliminate AI slop by verifying every claim has concrete evidence (test outputs, file references, command results) - use after requesting-code-review to enforce fact-based feedback
user-invocable: true
---

# Evidence Validator

Audits code reviews to eliminate AI slop by verifying every claim has concrete evidence (test outputs, file references, command results). Use after `requesting-code-review` to enforce fact-based feedback.

## Purpose

Ensure code reviews contain only claims backed by concrete evidence. Reject vague, opinion-based feedback and require every assertion to be traceable to a verifiable source.

## Rejected (AI slop) feedback

The following claim patterns are unsupported and must be rejected:

- "looks good"
- "should work"
- "probably correct"
- "could be cleaner"
- "seems fine"
- "I think this is right"
- "this is likely fine"

Any claim without a concrete anchor is AI slop.

## Required evidence types

Every claim must cite at least one of:

- **File references**: `path/to/file:line` or `path/to/file:line-range`
- **Test outputs**: the actual command and its result (pass/fail, output text)
- **Command results**: the command run and its stdout/stderr
- **Diff hunks**: the exact `@@ -l,s +l,s @@` context showing the change

## Validation workflow

When auditing a code review:

1. Read each claim in the review.
2. For each claim, locate the supporting evidence (file:line, test output, command result, or diff hunk).
3. If a claim has no supporting evidence, mark it `UNSUPPORTED`.
4. For each `UNSUPPORTED` comment, ask the upstream reviewer to either:
   - add concrete evidence (file:line reference, test output, command result, or diff hunk), or
   - drop the claim.
5. Only approve the review once every remaining claim is evidence-backed.

## Completion report

Report the audit outcome:

### Approved
- All claims have supporting evidence.

### Unsupported claims
- List each `UNSUPPORTED` claim with its location in the review.
- Request evidence or removal from the upstream reviewer.

### Evidence checked
- File:line references verified.
- Test outputs / command results captured.
- Diff hunks reviewed.

Print the skill file path on completion.
