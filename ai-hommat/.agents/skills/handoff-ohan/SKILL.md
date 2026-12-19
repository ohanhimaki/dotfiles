---
name: handoff-ohan
description: Compact the current conversation into a handoff document for another agent to pick up.
argument-hint: "What will the next session be used for?"
disable-model-invocation: true
---

For routine continuation of an active change load `change-management-ohan` via
the host. Return the existing record path and resume prompt, then stop. Do not
create a file in this branch.

## Separate handoff only

For an explicit separate handoff, interruption, different audience or work without
a record, write a focused summary. Link the record and include only extra context.
Save to the temporary directory of the user's OS (`$TMPDIR`, else `/tmp`; `%TEMP%` on Windows) - not the current workspace.

If the user explicitly asks to save in the workdir, create the document under a `handoff/` directory in the current working directory instead. Create the directory when needed. Do not infer this destination from the next session's goal.

Always create a new timestamped Markdown file. Do not overwrite or delete an earlier handoff document.

Start the document with the date and time you wrote it, and tell the next agent that every claim was true then but may have moved on: check any state (branches, PRs, issues) before acting on it.

Include a "suggested skills" section in the document, naming which skills the next agent should use.

Do not duplicate content already captured in other artifacts (specs, plans, ADRs, issues, commits, diffs). Reference them by path or URL instead.

Redact any sensitive information, such as API keys, passwords, or personally identifiable information.

If the user passed arguments, treat them as a description of what the next session will focus on and tailor the doc accordingly. Treat an explicit destination instruction separately from that focus.

Return the exact path of the created document to the user.
