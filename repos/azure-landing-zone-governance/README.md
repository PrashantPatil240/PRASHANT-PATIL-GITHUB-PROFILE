# azure-landing-zone-governance

![Terraform](https://img.shields.io/badge/Terraform-%E2%89%A5%201.5-7B42BC?style=flat-square&logo=terraform&logoColor=white)
![Azure](https://img.shields.io/badge/Azure-azurerm%20~%3E%203.100-0078D4?style=flat-square&logo=microsoftazure&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)
![Status](https://img.shields.io/badge/Status-reference%20implementation-00D2FF?style=flat-square)

Modular Terraform for an Azure landing zone: **Tenant Root Group → Management Groups → Subscriptions → Resource Groups**, with scoped RBAC and per-Resource-Group budgets, isolated across `dev`, `qa`, `uat` and `prod`.

## Architecture

```mermaid
graph TD
    T["Entra ID Tenant"] --> R["Tenant Root Group"]
    R --> HR["HR MG"]
    R --> S["Sales MG"]
    HR --> REC["Recruitment HR Team MG"]
    HR --> RAN["Rangoli Subscription"]
    REC --> RECSUB["Recruitment Subscription"]
    S --> SALES["Sales Subscription"]
    S --> ADS["Ads Subscription"]
    SALES --> RG["Resource Groups: rg-workload-env"]
    RG --> RBAC["Scoped RBAC + Budget"]
```

## Repository layout

```text
.
├── modules/
│   ├── management-groups/     # HR, Recruitment HR Team, Sales
│   └── resource-group-rbac/   # RG + role assignments + monthly budget
├── environments/
│   ├── global/                # tenant-wide: management group hierarchy (apply once)
│   ├── dev/
│   ├── qa/
│   ├── uat/
│   └── prod/                  # each: main.tf + terraform.tfvars.example
├── .gitignore
├── LICENSE
└── README.md
```

## Quick start

```bash
# 1. Management group hierarchy (once per tenant)
cd environments/global
cp terraform.tfvars.example terraform.tfvars      # fill in real ids, file is git-ignored
terraform init -backend-config=backend.hcl        # remote state in Azure Storage
terraform plan -out tfplan && terraform apply tfplan

# 2. An environment, for example dev
cd ../dev
cp terraform.tfvars.example terraform.tfvars
terraform init -backend-config=backend.hcl
terraform plan -out tfplan && terraform apply tfplan
```

`backend.hcl` example (git-ignored):

```hcl
resource_group_name  = "rg-tfstate"
storage_account_name = "sttfstateexample"
container_name       = "tfstate"
key                  = "dev.terraform.tfstate"
```

## Standards

- [x] State is remote; `.tfstate`, `.terraform/` and real `.tfvars` are never committed
- [x] One subscription per environment; blast radius stays inside it
- [x] RBAC is assigned at Resource Group scope with the least privileged role
- [x] Every Resource Group carries `environment`, `owner`, `cost-center` tags
- [x] Budget alerts at 80% forecast and 100% actual

## Related

[azure-devsecops-cicd-pipelines](https://github.com/PrashantPatil240/azure-devsecops-cicd-pipelines) runs this code through validate, scan, cost and apply stages. [azure-finops-iam-automation](https://github.com/PrashantPatil240/azure-finops-iam-automation) audits the result.

Author: [Prashant Patil](https://github.com/PrashantPatil240)
