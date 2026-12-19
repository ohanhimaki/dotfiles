# Questions to select by risk

Start with the choice the user actually faces. Stop when further answers would
not change the recommendation.

- **Runtime:** What can the maintainer debug and update? Is learning a new stack
  part of the goal? Does a required library or target device narrow the choice?
- **Interface:** Could a script, CLI or server-rendered page cover the workflow?
  Which interaction would justify a separate client?
- **Data:** Who writes concurrently? Must the data survive restarts, support
  offline use or be shared across instances? Where will backups be restored?
- **Hosting:** Does it need a server at all? Check local execution, existing
  infrastructure and managed hosting against availability and maintenance time.

Example: a solo developer knows Python and wants an offline reading log on one
laptop. Start with a Python CLI and SQLite. Test restoring a backup on a clean
machine. If multiple devices must write concurrently, revisit synchronization
and a shared service before changing databases.

## Additional questions for shared environments

| Area | Evidence to seek |
|---|---|
| Ownership | Who controls code, subscriptions, DNS, identities, data, bills and break-glass access after handover? |
| Skills | Which tools can the support team patch, monitor and restore without the supplier? |
| Boundaries | Workload, latency, availability, regions, classification, retention, integration failure modes? |
| Delivery | How does a new developer build, test, promote and roll back? Who approves production? |
| Security | How are access, secrets, dependencies, logs and allowed AI tools governed and revoked? |
| Operations | Who receives alerts, owns incidents and verifies restore against agreed recovery goals? |
| Exit | Can another team deploy from owned source, rotate access and operate from a runbook? |

Example: a small internal form needs one HTTP service. IT operates a managed web
platform but no cluster. Prefer the managed runtime if its network, identity and
recovery capabilities meet requirements. Validate private connectivity with IT
before committing. A platform choice is provisional until that test passes.
