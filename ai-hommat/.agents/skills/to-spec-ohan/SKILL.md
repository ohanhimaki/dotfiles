---
name: to-spec-ohan
description: Turn clear or approved shared understanding into an implementation-ready change specification, revise an existing specification, or update living documentation. Use when requirements need to be documented without implementing them, creating tickets, or making hidden product decisions.
---

# To Spec

Turn sufficiently clear intent into durable, implementation-ready documentation.
Do not implement the change, divide it into tickets, delegate work, or take unrelated
external action.

## Principles

- Follow the project's instructions, terminology, document structure, and source-of-truth
  conventions. Do not introduce a mandatory document type, metadata scheme, status model,
  or approval process without a demonstrated need.
- Treat the current implementation and documentation as evidence of the current state,
  not automatic evidence of desired behavior.
- Keep observed current state, required target state, planned behavior, and verified
  implemented behavior distinct.
- Make material product and scope decisions explicit. Never hide them as assumptions or
  minor technical details.
- Scale depth and formality to the change's size, risk, and reversibility.
- Prefer one authoritative source and references over duplicating the same information.

## Workflow

For multi-stage work load `change-management-ohan` via the host's skill mechanism at entry.
Use its record as the default destination and checkpoint before returning. If an
independent outcome is obvious, offer a split without delaying unrelated work.
On revisions preserve the decision and reason, identify work to reopen and mark
superseded checks stale. Route task changes to `to-tickets-ohan` with those IDs.

### 1. Determine the operation and destination

Infer from the request and project context whether to:

- create a change specification;
- revise an existing specification; or
- update living documentation for implemented and verified behavior.

Ask only when ambiguity materially affects the result.

Choose the destination in this order:

1. A destination explicitly named by the user.
2. The destination required by project documentation practices.
3. The change record if applicable; otherwise Markdown in the conversation.

Do not hardcode repository paths. Multiple documents may be changed when requested or
required by project practice, but keep the work within scope and state each document's
role.

### 2. Establish the source understanding

The user's request may itself be sufficient when it is unambiguous and leaves no material
decision unresolved. Otherwise:

1. Inspect relevant project instructions, specifications, documentation, and implementation.
2. Resolve discoverable facts without asking the user to research them.
3. Ask only for missing preferences, domain knowledge, authority, or material decisions.
4. Get explicit approval before relying on a new material interpretation.

Do not require a prior interview, task-memory format, named development process, or
particular agent harness.

### 3. Write the specification

Use an adaptive structure. Include what is relevant from:

- goal, affected users, and motivation;
- observed current state and required target state;
- scope and non-goals;
- required behavior, error cases, and boundaries;
- material decisions, constraints, interfaces, and compatibility requirements;
- data integrity, migration, security, performance, rollout, and operational concerns;
- verifiable acceptance criteria and validation expectations;
- unresolved or deferred matters, with their owner or consequence when known.

The result must let a capable implementer begin without making new product or scope
decisions. Specify technical implementation details only when they affect behavior,
risk, compatibility, or an accepted constraint.

Keep requirements and their acceptance criteria clearly traceable. Use identifiers only
when project convention or document complexity makes them useful. Require a specific test
implementation only when the method itself matters; otherwise describe what must be
verified.

Do not emit empty boilerplate sections.

### 4. Update existing documents carefully

Preserve valid content, style, and structure. Prefer targeted edits, but reorganize more
broadly when needed for consistency or clarity. Check the whole affected document for
contradictions and follow-on effects.

Living documentation normally describes implemented and sufficiently verified behavior.
Keep planned behavior in a change specification unless the project's model intentionally
combines both; in that case, label their states unambiguously.

Treat version control as the default history. Add a revision note only when project
practice or communication needs call for one. Make impacts on in-progress implementation,
previously accepted requirements, or existing tickets visible, but do not update tickets.

### 5. Validate and deliver

Before delivery, perform an internal, risk-proportionate review for:

- consistency, clear scope, and supported decisions;
- implementation readiness and requirement traceability;
- verifiable acceptance criteria, including material edge and failure cases;
- relevant non-functional, data, migration, security, compatibility, and operational
  effects;
- truthful separation of planned and implemented behavior;
- unresolved gaps and uncertainty.

Fix editorial problems directly. Ask about only those gaps that require a decision.
This review needs no separate agent, skill, or user-facing checklist.

Writing a requested document does not approve it and needs no separate pre-save approval
when it follows the accepted understanding. After delivery, summarize created or updated
documents. In guided mode request explicit approval, then suggest `to-tickets-ohan`
or direct implementation for a small task. Under explicit orchestration use the
delegated authority rule from change management. Do not infer human approval.
