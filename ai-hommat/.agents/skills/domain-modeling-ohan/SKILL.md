---
name: domain-modeling-ohan
description: Build and sharpen a project's domain model. Use when discussing codebase terminology, writing or editing a domain glossary, or recording or editing an ADR.
---

# Domain Modeling

Actively build and sharpen the project's domain model as you design. This is the *active* discipline: challenging terms, inventing edge-case scenarios, and writing the glossary and decisions down the moment they crystallise. Merely reading an existing domain artifact for vocabulary is not this skill: this skill is for changing the model, not just consuming it.

## Resolve the target and its artifacts

For an authorized active change load `change-management-ohan` via the host.
Link durable glossary or ADR entries from the decision trail, flag affected scope
for confirmation and return to the requesting phase without copying the entries.

Identify the repository and bounded context the work concerns before changing domain documentation. The repository where the agent was launched may only be a company home or coordination repository; its conventions do not override the target application's own conventions.

Resolve the domain artifact and ADR convention in this order:

1. Follow explicit instructions applicable to the target path. The most specific applicable project instruction wins.
2. Use an existing project artifact whose established purpose is the domain glossary or conceptual model. Preserve its path, name, structure, and scope.
3. Use a broader workspace or company-home default only when the target project has no more specific convention.
4. If several artifacts or bounded contexts are plausible, ask which one owns the concept.
5. If no suitable artifact exists, propose a path and format. Create it only after the user accepts the proposal and there is a resolved term or decision to record.

Never create a target application's domain artifact in the launch or company-home repository merely because that is the current directory.

When the target project defines no convention, use the fallback structure in [GLOSSARY-FORMAT.md](./GLOSSARY-FORMAT.md): a root `GLOSSARY.md` for one bounded context, or a root `GLOSSARY-MAP.md` pointing to context-specific glossaries for multiple contexts. Use `docs/adr/` and [ADR-FORMAT.md](./ADR-FORMAT.md) as the ADR fallback.

## Choose the language

Use the language established by the target project's explicit instructions or existing domain artifact. Otherwise use the language normally used with the business for this domain; the current conversation and nearby business-facing documentation are evidence. Code language alone does not determine document language. Ask when the evidence conflicts or remains ambiguous.

When business discussion is in Finnish and code terminology is in English, keep definitions in Finnish and record the English and code terms explicitly. Follow an existing bilingual convention when present; otherwise use the pairing in [GLOSSARY-FORMAT.md](./GLOSSARY-FORMAT.md). Treat the pair as one concept with a canonical term in each context, not as interchangeable synonyms.

## During the session

### Challenge against the domain artifact

When the user uses a term that conflicts with the existing domain language, call it out immediately. "Your glossary defines 'cancellation' as X, but you seem to mean Y. Which is it?"

### Sharpen fuzzy language

When the user uses vague or overloaded terms, propose a precise canonical term. "You're saying 'account': do you mean the Customer or the User? Those are different things."

### Discuss concrete scenarios

When domain relationships are being discussed, stress-test them with specific scenarios. Invent scenarios that probe edge cases and force the user to be precise about the boundaries between concepts.

### Cross-reference with code

When the user states how something works, check whether the target application's code agrees. If you find a contradiction, surface it: "Your code cancels entire Orders, but you just said partial cancellation is possible. Which is right?"

### Update the domain artifact inline

When a term is resolved, update the resolved domain artifact right there. Do not batch these up: capture them as they happen. Follow the artifact's established structure. Use [GLOSSARY-FORMAT.md](./GLOSSARY-FORMAT.md) only when the project has no established format.

The domain glossary should be totally devoid of implementation details. Do not treat it as a spec, scratch pad, or repository for implementation decisions. If the project's conceptual-model document has a broader established scope, change only the section that owns terminology and concept definitions.

### Offer ADRs sparingly

Only offer to create an ADR when all three are true:

1. **Hard to reverse**: the cost of changing your mind later is meaningful
2. **Surprising without context**: a future reader will wonder "why did they do it this way?"
3. **The result of a real trade-off**: there were genuine alternatives and you picked one for specific reasons

If any of the three is missing, skip the ADR. Follow the target project's established ADR location, numbering, language, and format. Use [ADR-FORMAT.md](./ADR-FORMAT.md) only as the fallback.
