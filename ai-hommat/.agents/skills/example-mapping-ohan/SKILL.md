---
name: example-mapping-ohan
description: Use Example Mapping to explore a story, clarify business rules through concrete BDD scenarios, find boundary cases or identify questions blocking acceptance examples.
---

# Example mapping

1. Start with one story: actor, goal and value. Use a user account, existing
   behavior, proposal or specification directly. If a current-state analysis
   exists, retain its behavior references. State whether the map describes
   current behavior, desired behavior or both.
2. Extract one business rule per decision in the participants' language.
   Cite the basis for each rule and example. Keep implemented behavior,
   documented expectations, actual use and intended outcomes distinct.
   Label invented examples hypothetical and inferred rules provisional.
   Record who confirmed a decision and its scope.
3. Illustrate each rule with a concrete case. Vary one decisive fact to find
   a counterexample, boundary or exception. Include failure and recovery when
   they change the outcome. Split rules that explain different decisions.
   For BDD, write **Given** a specific starting state, **When** one event
   occurs, **Then** an observable result follows. Separate actual and expected
   results. Turn an unknown result into a question; keep it out of agreed
   acceptance scenarios.
4. Attach each unresolved question to the affected rule or case. Check available
   evidence first. In an interview ask one neutral question at a time, starting
   with a real incident: “What happened the last time a request arrived at
   the deadline?” Then ask “What outcome would meet your needs in that case?”
   Explore exceptions before offering candidate answers. Preserve disagreements
   and identify who can settle them. For asynchronous use, return unanswered
   questions grouped by respondent.
5. Return the map in chat unless asked to save it. Prefer the project's format;
    otherwise use [EXAMPLE-MAPPING.md](EXAMPLE-MAPPING.md) in the project's language. Check that every
   rule has an example or a named gap, every example traces to a rule and
   each unresolved decision identifies the scenarios it blocks. Highlight
   confirmed scenarios available for specification separately from open work.
   Stop before creating tickets, executable tests or implementation.
