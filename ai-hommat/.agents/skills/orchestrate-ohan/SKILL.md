---
name: orchestrate-ohan
description: Delegate delivery from a confirmed outcome or approved tasks through planning, implementation, review and closure.
disable-model-invocation: true
---

# Orchestrate

Require explicit delegation. Load each capability by its installed project ID
using the host's mechanism: Skill tool in OpenCode or Claude Code; in Codex CLI
read the full SKILL.md resolved from its skill catalog. Apply the loaded instructions.
A name, listing or incomplete read is not evidence of use. If unavailable, report
the gap; apply a permitted documented equivalent only when authorized.

1. **Establish authority.** Call `change-management-ohan`. Read project instructions, accepted scope, task dependencies
   and working-tree status. Identify pre-existing edits. Start only authorized work.
   Use subagents when requested and permitted; otherwise run steps serially and
   label self-review. Keep publication, deployment and user acceptance separate.
2. **Plan and deliver.** Resume the first unmet phase. Derive a missing spec with
   `to-spec-ohan` and a missing plan with `to-tickets-ohan` as needed. Check both
   against the confirmed outcome and exclusions. Record delegated authority,
   not human sign-off. Respect narrower mandates. Call `implement-ohan` per slice.
   Default to serial work. Parallelize only by opt-in with independent inputs.
   Send scope, acceptance criteria,
   writable paths, shared contracts and required evidence. Reserve shared files
   and integration checks for the coordinator. Serialize overlapping writes.
   Isolate build outputs, databases and ports using the project's check runner.
   Start dependent work only after its prerequisites pass.
3. **Integrate.** Account for each worker's changes, including untracked files.
   Check the combined behavior against the specification, including workflows that
   cross task boundaries. For shared persisted state, exercise stale readers and
   subsequent writes from a second client. Record failures and gaps.
4. **Review and repair.** Use a fresh reviewer when permitted. Supply the baseline,
   accepted requirements, complete change set and evidence to
   `code-review-ohan` at risk boundaries and for the integrated change. Record
   findings as coordinator; keep the reviewer read-only.
   For each defect use one stable ID and one worker at a time. Before every
   repair (including your own), reread its durable ledger. An `in-progress`
   entry blocks all new attempts. Reconcile it from worker and check evidence:
   record success, failure, or proven non-execution. If uncertain, pause.
   With fewer than three failures, persist and verify an `in-progress` reservation
   with defect ID, unique attempt ID and remaining budget before dispatch.
   If persistence fails, stop. Pass both IDs, reproduction steps and remaining
   attempts (three minus recorded failures across sessions, including the
   reserved attempt in the allowance). Authorize only that single attempt.
   Save the outcome, evidence and updated budget against the same reservation.
   Require regression evidence where practical. Review the fix and its side effects;
   repeat affected checks on the combined tree. Stop affected work for new
   decisions, insufficient authority, blocked mandatory checks or three failed
   attempts at the same defect. Track attempts across sessions. Finish only
   independent safe work and return a precise unblock request and resume prompt.
5. **Close the loop.** When ready call `finalize-ohan` once, including retro.
   Report results by task, remaining risks and actual acceptance and deployment
   state. Implement environment proposals only under separate authorization.
