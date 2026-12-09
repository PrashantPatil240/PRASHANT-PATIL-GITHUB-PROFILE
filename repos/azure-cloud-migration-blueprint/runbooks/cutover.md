# Cutover Runbook

Fill in the bracketed values per workload. Times are relative to **T0** (start of the cutover window).

```mermaid
sequenceDiagram
    participant PM as Migration Lead
    participant Ops as Cloud Engineer
    participant App as App Owner
    participant Biz as Business

    PM->>Biz: T-24h reminder, freeze confirmed
    PM->>Ops: T0 go
    Ops->>Ops: Freeze source, final sync
    Ops->>App: T+60m target ready, run validation
    App-->>PM: Validation result
    PM->>PM: Go / no-go
    alt go
        Ops->>Ops: Switch DNS or traffic
        PM->>Biz: Cutover complete, hypercare begins
    else no-go
        Ops->>Ops: Execute rollback
        PM->>Biz: Cutover postponed
    end
```

| Time | Step | Owner | Done |
| :--- | :--- | :--- | :---: |
| T-24h | Confirm freeze, communications sent | Migration Lead | [ ] |
| T-2h | Verify backups and rollback artifacts | Cloud Engineer | [ ] |
| T0 | Stop writes on source | App Owner | [ ] |
| T+15m | Final data sync, record timestamp | Cloud Engineer | [ ] |
| T+60m | Start workload in target | Cloud Engineer | [ ] |
| T+75m | Run `python scripts/validate_migration.py --config config.json` | Cloud Engineer | [ ] |
| T+90m | **Go / no-go** | Migration Lead | [ ] |
| T+100m | Switch DNS / traffic | Cloud Engineer | [ ] |
| T+120m | Smoke test by business users | App Owner | [ ] |
| T+4h | Declare complete, start hypercare | Migration Lead | [ ] |

## Rollback triggers

- Validation script reports any failed check that is not explicitly waived
- Data count mismatch between source and target
- Business smoke test failure on a critical journey

## Rollback steps

1. Stop traffic to the target
2. Revert DNS or traffic routing to the source
3. Re-enable writes on the source
4. Record the cause and reschedule
