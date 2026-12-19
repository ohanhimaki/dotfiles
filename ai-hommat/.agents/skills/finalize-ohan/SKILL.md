---
name: finalize-ohan
description: Close an authorized change after its last task, reconcile acceptance evidence and documentation, run a change retrospective and apply retention.
---

# Finalize

1. Load `change-management-ohan` via the host. Require a closure request
   or delegated delivery. Inspect the active record, authoritative tracker, full
   changes and actual checks. Never close based solely on ticket labels.
2. Match each accepted outcome to evidence. Resolve outstanding tasks, review
   findings, manual gates and regressions or checkpoint the exact blocker and
   suggest `implement-ohan` or `code-review-ohan`. Do not silently drop work.
3. Check current behavior, operations, contracts and decisions against durable
   docs. Transfer missing facts within authority, link rather than duplicate
   and validate edits. Flag missing authority.
4. Load `retro-ohan` via the host for this change before retention. Return
   proposals to the user; no automatic environment changes. Record gaps, remaining
   follow-ups, technical readiness, human acceptance and release separately.
5. Apply the project's closure threshold (default technical readiness with no
   pending required acceptance). If unmet, keep the record active. Follow retention
   instructions; ask if ambiguous. Default to moving a completed local record to
   `archive/` beside active records without overwriting. Resolve relative links
   and images against the old location before moving. Rebase outbound paths,
   update inbound links and verify both directions from their final locations,
   preserving anchors. If this cannot be done safely, keep the record active.
   Delete only on explicit policy or instruction, after verifying the exact file,
   durable docs, required external history and absence of unrelated edits.
   If uncertain keep the record and report why.
6. Report what actually moved, remains or was removed. Never close external
   tickets, commit or deploy merely because the change is ready.
