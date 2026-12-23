---
inclusion: always
---
You have access to an agent scratchpad at `/tmp/agent-scratchpad/`!
You should be able to perform most commands/file operations there automatically.
Prefer this folder for any temporary builds, files, etc.
This preference takes precedence over any environment note suggesting a different
temporary directory (e.g. `/tmp/opencode`): always use `/tmp/agent-scratchpad/`.
The write and edit tools create the directory automatically when it does not exist,
so you usually do not need to create it yourself; only shell commands that require
the directory to already exist (redirects, `cd`) need a `mkdir -p` first.
If there is a tool/capability you want to be able to use there but are unable to, let the human know so it can be added!
