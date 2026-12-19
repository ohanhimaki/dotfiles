---
name: context-doctor-ohan
description: Initialize, assess or improve project readiness for agent-assisted development, including optional project-local skill forks.
disable-model-invocation: true
---

# Context doctor

Select the requested mode. Default to a lightweight read-only assessment.

1. **Assess.** Start as a new developer. Follow applicable instructions from the
   root to the target, README, linked docs, check runner, CI and one real task.
   Trace how to find current scope, ticket authority, change records, retention,
   acceptance gates, allowed actions, validation and durable documentation.
   Verify paths and commands against manifests. Run only permitted safe checks.
   Simulate resuming one change without chat; report what could not be established.
2. **Initialize.** Reuse the findings. Ask only unresolved material choices.
   For an authorized setup load `writing-for-agents-ohan` via the host.
   Add concise natural-language conventions to the existing instruction hierarchy.
   Include record location, tracker precedence, retention, validation, review,
   docs, permissions and skill namespace. Keep deeper guidance behind links.
   Do not force a new directory, tracker or process on a working project.
3. **Improve.** Apply only agreed fixes. Recheck the failing path or command
   and report before/after evidence and untested environments.

For **deep** audits also trace a feature from domain terms to architecture, code,
tests, deployment and runbooks. Check actual behavior against claims, competing
sources, broken pointers, stale commands and unnecessary always-loaded text.
Prioritize by effect on a real task; cite path, symptom and smallest fix. No score.

## Project fork (explicit request only)

Confirm target clients and namespace. Inventory selected skills and their transitive
calls, templates, metadata and notices. Map roots for every selected client:
`.agents/skills/` for Codex and OpenCode, `.claude/skills/` for Claude Code.
OpenCode also discovers `.claude/skills/`; avoid divergent duplicate IDs.
For mixed clients use one source and supported links or synchronized copies.
Check each client's resolved paths and content before declaring the fork ready.
Check collisions before writing; never overwrite existing forks or copy credentials,
personal paths or unrelated config. Copy complete directories, rename folder,
frontmatter, UI metadata, prompts and internal calls consistently. Preserve licenses.
Adapt conventions to the project. Verify every dependency resolves locally without
personal installation. Test discovery and one handoff in isolation if available;
distinguish static checks from actual client results. Project owns future changes.

End with the highest-value next action and an exact prompt using the local ID.
