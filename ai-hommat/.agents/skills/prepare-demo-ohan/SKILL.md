---
name: prepare-demo-ohan
description: Prepare a live demo, walkthrough, storyboard, interactive offline presentation or rehearsal guide for a project, process, tool, proposal or personal refresher.
---

# Prepare a demo

**Demonstrate the visible. Visualize the invisible. Simulate the impractical.**

## 1. Find the point

Infer audience, prior knowledge, language, depth, time, venue and access. What
should this person be able to explain or do afterwards? Establish scope:
a change needs a baseline; a current tour or proposal can stand alone. Ask
material unanswered questions together. State consequential assumptions.

## 2. Look for something worth showing

Inspect the subject and reuse available evidence. Follow one real action,
record or decision end to end. Change a single input: where does the outcome
diverge? Look past the first visible result for a hidden constraint, shared
history, delayed effect or recovery. Check what is safe and feasible live.

For an application, look for an existing isolated end-to-end test setup,
fixtures and reset command. When building the materials, reuse them to
rehearse the path and capture real screenshots for fallback slides. If a demo
needs a custom launcher, database or other new setup, offer it in the storyboard
and build it only on request. Otherwise use available evidence or a
clearly labeled simulation.

Keep a working list of claims with sources. Separate observations, implementation
inferences, reported experience, proposals and unknowns. Resolve contradictions
or qualify the claim. Use `reverse-spec-ohan` for disputed behavior,
`example-mapping-ohan` for ambiguous boundaries or `stakeholder-ohan` for
unclear audience needs when helpful and available. In a discovery workshop
ask about the last actual case before showing the implementation.

## 3. Choose the demonstration

For each promising discovery identify a question, something the audience
can observe and the insight it earns. Prefer a real demonstration for a
visible action. For relationships or execution order, **plan an actual diagram
and try Mermaid first**. For impractical conditions let the presenter vary a
cause and expose its effect. Use [the design guide](references/design.md)
when choosing between forms, staging a live return or designing an interaction.
Cut items that repeat the same insight. Check coverage against requested scope.

For a developer walkthrough, trace the same example through the relevant
Mermaid views: architecture (where it runs), data model (what is stored
and shared) and sequence (who acts when). Ground the model in the source.
Show the example's identity and relationships, including cardinality where
it explains the result. Name each chosen view in the storyboard.

## 4. Storyboard before building

Pick a thread and opening suited to this audience. A guided demo can follow
one object across tools; personal recall may need an explorable map. Include
discussion, exceptions and decisions only when they serve the goal.

Open an application tour with a visual overview before the first walkthrough.
Show whose problem it solves, how the main capabilities fit together and
where the example sits on that map.

Default to a short table in chat: **# | Slide | Method | Purpose | Duration**.
Show live transitions. Budget actual actions, switching and explanation;
cut or report spare time rather than padding. For self-study allow free pacing.
Invite feedback and wait before substantial production unless asked to deliver
directly or work autonomously. For plan, rehearsal or chat-only requests
deliver just that material inline and stop.

## 5. Produce and rehearse

Default to one standalone HTML file in a fresh temporary directory unless a
destination is given. Follow [the engine guide](references/engine.md) to
build, render diagrams and test. Give the audience a visual focus, put safe
delivery cues in the synchronized presenter window and keep the evidence
trail in the handback. Everything in the file is readable by its recipients.
Use synthetic or sanitized material throughout. Leave the subject and live
data untouched. Publication requires separate permission.

Check the finished deck against the agreed storyboard, including the opening
and diagrams. Inspect slides together and at sharing size. Rehearse transitions,
timing and fallbacks. Fix weak slides and recheck. Return path, opening and
presenter controls, assumptions, key sources, verified results and gaps.
Distinguish a planned live segment from an executed demonstration.
