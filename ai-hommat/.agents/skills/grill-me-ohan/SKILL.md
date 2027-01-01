---
name: grill-me-ohan
description: Stress-test a plan, decision, idea, or specification through structured decision-tree interviewing. Use when the user asks to be grilled, challenged, interviewed deeply, or wants hidden assumptions and unresolved decisions exposed before action.
---

# Grill Me

Build shared understanding before implementation. Interview the user about material
decisions, expose assumptions, and map dependencies as a design tree.

Do not implement the idea, write the final specification, or take external action
while grilling. Stop and hand off only after the user confirms the shared
understanding.

## Design tree

Treat each material decision as a node. Its answer may reveal or unblock child
decisions. Track the tree internally:

- **Settled:** decided by the user, implied by a prior decision, or accepted under
  the round's reply rules.
- **Frontier:** material decisions whose prerequisites are settled and can be asked now.
- **Blocked:** depends on an unsettled decision or missing fact.
- **Irrelevant:** no longer matters because an earlier answer removed the branch.

Start with the goal, constraints and first-version scope. Explore details only
for branches in scope. Before asking, check:

1. Would different answers materially change the outcome or risk?
2. Is the choice still open after applying prior answers, the accepted baseline
   and discoverable facts?
3. Does it need the user's judgement now?

Ask only when all three hold. Leave safe, reversible details to implementation.
If several consequences follow from one principle, propose the principle once
with a concrete example. Surface consequential assumptions in the summary.

## Work in rounds

For each round:

1. Recompute the tree. Prioritize decisions that remove or unlock whole branches.
2. Group related independent questions, typically 3–7 per round. Use fewer when
   possible. Wait for the answer before asking dependent questions.
3. Use the user's language. Number continuously. Give each ordinary choice one
   short table row with a concrete recommendation. Add a brief trade-off or
   example below the table only when it helps the decision.
4. End each table with the reply rule. For example:

```markdown
| # | Kysymys | Suositus |
|---|---|---|
| 24 | Tauon pituus? | Kokonaisia viikkoja. |
| 25 | Kuka voi asettaa tauon? | Yksi jäsen. Asettaja jää historiaan. |

Vastaa vain poikkeuksiin tai tarkennuksiin. Muut rivit hyväksytään.
Pelkkä ”ok” hyväksyy koko taulukon.
```

## Interpret replies

- Apply the rule only to a substantive answer to the current table. For example,
  `25: kaikkien pitää hyväksyä` accepts 24 and changes 25. Keep unclear rows
  open. Revisit any recommendation invalidated by an exception.
- Silence, a question about the proposal, a pause or a partial reply explicitly
  marked as unfinished leaves unaddressed rows open.
- Ask separately for missing facts and explicit decisions about security, costs,
  irreversible actions or authority. Label what needs a direct answer. Table
  acceptance never grants permission to act or replaces final confirmation.

## Facts versus decisions

Finding discoverable facts is the agent's job. Inspect available files, tools,
documentation, and authoritative sources instead of asking the user to do research.
Use parallel exploration or subagents when supported and worthwhile, but do not make
the interview depend on a capability the current harness lacks.

Ask the user for:

- preferences, priorities, risk tolerance, and product decisions;
- private domain knowledge or constraints not available in the environment;
- authority or approval only they can provide.

When a required fact cannot be discovered, state what was checked and mark it as an
open prerequisite. Do not silently turn an unknown fact into an assumption.

## Challenge constructively

- Test the goal before optimizing the proposed solution.
- Surface non-goals, failure modes, affected users, and irreversible choices.
- Point out contradictions between answers.
- Reopen an earlier branch when new information invalidates it.
- Distinguish a user decision from a temporary assumption.
- Recommend the smallest approach that can validate the idea.
- Match depth to risk. A reversible local choice needs less grilling than a public
  API, data migration, security boundary, or expensive commitment.

Relentless means no material branch stays silently assumed. It does not mean hostile,
repetitive, or needlessly exhaustive. Respect `stop`, `pause`, `good enough`, or a
request to narrow the interview.

## Completion

The frontier is empty when all material reachable decisions are settled, irrelevant,
or explicitly deferred with an owner and consequence. Then present:

1. Goal and users.
2. Agreed scope and non-goals.
3. Key decisions and reasons.
4. Constraints, risks, and validation expectations.
5. Deferred decisions and unresolved facts.
6. Recommended next step.

End with an explicit confirmation question: **“Vastaako tämä yhteistä ymmärrystämme?”**
Use the user's language for the summary and question.

Only after explicit confirmation of a multi-stage software change, load
`change-management-ohan` via the host to save the agreed summary and return a fresh-session
prompt for `to-spec-ohan`. Offer `orchestrate-ohan` as a user-invoked alternative
when delegation fits. For advice or a small fix keep the summary in chat. If an
independently acceptable second change is already obvious, offer a split; do not
run a separate decomposition exercise. Never start delivery without a request.
