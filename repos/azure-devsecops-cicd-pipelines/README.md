# azure-devsecops-cicd-pipelines

![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-reusable%20workflows-2088FF?style=flat-square&logo=githubactions&logoColor=white)
![Checkov](https://img.shields.io/badge/Security-Checkov%20%2B%20tfsec-FF6B6B?style=flat-square)
![OIDC](https://img.shields.io/badge/Auth-OIDC%20no%20secrets-0078D4?style=flat-square&logo=microsoftazure&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)

Reusable multi-stage GitHub Actions workflows for Terraform on Azure. Security and cost gates run before anything is applied, and drift is detected on a schedule.

## Pipeline

```mermaid
flowchart LR
    A["validate"] --> B["security-scan"]
    A --> C["cost-estimation"]
    B --> D["plan"]
    C --> D
    D --> E["apply (environment gate)"]
    F["schedule"] --> G["drift-detection"]
    G --> H{"exit code 2?"}
    H -- "yes" --> I["open GitHub issue"]
```

| Stage | What it does | Fails when |
| :--- | :--- | :--- |
| `validate` | `terraform fmt -check`, `init -backend=false`, `validate` | Formatting or syntax errors |
| `security-scan` | Checkov and tfsec | Any finding (set `soft_fail` to relax) |
| `cost-estimation` | Infracost breakdown | Infracost errors |
| `plan` | `terraform plan`, plan uploaded as artifact | Plan error |
| `apply` | Applies the saved plan | Needs approval on the GitHub Environment (use for `prod`) |
| `drift-detection` | `plan -detailed-exitcode` | Opens an issue if code is 2 |

## Layout

```text
.
├── .github/workflows/
│   ├── terraform-reusable.yml        # validate, scan, cost, plan, apply
│   └── drift-detection-reusable.yml  # scheduled drift check
├── examples/
│   └── caller-workflow.yml           # dev -> qa -> uat -> prod promotion
├── scripts/
│   └── setup-oidc.sh                 # Entra ID app + federated credential
├── .gitignore
├── LICENSE
└── README.md
```

## Quick start

```bash
# 1. Create a secretless identity per environment
./scripts/setup-oidc.sh <github-owner> <infra-repo> dev <subscription-id>

# 2. In the infra repo, add the printed values as secrets on the GitHub Environment
#    (Settings -> Environments -> dev). Add required reviewers on prod.

# 3. Copy the caller workflow
cp examples/caller-workflow.yml <infra-repo>/.github/workflows/infra.yml
```

Pairs with [azure-landing-zone-governance](https://github.com/PrashantPatil240/azure-landing-zone-governance).

Author: [Prashant Patil](https://github.com/PrashantPatil240)
