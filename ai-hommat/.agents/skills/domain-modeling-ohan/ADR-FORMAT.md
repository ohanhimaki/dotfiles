# ADR fallback format

Use this format only when the target project has no established ADR location, naming, language, or template. The most specific applicable project convention wins.

Under this fallback, ADRs live in `docs/adr/` and use sequential numbering: `0001-slug.md`, `0002-slug.md`, and so on. Propose the directory when the first qualifying ADR is needed; create it after the user accepts the ADR proposal.

Use the target project's established ADR language. Otherwise use the main collaboration language resolved by `SKILL.md`.

## Template

```md
# {Short title of the decision}

{1-3 sentences: what's the context, what did we decide, and why.}
```

That is enough. An ADR can be a single paragraph. The value is in recording that a decision was made and why, not in filling out sections.

## Optional sections

Only include these when they add genuine value. Most ADRs will not need them.

- **Considered Options**: only when the rejected alternatives are worth remembering
- **Consequences**: only when non-obvious downstream effects need to be called out

## When a decision changes

The code says what the application does and remains the source of truth for it. An ADR adds why. Follow the target project's supersession practice when one exists. Under this fallback, write a new ADR for the new decision, list the old approach in its Considered Options, and delete the old ADR. Git keeps its history. Also delete any ADR that no longer clears the bar below.

## Numbering

Under this fallback, scan `docs/adr/` for the highest existing number and increment by one.

## When to offer an ADR

All three must be true:

1. **Hard to reverse**: the cost of changing your mind later is meaningful
2. **Surprising without context**: a future reader will wonder why the choice was made
3. **The result of a real trade-off**: genuine alternatives existed and one was chosen for specific reasons

If a decision is easy to reverse, unsurprising, or had no real alternative, do not create an ADR.

Typical qualifying decisions include architectural shape, integration patterns between contexts, technology choices with lock-in, boundary and scope decisions, deliberate deviations from the obvious path, constraints invisible in code, and non-obvious rejected alternatives.
