---
name: orchestrate-ohan
description: Coordinate approved implementation tasks through independent review, fixes, integrated verification and a retrospective.
disable-model-invocation: true
---

# Orchestrate

1. **Establish authority.** Read project instructions, accepted scope, task dependencies
   and working-tree status. Identify pre-existing edits. Start only authorized work.
   Use subagents when requested and permitted; otherwise run steps serially and
   label self-review. Keep publication, deployment and user acceptance separate.
2. **Allocate work.** Give each independent task a worker using
   [implement-ohan](../implement-ohan/SKILL.md). Send scope, acceptance criteria,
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
   [code-review-ohan](../code-review-ohan/SKILL.md). Keep review read-only.
   Return confirmed defects to the responsible worker with reproduction steps.
   Require regression evidence where practical. Review the fix and its side effects;
   repeat affected checks on the combined tree. Stop on unresolved scope decisions
   or blocked verification and report exactly what remains.
5. **Close the loop.** Update project records according to local acceptance rules.
   Report results by task, remaining risks and actual deployment state. Use
   [retro-ohan](../retro-ohan/SKILL.md) on this run to propose evidence-based
   improvements. Implement environment changes only under separate authorization.
