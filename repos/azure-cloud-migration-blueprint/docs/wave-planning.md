# Wave Planning

Workloads move one environment at a time. A wave only starts when the previous wave has met its exit criteria.

```mermaid
flowchart LR
    W0["Wave 0: landing zone ready"] --> W1["Wave 1: dev"]
    W1 --> W2["Wave 2: qa"]
    W2 --> W3["Wave 3: uat"]
    W3 --> W4["Wave 4: prod"]
```

| Wave | Scope | Purpose | Exit criteria |
| :--- | :--- | :--- | :--- |
| 0 | Management groups, subscriptions, RBAC, budgets | Foundation | Terraform applied, policies assigned |
| 1 | `dev` workloads | Prove the runbook, find surprises early | Smoke tests pass, no sev-1 findings |
| 2 | `qa` workloads | Functional and integration testing | Test suite green, performance baseline recorded |
| 3 | `uat` workloads | Business sign-off, rehearsal of the prod cutover | UAT sign-off, cutover rehearsed within the planned window |
| 4 | `prod` workloads | Production cutover | Validation script passes, hypercare started |

## Ordering inside a wave

1. Shared services and identity first
2. Data stores before the applications that use them
3. Low-risk applications before business-critical ones
4. Anything with external integrations last, so partners can be informed
