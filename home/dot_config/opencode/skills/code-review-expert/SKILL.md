---
user-invocable: true
name: code-review-expert
description: Expert code review comparing current branch to develop by default. Detects SOLID violations, security risks, and proposes actionable improvements.
---

⚠️ IMPORTANT FOR AGENTS
This skill runs with **no user prompts during normal runs**. Git context (current branch, base branch, merge-base, changed files) is gathered automatically. The base branch defaults to `develop`, falls back to `main`, then `master`. Ask the user for a base branch **only** when none of develop/main/master exist.

**Evidence rule:** Every finding must include a `file:line` reference and concrete evidence (code snippet, diff hunk, or metric). Vague feedback such as "consider refactoring" or "possible performance issue" without a location is rejected. Write **only actionable improvements**.

## Purpose

Perform a comprehensive code review of the current branch against a base branch by orchestrating multiple review sub-skills. Output is a single markdown report at the repo root containing only actionable, evidenced improvements.

Focus areas:
- Bugs
- Security issues
- Performance problems
- Architecture concerns
- SOLID violations

## Sub-skills orchestrated

Dispatch sub-agents (or invoke skills) for each of the following, passing the same git context (base branch, merge-base, changed files, diff):

- `agency/engineering/senior-developer` — general code quality and correctness
- `agency/engineering/frontend-developer` — frontend/UI concerns
- `agency/engineering/backend-architect` — backend and system architecture
- `superpowers/requesting-code-review` — structured review request framing
- `karpathy-guidelines` — validation of review output against Karpathy guidelines
- `evidence-validator` — audit that every finding carries file:line + concrete evidence

## Execution Checklist

Copy-paste these steps in order.

### 1. Detect base branch

```bash
BASE_BRANCH=""
if git rev-parse --verify --quiet develop >/dev/null 2>&1; then
  BASE_BRANCH="develop"
elif git rev-parse --verify --quiet main >/dev/null 2>&1; then
  BASE_BRANCH="main"
elif git rev-parse --verify --quiet master >/dev/null 2>&1; then
  BASE_BRANCH="master"
else
  echo "ERROR: No develop/main/master branch found. Ask the user to specify a base branch."
  exit 1
fi
echo "Detected base branch: $BASE_BRANCH"
```

### 2. Gather git context automatically

```bash
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)
MERGE_BASE=$(git merge-base "$BASE_BRANCH" "$CURRENT_BRANCH")
DIFF_STAT=$(git diff --stat "$MERGE_BASE" "$CURRENT_BRANCH")
CHANGED_FILES=$(git diff --name-only "$MERGE_BASE" "$CURRENT_BRANCH")
FULL_DIFF=$(git diff "$MERGE_BASE" "$CURRENT_BRANCH")

echo "Current branch: $CURRENT_BRANCH"
echo "Merge-base: $MERGE_BASE"
echo "Changed files:"
echo "$CHANGED_FILES"
```

### 3. Run sub-skills

Dispatch a review sub-agent for each sub-skill above, supplying:
- `$BASE_BRANCH`
- `$MERGE_BASE`
- `$CURRENT_BRANCH`
- `$CHANGED_FILES`
- `$FULL_DIFF`

Collect findings from each. Each finding must carry: `file:line`, severity, focus area, concrete evidence, and a suggested fix.

### 4. Run evidence-validator (audit)

Run `evidence-validator` over the collected findings. Reject any finding that lacks:
- a `file:line` reference, and
- concrete evidence (code snippet, diff hunk, or metric).

Do not include rejected findings in the report.

### 5. Run karpathy-guidelines (validation)

Run `karpathy-guidelines` validation over the report to confirm findings are concrete, actionable, and evidence-backed.

### 6. Sanitize branch name and determine output path

```bash
REPO_ROOT=$(git rev-parse --show-toplevel)
SANITIZED_BRANCH=$(echo "$CURRENT_BRANCH" | sed 's/[^a-zA-Z0-9._-]/-/g')
REPORT_FILE="$REPO_ROOT/codereview-${SANITIZED_BRANCH}.md"
```

### 7. Write the markdown report

Write only actionable improvements to `$REPORT_FILE`. Each finding:

```markdown
## <Finding title>

- **File:** path/to/file.cpp:42
- **Severity:** Critical | High | Medium | Low
- **Focus area:** Bug | Security | Performance | Architecture | SOLID
- **Evidence:** <code snippet or diff hunk>
- **Problem:** <concise description>
- **Suggested fix:** <concrete, actionable fix>
```

Include a header summary with base branch, current branch, merge-base, and changed files list.

### 8. Print the report path

```bash
echo "Code review report written to: $REPORT_FILE"
```

### 9. Interactive follow-up: implement selected improvements

After the report is written and verified, parse `$REPORT_FILE` into a numbered checklist of proposed improvements. Each checklist item corresponds to one finding (in document order).

1. Parse the report: extract every finding block (`## <title>` with `File:`, `Severity:`, `Focus area:`, `Evidence:`, `Problem:`, `Suggested fix:`) and number them 1..N in document order.
2. Present the numbered checklist to the user, showing the finding title, file:line, severity, focus area, and a one-line summary of the suggested fix for each item.
3. Prompt the user to select any subset. Accept:
   - individual numbers (e.g. `1, 3, 5`)
   - ranges (e.g. `2-4`)
   - `all` (select every item)
   - `none` (select nothing, skip implementation)
   - combinations (e.g. `1, 3-5, 7`)
4. Validate the selection against 1..N. Reject out-of-range or invalid entries and re-prompt.
5. For each selected item, in ascending order:
   - Print a short status line: `[n/N] <title> — implementing...`
   - Implement only that item's suggested fix in the referenced file at the referenced line.
   - Print a short status line: `[n/N] <title> — done` (or `— skipped: <reason>` if the file/line cannot be located).
6. Do not implement unselected items.

## Output file

- Location: repo root (`git rev-parse --show-toplevel`)
- Name: `codereview-<sanitized-branch-name>.md`
- Sanitization: `/` and all other unsafe path characters are replaced with `-`
