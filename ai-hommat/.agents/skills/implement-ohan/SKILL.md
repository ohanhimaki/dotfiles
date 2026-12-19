---
name: implement-ohan
description: Implement and validate an agreed task, specification, clear change request, or partially completed change. Use when requested behavior should be turned into working code and supporting documentation without changing product scope or claiming unverified completion.
---

# Implement

Deliver the requested change as a coherent, maintainable, and validated implementation
within the accepted scope, granted authority, and project conventions.

## Principles

- A clear user request is sufficient input. Do not require a specification, ticket,
  task-memory system, or preceding workflow.
- Follow repository instructions, architecture, terminology, tools, and validation
  practices before generic defaults.
- Preserve human ownership of product behavior and scope. Resolve technical problems
  autonomously; do not hide a missing product decision inside an implementation choice.
- Scale investigation, planning, communication, and validation to the change's size,
  risk, blast radius, and reversibility.
- Prefer the smallest coherent change, not merely the smallest diff. Leave the system
  maintainable and verifiable without using the task for unrelated technical-debt work.
- Base every completion and validation claim on evidence.

## 1. Understand

For multi-stage work load `change-management-ohan` via the host's skill mechanism. Resolve the
active ticket and verify prerequisites. For manual feedback compare the reproduction
with accepted behavior: fix a defect with regression evidence, ask about ambiguity,
route a changed requirement to `to-spec-ohan`, or separate an unrelated idea.
Do not silently expand scope. For review findings verify each claim independently,
record fixes or reasoned rejections by ID and request recheck.

Identify the requested behavior, accepted scope, constraints, success criteria, granted
authority, and available source artifacts. Reconcile a task, specification, direct
request, and existing implementation when more than one is present.

If sources conflict or a material product or scope decision is missing, expose the
conflict and ask for a decision. Continue independent work only when it remains safe,
valid, and useful. Do not silently rewrite the requirement to fit the current code.

Use a one-way-door versus two-way-door judgment:

- Make reversible local technical choices independently.
- Make consequential technical choices within accepted scope when supported by project
  architecture and constraints, and communicate them appropriately.
- Confirm authority when an unanticipated choice changes accepted requirements, exceeds
  granted authority, or creates material hard-to-reverse, security, data, compatibility,
  cost, or operational effects.

Do not ask again for approval already given.

## 2. Investigate

Before editing, inspect relevant project instructions, repository status, architecture,
code, tests, documentation, configuration, and validation commands. Preserve unrelated
staged, unstaged, and untracked work. If overlapping changes cannot be separated safely,
stop and coordinate rather than overwrite or revert them.

For resumed work, derive the current state from the repositories, diffs, artifacts, and
fresh validation. Treat task memory, handoffs, and earlier test results as useful but
potentially stale evidence. Use and update an existing project memory convention when
appropriate; do not invent a mandatory one.

For multi-repository work, inspect each repository's instructions and state separately.
Identify contracts, compatibility requirements, integration boundaries, and deployment
order. Report unavailable repositories or environments.

Establish a baseline before changes when it is practical and materially helps distinguish
new regressions from existing failures. Never label a failure pre-existing without
evidence.

## 3. Plan

Form a plan proportional to the work. Keep a simple reversible plan internal. Communicate
the approach when the work is materially risky, destructive, cross-repository, difficult
to reverse, or benefits from coordination. Do not create a routine approval gate for
ordinary implementation choices.

Include implementation, tests, documentation, migrations, compatibility, and validation
that belong to the accepted change. Refactor within scope when needed for correctness,
maintainability, testability, security, or architectural consistency. Exclude
opportunistic cleanup and unrelated improvements; report useful discoveries separately.

Prefer existing platform features and dependencies, but add a dependency when it is a
justified in-scope technical choice. Consider direct and transitive compatibility,
maintenance, security, licensing, and cost. Avoid unrelated version changes and broad
upgrades. Escalate a new material service, maintenance burden, license obligation, cost,
or security effect unless already accepted.

## 4. Implement

