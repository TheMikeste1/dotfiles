---
inclusion: auto
name: hidden-artifact-discovery
description: Apply when locating known Kiro specification, agent-review, or configuration artifacts under hidden workspace directories.
---

# Locate Known Hidden Artifacts Directly

Some generic repository content-search tools exclude hidden directories such as `.kiro/` and `.agents/`. When the task requires an artifact in one of those directories, do not treat an empty generic search result as proof that the artifact is absent.

1. When the expected path or directory is known, use direct directory listing or file reading for that path.
2. When only an artifact category is known, inspect the relevant hidden root directly: `.kiro/` for specifications and workspace configuration, and `.agents/` for task, review, and continuous-improvement records.
3. Use generic content search only after direct inspection establishes the files to search, or when the search tool explicitly includes hidden paths.
4. To verify a known status, checkbox, or exact line in a hidden file, read that file directly. A scoped content search that returns no match may have excluded the hidden path and is not evidence that the status is absent.
5. If the expected hidden artifact is absent after direct inspection, record that absence as an evidence gap or failure; do not repeatedly broaden an excluded generic search.
