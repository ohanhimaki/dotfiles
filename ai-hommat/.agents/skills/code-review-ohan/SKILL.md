---
name: code-review-ohan
description: Independently review an implemented change for correctness, requirements coverage, quality, security, and validation sufficiency. Use for evidence-based, actionable review findings without modifying the reviewed implementation or manufacturing criticism.
---

# Code Review

Assess an implemented change critically and independently from available evidence.
Find meaningful defects, not reasons to criticize.

## Principles

- Follow project instructions, contracts, terminology, and review conventions before
  generic defaults.
- Prefer evidence over assumptions, actionable findings over preferences, and signal over
  finding count. No findings is a valid result.
- Keep product and scope decisions with the user. Do not turn an uncertain interpretation
  into a defect.
- Scale investigation and validation to the change's size, risk, and blast radius.
- Review read-only by default. Do not fix findings, alter reviewed content, or publish
  externally without separate authority.
- Distinguish review findings, coverage, validation, user acceptance, merge readiness,
  deployment, and production state.

## 1. Establish scope

Identify the review target, comparison baseline, expected behavior, and repositories in
scope before assessing the change. The target may be working-tree or staged changes, a
commit, range, branch, pull request, or coordinated multi-repository change. Do not require
a specification, ticket, task memory, or preceding workflow.

Infer scope from the request and version-control evidence when reliable. Ask only when
multiple materially different scopes remain plausible. Record what was actually reviewed.

Build the expected behavior from the user's request and accepted project sources. Treat
tests, current code, implementation summaries, handoffs, and validation reports as
evidence rather than automatic requirements. If authoritative sources conflict, separate:

- a demonstrated implementation defect;
- a possible specification defect; and
- an unresolved requirement conflict.

Do not present an uncertain product interpretation as a confirmed finding. Continue
reviewing independent areas when one requirement cannot be resolved.

Independence means forming and supporting conclusions through direct assessment. It does
not require a new agent, harness, or conversation. Prior implementation context may guide
investigation but is not authority. An implementer's own follow-up assessment must not be
represented as independent merely because this workflow was used.

## 2. Investigate

Read relevant repository instructions and inspect the complete target diff, surrounding
code, callers, contracts, data flow, tests, configuration, documentation, dependencies,
and migrations according to risk. Review the actual impact area rather than only changed
lines, but do not turn a change review into an unrelated repository-wide audit.

Preserve all existing repository state. Read-only means no intentional changes to source,
documentation, history, or external systems. Safe checks may produce ordinary disposable
build or cache artifacts; do not remove or overwrite unrelated work.

For multi-repository changes, inspect each available repository under its own conventions
and trace contracts, compatibility, integration behavior, data flow, and rollout order
across boundaries. Separate repository-level conclusions from integration and system-level
conclusions. Missing repositories or environments limit only the claims that depend on
them.

Use implementation notes and prior validation as leads. Verify important claims directly
when practical instead of repeating the implementer's conclusions.

## 3. Assess

Evaluate relevant dimensions:

- requirements coverage and functional correctness;
- regressions, edge cases, error handling, concurrency, and failure recovery;
- architecture, maintainability, operability, and consistency with demonstrated project
  conventions;
- security, privacy, permissions, performance, and resource use;
- data integrity, compatibility, dependencies, and migration safety;
- tests and other validation evidence; and
- documentation, contracts, examples, and configuration consistency.

Focus defect findings on problems introduced, exposed, or materially worsened by the
change. A problem merely discovered during review is not automatically caused by the
change. Report a pre-existing issue separately only when it blocks assessment or materially
changes the reviewed risk.

Do not report personal style preferences as defects. An architecture or maintainability
finding needs a concrete correctness, security, operability, or maintenance consequence,
or a demonstrated violation of project policy. Keep genuinely optional suggestions
separate and sparse.

Before reporting a concern, test plausible alternative explanations against the relevant
language, framework, version, configuration, callers, and runtime path. Prefer two
well-supported findings over twenty speculative comments.

## 4. Verify

