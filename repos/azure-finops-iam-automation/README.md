# azure-finops-iam-automation

![PowerShell](https://img.shields.io/badge/PowerShell-7%2B-5391FE?style=flat-square&logo=powershell&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.9%2B-3776AB?style=flat-square&logo=python&logoColor=white)
![Azure Policy](https://img.shields.io/badge/Azure_Policy-custom-0078D4?style=flat-square&logo=microsoftazure&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)

Runbooks and policy for the two things that quietly go wrong in a cloud estate: **who has access** and **who is spending what**.

## What is inside

```mermaid
flowchart LR
    E["Entra ID + RBAC"] --> A["Get-RbacAudit.ps1"]
    A --> R1["CSV report with risk flags"]
    C["Resource Group cost"] --> B["Get-ResourceGroupCost.ps1"]
    C --> D["budget_check.py"]
    B --> R2["Budget status table"]
    D --> R2
    P["require-tags policy"] --> G["Every RG is meterable"]
```

| Tool | Purpose | Flags |
| :--- | :--- | :--- |
| `Get-RbacAudit.ps1` | Exports all role assignments | Owner / UAA at subscription scope or above, direct user assignments |
| `Get-ResourceGroupCost.ps1` | Month-to-date cost per Resource Group | Warning at 80% of budget, over budget at 100% (exit code 2) |
| `budget_check.py` | Offline budget check from a CSV export | Same thresholds, usable in a pipeline |
| `policies/require-tags.json` | Azure Policy: tags `environment`, `owner`, `cost-center` | Deny (or Audit) on Resource Groups |

## Repository layout

```text
.
├── scripts/
│   ├── powershell/
│   │   ├── Get-RbacAudit.ps1
│   │   └── Get-ResourceGroupCost.ps1
│   └── python/
│       ├── budget_check.py
│       ├── sample-costs.csv
│       └── sample-budgets.json
├── policies/
│   ├── require-tags.json
│   ├── require-tags.rules.json
│   └── require-tags.params.json
├── .gitignore
├── LICENSE
└── README.md
```

## Quick start

```bash
# Offline demo, no Azure needed
python scripts/python/budget_check.py \
  --costs scripts/python/sample-costs.csv \
  --budgets scripts/python/sample-budgets.json
```

```powershell
# Against a real tenant (Reader is enough)
Connect-AzAccount
./scripts/powershell/Get-RbacAudit.ps1 -OutputPath ./reports/rbac-audit.csv
./scripts/powershell/Get-ResourceGroupCost.ps1 -Budgets @{ "rg-sales-dev" = 50 }
```

Deploy the policy at Management Group scope:

```bash
az policy definition create --name require-rg-tags \
  --display-name "Require environment, owner and cost-center tags" \
  --rules policies/require-tags.rules.json \
  --params policies/require-tags.params.json \
  --mode All --management-group <management-group-id>
```

`require-tags.json` is the full definition (portal / ARM / Terraform); the `.rules.json` and `.params.json` files are the same policy split for the CLI.

Reports are written to `reports/`, which is git-ignored.

Works with the estate built by [azure-landing-zone-governance](https://github.com/PrashantPatil240/azure-landing-zone-governance).

Author: [Prashant Patil](https://github.com/PrashantPatil240)
