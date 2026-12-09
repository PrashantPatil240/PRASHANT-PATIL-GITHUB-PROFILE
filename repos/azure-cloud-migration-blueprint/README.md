# azure-cloud-migration-blueprint

![Framework](https://img.shields.io/badge/Framework-6R%20%2B%20wave%20planning-00D2FF?style=flat-square)
![Python](https://img.shields.io/badge/Python-3.9%2B-3776AB?style=flat-square&logo=python&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)

A practical blueprint for moving workloads to Azure: decision matrix, wave plan, checklists, a cutover runbook and a validation script.

## Approach

```mermaid
flowchart TD
    A["Assess and inventory"] --> B["6R decision matrix"]
    B --> C["Wave plan"]
    C --> W1["Wave 1: dev"]
    W1 --> W2["Wave 2: qa"]
    W2 --> W3["Wave 3: uat"]
    W3 --> W4["Wave 4: prod cutover"]
    W4 --> V["Validate and hypercare"]
    V --> D["Decommission source"]
```

## Repository layout

```text
.
├── docs/
│   ├── decision-matrix.md     # 6R strategies and scoring sheet
│   ├── wave-planning.md       # waves with exit criteria
│   └── checklists.md          # pre / during / post migration
├── runbooks/
│   └── cutover.md             # timed cutover and rollback
├── scripts/
│   ├── validate_migration.py  # DNS, TCP and HTTP checks
│   └── config.example.json
├── .gitignore
├── LICENSE
└── README.md
```

## Quick start

```bash
cp scripts/config.example.json config.json   # edit with your real endpoints (git-ignored)
python scripts/validate_migration.py --config config.json
```

Sample output:

```text
[PASS] web dns: resolved ['127.0.0.1', '::1']
[PASS] https reachable: connected
[PASS] web health: status 200, expected 200

3/3 checks passed
```

The target landing zone comes from [azure-landing-zone-governance](https://github.com/PrashantPatil240/azure-landing-zone-governance).

Author: [Prashant Patil](https://github.com/PrashantPatil240)