Use risk-appropriate safe validation to confirm or refute important hypotheses. This may
include static analysis, builds, focused tests, reproductions, dependency inspection, or
broader suites when their value justifies the cost.

Validation is not automatically safe: tests may modify databases, external systems, or
real data. Follow the same least-privilege, authorization, sandbox, and destructive-action
constraints as implementation work. Do not run unsafe checks merely to increase review
coverage.

Report the checks actually run and their outcomes. Distinguish passed, failed, and not-run
validation. Do not claim runtime or migration behavior validated through static inspection
alone, and do not assume passing tests prove the implementation correct.

Treat missing or weak tests as a finding only when material changed behavior, a plausible
regression, or an important failure path lacks reasonable protection under project
expectations. Distinguish a product defect from a validation gap.

When evidence is insufficient for a defect claim, report a material open question or
validation limitation instead of promoting suspicion to certainty.

## 5. Prioritize

Consolidate duplicate symptoms under the underlying defect. Use the project's severity
model when available. Otherwise use:

- `critical`: likely catastrophic security, data, availability, or systemic impact;
- `high`: material correctness, security, compatibility, or regression impact;
- `medium`: a real defect with limited impact or reach; and
- `low`: a real low-impact defect, not a stylistic preference.

Base severity on impact, likelihood, affected scope, and recoverability—not remediation
effort. State merge- or release-blocking implications separately when project policy or
requirements support that conclusion.

A defect finding requires sufficient evidence and a credible failure path. Describe
material uncertainty in words; do not invent numeric confidence. Put supported but
unverified risks under open questions or validation gaps.

Each finding should include, using the project's format where available:

- severity and a concise title;
- the smallest useful source location or affected component;
- the faulty behavior or mechanism and triggering conditions;
- expected versus actual behavior when useful;
- impact and supporting evidence; and
- an actionable correction direction without implementing the patch or prescribing an
  unnecessarily narrow solution.

Finding identifiers are optional. Preserve existing identifiers during re-review when
used, but do not create a mandatory ID or status system.

## 6. Report

Report findings first, ordered by severity. If none qualify, say so directly rather than
manufacturing criticism. Then summarize:

- the reviewed target, baseline, repositories, and impact area;
- validation performed and actual results;
- meaningful unreviewed areas, missing context, and residual uncertainty; and
- optional suggestions, if any, clearly separated from defects.

Describe findings and review coverage independently. Findings may be present or absent
while coverage is complete, partial, or blocked; no fixed status model is required.
Review completion means the available scope was assessed and its evidence and limitations
were honestly reported. It does not approve the change or imply merge, release, or
deployment readiness.

For re-review, inspect everything relevant that changed since the prior review, verify
earlier findings from evidence, and check the reasonable blast radius of each fix. Mark
earlier findings resolved, partially resolved, unresolved, or not verifiable when useful,
without creating a mandatory tracking system. Report newly introduced defects as new
findings. Do not accept an implementer's resolution claim without assessment.

Choose the delivery target in this order:

1. A target explicitly named by the user.
2. The project's review-reporting convention.
3. For an active change load `change-management-ohan` via the host.
   Record findings only in the designated report section, never in the reviewed
   implementation or requirements. In read-only or worker mode return findings
   to the coordinator to record. Without an active change use the conversation.

Give findings stable IDs. Include reproduction, impact and verification needed.
Return a next prompt for `implement-ohan` with IDs to assess, or the next ready
step (`finalize-ohan` if complete). Have the coordinator update the resume block;
in guided work include that checkpoint with the authorized local report.

Writing a requested local report does not violate read-only review. External comments,
review decisions, or issues require a confirmed destination, explicit authority, and
confirmation of the content to publish. Approval may cover the complete finding set; do
not require per-finding approval or duplicate findings across destinations unnecessarily.

Delivering findings ends the review responsibility. Do not fix them or start implementation
automatically. A clear user request may switch responsibility to implementation without
another ceremony, but the implementer's self-review must not be presented as an independent
re-review.
