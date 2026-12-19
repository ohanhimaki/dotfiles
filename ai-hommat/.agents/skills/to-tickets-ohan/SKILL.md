---
name: to-tickets-ohan
description: Turn an approved specification into an implementation-ready task plan, revise an existing plan, or prepare approved tasks for an external ticket system. Use when work must be decomposed without implementing it, changing scope, or inventing product decisions.
---

# To Tickets

Turn a specification into a traceable, implementation-ready task plan. Do not define
new functionality, implement or start tasks, assign executors, or change accepted scope.
Keep the process proportional to the work's size and risk.

## Principles

- The specification remains the source of truth. Every task must derive from its scope,
  and every in-scope requirement must be covered or visibly blocked.
- Write for any capable human or agent. Do not depend on a particular harness, context
  window, task-memory format, workflow, repository layout, or ticket system.
- Prefer coherent, independently verifiable work over decomposition by files, components,
  or technical layers. One task is a valid plan.
- Follow project instructions, terminology, validation practices, and documentation or
  ticket conventions. Do not create empty boilerplate or duplicate source material.
- Distinguish the task plan from execution state. Never invent status, effort, business
  priority, ownership, implementation decisions, or test infrastructure.

## 1. Understand

Load `change-management-ohan` via the host's skill mechanism for multi-stage work. Apply its
authority rule: delegated scope checks may satisfy local spec and plan gates when
explicitly authorized, never an external write or required human sign-off.

Identify the source specification, its approval state, accepted scope, requested output,
and any existing task plan.

- Without spec approval or verified delegation produce only a preliminary plan.
  Spec approval alone does not approve the task plan.
- If a contradiction, missing product decision, or scope gap prevents decomposition,
  expose it and its impact. Block only the dependent work when independent tasks remain
  valid. Refer the issue back to definition without requiring a particular skill.
- Ask only about ambiguity that materially changes the plan.

For replanning, use this same workflow with the existing plan as additional input. Compare
specification versions when available. If history or task state is unavailable, state
that limitation instead of reconstructing it.

## 2. Investigate

Inspect relevant project instructions, documentation, interfaces, implementation, and
validation practices. Scale investigation to risk and complexity. Use findings to assess
feasibility, dependencies, task boundaries, and validation—not to reinterpret accepted
requirements. Keep investigation read-only.

For multiple repositories, inspect each affected context as available. Do not assume a
specific architecture, ownership model, or ticket hierarchy.

## 3. Decompose

Create the smallest useful set of coherent implementation, review, and validation
units. Avoid both oversized tasks and fragmentation whose coordination cost exceeds its
benefit. Judge manageable context qualitatively, not by a model-specific limit or fixed
time estimate.

Prefer end-to-end vertical slices. Use enabling tasks when shared foundations, migrations,
rollout risk, or technical uncertainty justify separate work. Every task needs a
verifiable outcome even when it produces no direct user-visible value.

A spike is appropriate only when a material technical uncertainty cannot reasonably be
resolved during planning or normal implementation. Define its question, bounds, useful
decision evidence, and completion criteria. It may compare or recommend technical
options, produce a proof of concept, or gather measurements, but it cannot alter product
requirements. Mark dependent implementation work blocked or preliminary as appropriate.

Each task must convey, in the project's preferred structure:

- objective and scope;
- enough context and specification references to begin independently;
- required dependencies;
- observable acceptance criteria derived without changing requirement meaning; and
- what must be validated before completion.

Add non-goals, constraints, risks, rollout, or handoff details only when relevant. Describe
what validation must prove and follow existing practices; prescribe exact tests or
commands only when known and materially required.

Repository boundaries inform but do not dictate task boundaries. A cross-repository task
is acceptable when it has coherent ownership, execution, and validation. Otherwise use
coordinated repository-specific tasks.

## 4. Coordinate

Model mandatory task dependencies as an acyclic graph. Separate hard prerequisites from
recommended order. Identify possible parallel work and the critical path when useful;
parallel execution is never required. Improve task boundaries rather than preserving
avoidable dependencies.

Maintain bidirectional traceability:

- each task references the requirements or specification sections it implements; and
- each in-scope requirement maps to a task or a visible blocker.

Use project identifiers when available. Otherwise, give multi-task Markdown plans stable
local identifiers such as `T1`. Preserve an identifier across revisions while its purpose
remains the same; never reuse it for materially different work or renumber tasks merely
because order changed. External ticket IDs exist only after publication.

For cross-repository work, capture material interface contracts, backward compatibility,
integration validation, dependencies, and deployment order.

Use stable IDs through revisions. Link external tasks instead of mirroring their
state. Keep intended work separate from evidence even in the same record.

## 5. Validate

Perform an internal, risk-proportionate review before delivery:

- confirm scope coverage in both directions and expose uncovered or blocked requirements;
- remove unnecessary overlap, artificial splitting, and unsupported work;
- verify coherent task boundaries and executable acceptance and validation expectations;
- ensure dependencies are acyclic and the proposed order is feasible;
- for shared mutable data, identify other writers and stale snapshots. Include a
  two-client validation scenario where one saves after the other has changed or
  finalized the same data. Verify unrelated updates survive; refer unspecified
  conflict policy back to definition if it affects acceptance;
- check relevant error cases, migrations, interfaces, compatibility, integration, and
  deployment concerns; and
- expose uncertainty without inventing scope, status, commands, or project-management
  decisions.

Fix structural and editorial issues directly. Ask only for unresolved material decisions.
No separate agent, skill, tool, or user-facing review report is required.

## 6. Deliver

Choose the destination in this order:

1. A destination explicitly named by the user.
2. The destination required by project practice.
3. The change record if applicable; otherwise Markdown in the conversation.

Saving a draft does not approve it and needs no separate pre-save permission. In
guided work present the complete plan for approval. Checkpoint the decision or
pending gate; once authorized suggest `implement-ohan` with the first unblocked ID.

Creating or updating external tickets requires all of:

1. an approved specification;
2. an approved final task set;
3. a confirmed target system; and
4. explicit permission to perform the external write.

Approval may cover the whole task set; do not demand separate approval per ticket.
Report created or updated ticket mappings and any failures. Do not assign or start the
published tasks.

During replanning, preserve identifiers for unchanged intent, update remaining planned
work, and recalculate coverage and dependencies. When known in-progress or completed work
is affected, make the impact on implemented behavior, acceptance criteria, validation,
and dependencies visible instead of silently rewriting history. Follow project practice
for reopening, replacing, or adding follow-up work. Apply the same approval and permission
rules to external ticket updates as to creation.
