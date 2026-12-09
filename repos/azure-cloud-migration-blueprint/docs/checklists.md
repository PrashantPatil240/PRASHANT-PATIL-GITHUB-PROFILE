# Migration Checklists

## Pre-migration

- [ ] Workload inventory complete, owner named for each item
- [ ] Dependency map reviewed (upstream, downstream, external)
- [ ] 6R strategy approved for each workload
- [ ] Target subscription, Resource Group and tags defined
- [ ] RBAC roles assigned at Resource Group scope, least privilege
- [ ] Budget and alerts configured for the target Resource Group
- [ ] Network connectivity and DNS plan agreed
- [ ] Backup taken and restore tested on the source
- [ ] Rollback plan written and approved
- [ ] Cutover window and communication plan agreed with stakeholders

## During migration

- [ ] Change freeze on source confirmed
- [ ] Final data sync completed and timestamp recorded
- [ ] Workload started in target, health checks green
- [ ] DNS or traffic switched as per the cutover runbook
- [ ] `scripts/validate_migration.py` executed, output saved
- [ ] Go / no-go decision recorded at each checkpoint

## Post-migration

- [ ] Validation script passes for 24 hours
- [ ] Application owner sign-off received
- [ ] Monitoring and alerts verified in the target
- [ ] Cost for the first week reviewed against the budget
- [ ] Source workload kept read-only for the agreed retention period
- [ ] Source decommissioned and inventory updated
- [ ] Lessons learned captured for the next wave
