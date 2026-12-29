---
name: reverse-spec-ohan
description: Reconstruct current behavior from code, tests and documentation when mapping an existing workflow, tracing hidden business rules or checking gaps between implementation, actual use and intent.
---

# Reverse specification

1. Bound the investigation to a user goal, actors, version, environment and
   relevant configuration. Start from the supplied case or entry point. Reuse
   existing maps and terminology when available. Record unavailable sources.
2. Trace the trigger through decisions to observable outcomes, including
   permissions, state changes, external effects, errors and recovery where
   relevant. Check reachable branches against tests and safe observations.
   Record what was read, simulated or actually run. Stay within authorized
   access and redact sensitive examples.
3. For each behavior compare four independent claims. Cite a precise source
   per claim (path and symbol, test and result, document section, dated
   observation or attributed account). Mark inference and its basis explicitly;
   leave unsupported claims unknown.
   - **Implemented:** what reachable code or a specific run supports. A test
     assertion alone describes an expectation.
   - **Documented:** what the applicable instructions or contract say.
   - **Used:** what people actually do, including workarounds. Distinguish
     reported practice from observed use and preserve the sample's limits.
   - **Intended:** what an accountable person or decision establishes for
     this version. Label proposed changes separately.
4. Preserve conflicting evidence side by side. Check version and role differences
   first. For remaining gaps identify the smallest check or neutral interview
   question and who can answer. Ask about practice before revealing the inferred
   rule: “Walk me through the last time this happened. What happened next?”
   Ask separately: “What outcome was expected, and who decides that?”
5. Return the scoped account in chat unless persistence is requested. Follow
   the project's format or use [CURRENT-STATE.md](CURRENT-STATE.md) as a
    fallback. Use the project's language. Give each behavior a stable reference usable in example mapping.
   Finish when every scoped outcome has evidence or an explicit gap and each
   consequential discrepancy has a follow-up. Leave changes and approval to
   a separate request.
