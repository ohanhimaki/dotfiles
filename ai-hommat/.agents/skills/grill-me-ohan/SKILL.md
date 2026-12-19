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

- **Settled:** user has decided or explicitly accepted the recommendation.
- **Frontier:** material decisions whose prerequisites are settled and can be asked now.
- **Blocked:** depends on an unsettled decision or missing fact.
- **Irrelevant:** no longer matters because an earlier answer removed the branch.

Material decisions affect scope, users, behavior, architecture, data, security,
operations, validation, cost, or reversibility. Do not prolong the interview with
trivia that can be chosen safely during implementation.

When an existing artifact is the accepted baseline, treat it as settled. Grill only
requested deviations and decisions that a faithful adaptation cannot resolve.

## Work in rounds

For each round:

1. Recompute the tree from all answers so far.
2. Resolve discoverable facts before asking decisions that depend on them.
3. Ask the current frontier. Prefer 3–7 questions in one round. If the frontier is
   larger, group closely related decisions and state that more independent branches
   remain.
4. Give a concrete recommendation for every question and explain the important
   trade-off briefly.
5. Wait for the user's answers. Do not continue into dependent questions in the same
   round.

Number questions continuously across rounds. Word each question so **yes** accepts
the recommendation. Offer explicit alternatives when useful. The user may answer
compactly, for example `Q1 yes, Q2 option B, Q3 ...`.

Use this format:

```markdown
❓ **Q1 — <question title>**: <decision and necessary context>

➡️ **Recommendation:** <recommended answer and brief reason>. **Accept this?**

---

❓ **Q2 — <question title>**: <decision and necessary context>

➡️ **Recommendation:** <recommended answer and brief reason>. **Accept this?**
```

Do not hide a recommendation inside a neutral list. Do not ask several dependent
decisions as one question.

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