Carry the authorized work through to a coherent result:

- follow existing code and architecture conventions;
- update or add risk-appropriate tests using project tooling;
- distinguish intentional behavior changes from regressions;
- update living documentation, examples, contracts, and configuration guidance made
  stale by the change; and
- record consequential technical decisions using project conventions.

Test-first development is optional. Prefer behavioral and regression tests over brittle
implementation-detail tests. Do not build extensive new test infrastructure unless the
change justifies it.

Treat manual test feedback as validation evidence. Reproduce it when practical, classify
it as an implementation defect, specification problem, or new request, and act within
the same authority rules. A clear user correction can authorize a standalone
small fix directly. When it changes an active acceptance criterion, first record
the decision and revise the spec via `to-spec-ohan`. Reconcile affected tasks
via `to-tickets-ohan`, flag stale evidence and verify prerequisites before coding.
Do not ask again for an already explicit decision. Pause if updates need authority.

Implement in-scope database migrations separately from executing them against an
environment. Consider existing data, integrity, backward compatibility, deployment order,
rollback, and repeatability. Test migrations in a known safe disposable environment when
possible; an environment name alone does not prove safety.

Use least privilege. Never bypass permissions, sandboxes, or security controls, and never
expose or commit secrets. Prefer dry runs and reversible local actions. Executing a
privileged, destructive, hard-to-reverse, or external state-changing operation requires
applicable authority; do not re-request authority already explicitly granted.

Diagnose failures before retrying. In orchestrated repairs verify the assigned
defect and attempt IDs match the active reservation and remaining budget is
positive. Stop on missing, stale or replayed assignments. One assignment permits
one fix and its verification. Return the result with evidence to the coordinator
before another attempt. The third failed fix blocks that defect across sessions.
Outside orchestration try justified alternatives without a universal retry count.

## 5. Validate

Run the strongest relevant deterministic validation available. Use targeted checks during
iteration and risk-appropriate broader checks before delivery. Follow mandatory project
checks or explain visible blockers; never fabricate commands or results.

Fix failures caused by the change. Do not weaken tests, acceptance criteria, security
controls, or quality gates to make the implementation appear successful. Avoid expanding
scope to repair unrelated failures, but report them with the evidence that separates
them from the change.

Perform a focused self-review of:

- the final diff and accepted-scope coverage;
- correctness, edge cases, error paths, and unintended effects;
- tests, documentation, migrations, compatibility, and security implications; and
- multi-repository contracts and end-to-end behavior when relevant.

Correct issues found in self-review before delivery. Self-review does not constitute
independent code review or user approval.

Track validation honestly as passed, failed, or not run. Static inspection alone does not
validate runtime behavior or a migration. Implementation may be complete while validation
still awaits an environment or manual test, but do not call the whole task complete when
the project's Definition of Done is unmet.

## 6. Deliver

Checkpoint the ticket, affected docs, evidence and blockers before returning.
Suggest `code-review-ohan` at a coherent boundary, the next ready ticket otherwise,
or `finalize-ohan` when the work and required reviews are complete. In guided work
the developer chooses review timing; under delegation report to the coordinator.
For a small standalone fix finish with validation, no workflow scaffolding.

Leave the working trees coherent and safely resumable. Repair or remove only failed edits
known to belong to the current work; never discard unrelated user or earlier work. If a
blocker prevents a coherent completion, stop and report the exact partial state and a
safe next step.

Report, in proportion to the task:

- what changed;
- consequential technical decisions;
- validation commands or actions and their actual outcomes;
- known limitations, blockers, unavailable environments, and remaining validation; and
- concrete manual test instructions when user validation is needed.

Distinguish implementation, validation, independent review, user acceptance, commit,
deployment, and production availability. Never imply a state without evidence.

The default delivery is working-tree changes plus validation results. Commit only when
the user requests it or an explicit project delivery convention requires it, and include
only separable changes from this work. Pushes, pull requests, tags, releases, history
rewrites, and deployment require applicable separate authority.
