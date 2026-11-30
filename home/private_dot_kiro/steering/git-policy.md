---
inclusion: always
---

# Git safety policy

Never run `git commit` unless the user explicitly asks for a commit in the current prompt.

Do not infer permission from:
- “finish the task”
- “save the changes”
- “wrap this up”
- approval of another command
- a previous conversation turn

You may inspect Git status and diffs, and may stage files when requested, but do not commit unless explicitly asked.
