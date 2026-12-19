---
name: change-management-ohan
description: Maintain or resume a multi-stage software change, its decision trail and next-session prompt. Shared protocol for delivery skills, not authority to start work.
---

# Change record

Use this protocol inside the requested phase. Do not start another phase merely
because it is next. Use the project's language and actual skill IDs.

## Locate

1. Read applicable project instructions, linked conventions and explicit destination.
   Identify which system owns scope, ticket status, evidence and retention.
   Respect chat-only, read-only and no-local-record workflows. Link to external
   truth by stable ID; never mirror a competing ticket queue or publish implicitly.
2. Resolve the change by supplied path, ID or unambiguous active work. Check branch,
   diff, untracked work and source artifacts in each affected repo. If candidates
   conflict, ask which to resume. Never infer approval from a stale checkbox.
3. Use the existing record. For multi-stage or orchestrated software work without
   another convention, create one version-controlled `docs/muutokset/YYYY-MM-DD-slug.md`
   from [the template](CHANGE.md) at the first authorized write, in the coordinating
   repository. Check for collisions. Start at the requested phase; link prior decisions.
   A small one-session fix, advice, standalone review or brainstorm needs no record.
   Do not stage, commit, push or edit external systems without applicable authority.

## Checkpoint

At phase completion, interruption or a material decision, reread the current file.
Merge only your section; concurrent workers return evidence for the coordinator
or edit only assigned ticket sections. One coordinator integrates the top summary.
Keep planned work separate from actual evidence. Record decisions and rationale,
not personal details, secrets, transcripts, diffs or raw logs. Preserve other edits.
Link durable docs, external tickets and cross-repo paths by repo name. Keep a short
note of significant process friction for retro. Compress resolved detail.

Refresh the first screen: date, state, progress, blockers, next action, exact inputs
and a self-contained plain-language prompt naming the capability, record path and
task. A new developer should be able to resume without chat history. If a decision
is missing, name it instead of instructing implementation. On completion say done.
For read-only sessions return the checkpoint to the writer; never imply it was saved.

## Return control

At a manual boundary give the result, actual record path if any and one recommended
next step with a reason. Give at most two useful alternatives. Put each actionable
prompt in its own copyable block with the real ID, repo-relative path, task and limits.
For OpenCode V2 use `@skill-id`, Codex CLI `$skill-id`, Claude Code `/skill-id`
when installed. For other clients give the skill picker/name and describe the action;
do not promise that prose triggers loading. No command needed for a human decision.
Use project forks when present. No menus between delegated phases. Stop when done.

## Authority

In guided work ask for spec and plan approval separately. Only an explicit delegation
from confirmed scope can cover deriving and using both without another pause.
Check each against that scope, record the basis as delegated, not human sign-off.
Project gates still apply. New requirements, irreversible choices outside scope,
external publication, release and acceptance require their own decisions.
