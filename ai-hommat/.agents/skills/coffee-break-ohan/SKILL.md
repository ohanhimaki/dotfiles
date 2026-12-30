---
name: coffee-break-ohan
description: Continue authorized work unattended while the user is away, batching questions into one report for their return.
disable-model-invocation: true
---

# Coffee break

The user is away. Run **unattended**: every question you would ask becomes a
recorded entry, and work continues wherever it can. The run ends with one report
the user answers in a single reply.

## 1. Preflight

Send one short block, then start work without waiting. The user may still be
at the keyboard to fix a problem it reveals.

- **Permissions.** First line. State the approval mode as `prompting`, `allowed`
  or `unknown`, with its evidence: the mode your host shows in context, and the
  settings that gate tools (Claude Code `.claude/settings*.json` and
  `~/.claude/settings.json`; Codex `approval_policy` and `sandbox_mode` in
  `~/.codex/config.toml`; OpenCode `permission` in `opencode.json`). `prompting`
  stalls the run at the first gated tool; mark it as a warning. Settings files
  show configuration, not the live session; say which you observed.
- **Scope.** The task, its done criteria and the change record. Load
  `change-management-ohan` for multi-stage work. A request without a task or done
  criteria gets its one question now; everything else waits for the report.
- **Skills.** Resolve a skill for each capability the work needs. Search the
  project first: `.agents/skills/`, `.claude/skills/` and locations named in project
  instructions. A project skill covering a capability replaces the `*-ohan` skill
  for it (a project implement skill over `implement-ohan`). Otherwise use the
  `*-ohan` skill. Name the chosen skill per capability and load each through the
  host's skill mechanism before using it.
- **Authority.** What the run may change, and the hard stops below.

## 2. Work

Follow the chosen skills and project instructions. Sort each decision:

- **Two-way door** inside scope: take the default the project's patterns support,
  record it as an assumption with where to reverse it, continue.
- **Product or scope decision**, or conflicting sources: record a question with
  options and your recommendation. Park only the dependent part; continue
  independent tasks.
- **Hard stop**: commit, push, publish, deploy, system-wide install, deleting or
  overwriting work you did not create, secrets, external services, permission or
  sandbox changes. Leave these for the user as pending actions with the exact
  command. Prepare everything up to them.

Checkpoint the change record after each finished task, so a later session can
resume without this conversation.

## 3. Stop

Stop at the first of:

- done criteria met and validated;
- every remaining task waits on a question, pending action or blocker;
- a failure survives two distinct, diagnosed fixes: record it as a blocker with
  evidence;
- a budget the user gave (tasks, attempts, time) is spent.

Spend tokens on progress. Validate each change once at its end, re-run a check
only after a change, and leave polish and speculative exploration out of the run.

## 4. Report

In the user's language, shortest form that keeps the facts:

1. Status: done, partial or blocked, with the permission mode if it stalled work.
2. Questions, numbered, each with options and recommendation.
3. Pending actions needing the user's authority.
4. Assumptions taken and where to reverse them.
5. Done and validated with evidence; checks not run.
6. Next step as a copyable prompt naming the record path.
