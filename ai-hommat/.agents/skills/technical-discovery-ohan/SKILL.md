---
name: technical-discovery-ohan
description: Choose a maintainable technology stack, data store and deployment platform for a personal, team or customer project.
disable-model-invocation: true
---

# Technical discovery

Who will use, develop and maintain this solution, and where must it run?

1. Establish the use case, expected lifetime, budget, skills and operating constraints
   from available evidence. Separate hard requirements from preferences, including
   learning goals. For a solo tool, focus on setup, cost, updates and data recovery.
   For shared systems, check existing platforms, standards and support practices.
   Skip organizational questions unless they could affect this decision.
2. Use [the discovery prompts](DISCOVERY.md) selectively. Ask the user about
   unresolved priorities and trade-offs in small rounds, with a recommendation.
   For missing third-party facts offer to load via the host
   `to-questionnaire-ohan` per audience. Do not send anything. Reconcile
   conflicting replies before treating them as decisions.
3. Recommend a concrete stack at the requested depth. Consider language, runtime,
   framework, UI, storage and deployment together. Omit unnecessary layers. For a
   single choice keep the other constraints fixed. Compare the simplest viable
   option with a credible alternative where useful. Explain the deciding trade-off,
   recurring maintenance and cost. Name a condition that would change the advice
   and a small check to resolve the biggest uncertainty. Verify current prices and
   platform limits from primary sources or flag them as unknown.
4. Produce a reviewable proposal in the agreed language and destination, or
   chat if none. Reuse existing docs. Separate observations, requirements,
   recommendations, decisions and open questions. A short answer can suffice.
   Detail component boundaries, identity, integrations and ownership when relevant.
5. Test the proposal against a realistic failure, such as a lost device or a
   failed release. Consider handover only if maintainers might change.
   Name gaps and who can resolve them. Offer a scoped prompt to confirm the
   proposal or start `grill-me-ohan` for a separate change. Project ADRs,
   provisioning and implementation belong to that later work.
