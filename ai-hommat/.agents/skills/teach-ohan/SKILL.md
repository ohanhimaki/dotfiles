---
name: teach-ohan
description: Create and open a Finnish offline lesson in Brain using the current project as context.
disable-model-invocation: true
argument-hint: "Topic, optional audience and goal"
---

# Teach

Before any delegation or search, apply the privacy rules in Author step 1.
For work or uncertain ownership, rewrite the question as a generic goal with
a fictional example. Send only that goal, example, audience and skill instructions
to a fresh worker without inherited project context. Require public sources
only and no project inspection. If isolation is unavailable, author inline.

When explicitly invoked, delegate the lesson to one background worker if supported
and permitted. Only for approved personal material include relevant project
decisions and safe source paths. Give the worker this skill's location and
the role “lesson author”. Ask it to read
this file and follow **Author** without delegating again. Keep the current
session available; handle the result once on completion. Otherwise author inline.

## Author

1. Default to a Finnish-speaking developer and established English technical
   terms. Infer one practical goal from the request. Ask only if missing context
   changes the lesson. Exclude credentials and personal data. For work or
   uncertain ownership, omit proprietary details, identifiers, paths and code
   throughout, including prompts, searches, diagrams and commits. Inspect
   only permitted personal projects, read-only. Distinguish observed
   behavior, examples and assumptions. Verify claims against primary sources.
2. Read `~/brain/AGENTS.md` and `README.md`, check Git status and find related
   lessons. If Brain is missing or inaccessible, report the blocker. Keep all
   output out of the source project.
3. Create `~/brain/learn-lessons/YYYY-MM-DD-topic/` exclusively (lowercase
   ASCII slug, append `-2`, `-3` on collision). Update an old lesson only on
   explicit request. Link related lessons relatively from the new article.
4. Follow [BUILD.md](BUILD.md). Lead with a concrete question and answer.
   Walk through an example, explain the mechanism and show how to verify it.
   Cite primary sources beside claims. Use Mermaid for flows and sequences,
   Excalidraw for spatial models. Add exercises or animation when useful.
   Include date and provenance. Keep learning goals and references in the
   article; the lesson makes no claim about mastery.
5. Test `index.html` offline in a browser: inspect diagram readability, zoom,
   narrow layout, interactions and local links. Review every generated file
   for privacy. Recheck status and follow Brain's local commit rules, limiting
   staging and commit to the new or requested folder. Preserve unrelated work,
   stop on overlapping edits, never push. Return the path and check results to
   the caller. Report missing checks or incomplete steps explicitly.

## Delivery (caller only)

Open the verified file once with the local OS opener (PowerShell `Start-Process`,
macOS `open`, Linux `xdg-open`). On success reply with only a clickable local
link titled with the lesson name. On failure include the specific limitation.
