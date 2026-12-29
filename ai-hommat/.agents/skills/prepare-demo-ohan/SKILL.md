---
name: prepare-demo-ohan
description: Prepare a software change demo, a walkthrough of an existing system, an offline stakeholder slide deck, or presenter rehearsal notes from project evidence.
---

# Prepare a demo

For a plan or chat-only request, return the requested outline, questions or
rehearsal script inline. Skip file creation and browser checks. For an existing
system without a change range, show today's workflow and its uncertainties.
Ask for the last real case before showing the implementation in a discovery workshop.

Trace what the audience cannot see: follow one action through relevant permission
checks, persistence, audit, background work and downstream effects. Distinguish
acknowledgement from completion. Include failure and recovery, or identify who
can verify them. Use existing architecture views when applicable. Put technical
detail behind a disclosure or in the notes for a nontechnical audience.

1. Establish audience, decision sought, timebox, language, change range and safe demo environment from the request and project. Ask only for gaps that would change the story or expose data. Record defaults in the notes. Keep the product and live data untouched.
2. Compare the baseline and current behavior using the scoped diff, requirements, tests and available observations. For each claim capture a precise source and distinguish observed results, code inference, intended behavior and unknowns. Flag contradictions. Use synthetic examples and audience-safe evidence labels; keep secrets and personal data out of both files.
3. Reuse relevant analysis. When available, load `reverse-spec-ohan` for unclear implemented behavior, `example-mapping-ohan` for ambiguous rules and boundary cases, `stakeholder-ohan` for audience concerns. Use only relevant analysis within scope. If unavailable, trace the flow, pair rules with examples and derive likely questions from affected roles. Label predicted questions.
4. For a deck, copy [template.html](template.html) and [presenter-notes.md](presenter-notes.md) to the requested destination (default: a fresh local temporary directory). Replace the entire fictional example including metadata, diagram labels, controls and script logic. Match the audience language. Keep the HTML standalone with inline CSS, JS and accessible SVG. Embed only sanitized screenshots with alternative text. Treat source excerpts as escaped text. Keep private notes entirely outside it.
5. Lead with the user outcome and before/after. Show two reproducible paths: normal success and a meaningful exception or boundary. Give each a starting state, action, visible result and reset. Label simulations explicitly. Explain the mechanism with a small SVG, connect business rules to examples, answer likely stakeholder questions with evidence and limitations, and end with specific open questions for the user and their consequences. Mark missing evidence; never invent a baseline, decision or successful run.
6. Align notes by slide with timings, speaking cues, live actions, expected results, fallback, reset, source references and unresolved questions. Rehearse within the timebox. Open the HTML via `file:` offline; exercise both paths, keyboard and button navigation, fullscreen, themes, narrow layout and print pagination. Check for external requests, leaked notes and leftover sample content. Report both paths to the files, evidence gaps, actual checks and any untested steps. Publishing requires separate approval.
