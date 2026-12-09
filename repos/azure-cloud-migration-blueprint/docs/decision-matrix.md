# 6R Decision Matrix

Score each workload from 1 (low) to 5 (high). Pick the strategy with the best fit; document exceptions.

| Strategy | Meaning | Choose when | Effort | Cloud benefit |
| :--- | :--- | :--- | :--- | :--- |
| **Rehost** | Lift and shift to IaaS VMs | Deadline driven, low app change appetite | Low | Low-Medium |
| **Replatform** | Lift, tinker and shift (managed DB, App Service) | Quick wins from managed services | Medium | Medium |
| **Refactor** | Re-architect cloud-native | Scaling or agility is the business driver | High | High |
| **Repurchase** | Move to SaaS | Commodity function (HR, CRM) | Medium | Medium-High |
| **Retire** | Switch off | No active users or duplicate system | Low | Saves cost |
| **Retain** | Leave on-premises for now | Compliance, latency or recent investment | None | None |

## Scoring sheet

| Workload | Business criticality | Tech debt | Dependencies | Data sensitivity | Chosen R | Target subscription |
| :--- | :---: | :---: | :---: | :---: | :--- | :--- |
| Example: HR portal | 3 | 2 | 2 | 4 | Replatform | Rangoli |
| Example: Sales CRM | 4 | 3 | 3 | 4 | Repurchase | Sales |
| Example: Ad reporting | 2 | 2 | 1 | 2 | Rehost | Ads |

## Rules of thumb

1. Anything with data sensitivity 4 or 5 needs an approved data-protection review before wave 3.
2. Dependencies score 4 or higher means migrate with its dependencies in the same wave.
3. If the strategy is Retire or Retain, record the owner who agreed.
