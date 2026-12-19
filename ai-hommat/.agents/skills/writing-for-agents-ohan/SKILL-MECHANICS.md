# Skill mechanics

The skill-specific branch of [`writing-for-agents-ohan`](SKILL.md): what changes when the document is a skill (frontmatter, the invocation choice, and router skills). Everything else about writing it is the universal reference in `SKILL.md`.

## Invocation

Two choices, trading the two loads:

- A **model-invoked** skill keeps a `description`, so the agent can fire it autonomously, and other skills can reach it. You can still type its name: model-invocation always _includes_ user reach; a description only ever adds agent discovery, never removes the human's. The description is the skill's top-level context pointer, forced to stay loaded at all times: permanent context load in exchange for discoverability. A model-invoked skill whose content is all reference is also one home for shared reference: another skill can invoke it, so reference needed by several skills lives in one place. Write a model-facing description carrying the trigger branches (the pointer-writing rules in `SKILL.md` apply in full), then use the host-specific controls below.
- A **user-invoked** skill removes automatic model selection where the host supports that distinction. It spends cognitive load: you are the index that must remember it exists. Make the `description` a human-facing one-line summary, strip trigger lists, and use every applicable host-specific control below.

Pick model-invocation only when the agent must reach the skill on its own, or another skill must. If it only ever fires by hand, use the host's user-invoked control. Whether that also removes its description from context is host-specific.

### Harness-specific invocation controls

The Agent Skills format has no portable manual-only switch. Configure invocation per
host, and do not assume one host's extension controls another:

| Host | Model-invoked | User-invoked only |
| --- | --- | --- |
| [OpenCode V2](https://opencode.ai/docs/skills) | Omit invocation flags. | `disable-model-invocation: true` hides the listing, not explicit loading by ID. Use `@skill-id`. Check `opencode/autoinvoke` overrides. |
| Codex | Omit `policy.allow_implicit_invocation` or leave it `true`. | Add `agents/openai.yaml` with `policy.allow_implicit_invocation: false`. Explicit `$skill-name` invocation remains available. Codex does not document `disable-model-invocation` as an invocation control. |
| Claude Code | Omit `disable-model-invocation`. | Add `disable-model-invocation: true` to `SKILL.md`; invoke with `/skill-name`. |
| GitHub Copilot Agent Skills | Copilot selects skills from their descriptions. | No manual-only Agent Skills field is currently documented. `disable-model-invocation` applies to Copilot custom agents, which are a separate feature. Do not claim manual-only behavior for a Copilot skill without a supported host-specific control. |

For a shared Codex and Claude Code skill that should be user-invoked only, include both
the Codex policy file and the Claude Code frontmatter field. Keep the description
accurate for Copilot because Copilot may still select the skill automatically.

For shared operational rules, prefer one callable capability owning its local
references. Resolve the exact ID through the host: use the Skill tool in OpenCode
or Claude Code; in Codex CLI read the complete catalog-resolved SKILL.md.
Distinguish discovery, loading and following the instructions. Verify agent
access on each target host. For plain material without an owning capability,
use a shared file only when installation preserves the path.

## Splitting by invocation

The invocation cut of splitting (the sequence cut lives in `SKILL.md`): split off a model-invoked skill when you have a distinct leading word that should trigger it on its own (a trigger word you actually use in your prompts), or another skill must reach it. You pay context load for the new always-loaded description, so that independent reach has to be worth it.

## Router skills

When manual commands become hard to remember, a router can recommend a command
and show the host's exact invocation. Do not rely on programmatic access to
user-only commands. Loading a capability never grants authority for its actions.
