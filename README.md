<div align="center">

<!-- Animated Hero (self-hosted SVG) -->
<img src="assets/hero.svg" width="100%" alt="Prashant Patil - Cloud, DevOps and DevSecOps Engineer" />

<!-- Dual Animated Typing SVGs -->
<a href="https://github.com/PrashantPatil240">
  <img src="https://readme-typing-svg.demolab.com?font=Space+Grotesk&weight=700&size=24&duration=3000&pause=1000&color=00D2FF&center=true&vCenter=true&width=850&lines=Cloud+Engineer+%7C+DevOps+Engineer+%7C+DevSecOps+Engineer;Azure+Infrastructure+%26+Governance+Architect;FinOps+%7C+Cloud+Migration+%7C+IaC+Automation" alt="Role Titles" />
</a>
<br/>
<a href="https://github.com/PrashantPatil240">
  <img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=500&size=16&duration=3200&pause=1000&color=A78BFA&center=true&vCenter=true&width=850&lines=Entra+ID+Zero-Trust+IAM+%7C+Management+Group+Governance;Multi-Subscription+Landing+Zones+%7C+Terraform+IaC+%7C+FinOps;dev+%E2%86%92+qa+%E2%86%92+uat+%E2%86%92+prod+blast-radius+isolation" alt="Architectural Focus" />
</a>

<br/><br/>

<!-- Impact badges (all derived from the architecture shown below) -->
<p>
  <img src="https://img.shields.io/badge/Environments-dev%20%7C%20qa%20%7C%20uat%20%7C%20prod-00D2FF?style=for-the-badge&labelColor=0A1120" alt="Environments" />
  <img src="https://img.shields.io/badge/Subscriptions-4%20isolated-A78BFA?style=for-the-badge&labelColor=0A1120" alt="Subscriptions" />
  <img src="https://img.shields.io/badge/IaC-100%25%20Terraform-7B42BC?style=for-the-badge&labelColor=0A1120&logo=terraform&logoColor=white" alt="IaC" />
  <img src="https://img.shields.io/badge/Identity-Entra%20ID%20%2B%20RBAC-0078D4?style=for-the-badge&labelColor=0A1120&logo=microsoftazure&logoColor=white" alt="Identity" />
</p>

<!-- Contact & Views -->
<p>
  <a href="mailto:prashantpatil879866@gmail.com"><img src="https://img.shields.io/badge/Email-prashantpatil879866%40gmail.com-00D2FF?style=for-the-badge&logo=gmail&logoColor=white" alt="Email" /></a>
  <a href="https://www.linkedin.com/in/prashant-patil-998877406/"><img src="https://img.shields.io/badge/LinkedIn-Prashant_Patil-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn" /></a>
  <img src="https://komarev.com/ghpvc/?username=PrashantPatil240&color=A78BFA&style=for-the-badge&label=PROFILE+VIEWS" alt="Profile Views" />
</p>

<!-- Quick Navigation -->
<p>
  <a href="#about-me"><b>About</b></a> •
  <a href="#featured-enterprise-repositories--architecture-projects"><b>Featured Repos</b></a> •
  <a href="#executive-summary--architectural-pillars"><b>Pillars</b></a> •
  <a href="#1-identity-authentication--authorization-entra-id"><b>Entra ID</b></a> •
  <a href="#2-azure-governance--management-group-hierarchy"><b>Governance</b></a> •
  <a href="#3-finops-cost-metering--environment-isolation"><b>FinOps</b></a> •
  <a href="#4-environment-promotion--devsecops-pipeline"><b>CI/CD</b></a> •
  <a href="#5-cloud-migration-approach"><b>Migration</b></a> •
  <a href="#toolchain--live-github-stats"><b>Stack & Stats</b></a>
</p>

</div>

<img src="assets/divider.svg" width="100%" alt="" />

## About Me

<table width="100%">
  <tr>
    <td width="55%" valign="top">

```yaml
name: Prashant Patil
roles:
  - Cloud Engineer
  - DevOps Engineer
  - DevSecOps Engineer
platform: Microsoft Azure
identity: Entra ID + RBAC
iac: Terraform
ci_cd: GitHub Actions
principles:
  - least privilege
  - everything as code
  - environment isolation
  - cost visible from day one
```

</td>
    <td width="45%" valign="top">
      <h4>🎯 What I build</h4>
      <ul>
        <li>Landing zones with Management Group governance</li>
        <li>Secure pipelines with scan, cost and drift gates</li>
        <li>Migration waves from <code>dev</code> to <code>prod</code></li>
        <li>FinOps and IAM audit automation</li>
      </ul>
      <h4>📫 Reach me</h4>
      <p><a href="mailto:prashantpatil879866@gmail.com">Email</a> • <a href="https://www.linkedin.com/in/prashant-patil-998877406/">LinkedIn</a></p>
    </td>
  </tr>
</table>

<p align="center">
  <img src="https://skillicons.dev/icons?i=azure,terraform,githubactions,git,github,python,bash,powershell&theme=dark&perline=8" alt="Skills" />
</p>

<img src="assets/divider.svg" width="100%" alt="" />

## Featured Enterprise Repositories & Architecture Projects

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <h3>1. <a href="https://github.com/PrashantPatil240/azure-landing-zone-governance">azure-landing-zone-governance</a></h3>
      <p><b>Infrastructure & Landing Zone (Terraform)</b></p>
      <p>Modular IaC for the Tenant Root Group, child Management Groups (HR, Sales, Recruitment), isolated subscriptions per <code>dev</code> / <code>qa</code> / <code>uat</code> / <code>prod</code>, and Resource Group RBAC with budgets.</p>
    </td>
    <td width="50%" valign="top">
      <h3>2. <a href="https://github.com/PrashantPatil240/azure-devsecops-cicd-pipelines">azure-devsecops-cicd-pipelines</a></h3>
      <p><b>DevSecOps & CI/CD (GitHub Actions)</b></p>
      <p>Reusable multi-stage workflows: <code>validate</code>, <code>security-scan</code> (Checkov / tfsec), <code>cost-estimation</code>, <code>apply</code> and scheduled <code>drift-detection</code>.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>3. <a href="https://github.com/PrashantPatil240/azure-cloud-migration-blueprint">azure-cloud-migration-blueprint</a></h3>
      <p><b>Migration & Transformation Blueprint</b></p>
      <p>6R decision matrix, wave planning (<code>dev</code> → <code>qa</code> → <code>uat</code> → <code>prod</code>), pre / during / post-migration checklists, cutover runbook and validation script.</p>
    </td>
    <td width="50%" valign="top">
      <h3>4. <a href="https://github.com/PrashantPatil240/azure-finops-iam-automation">azure-finops-iam-automation</a></h3>
      <p><b>FinOps, IAM & Governance Automation</b></p>
      <p>PowerShell and Python runbooks for Entra ID RBAC auditing, Resource Group cost metering, budget thresholds and an Azure Policy for mandatory tags.</p>
    </td>
  </tr>
</table>

<img src="assets/divider.svg" width="100%" alt="" />

## Executive Summary & Architectural Pillars

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <h4>🔐 Zero-Trust Identity & Access (Entra ID)</h4>
      <p>Strict separation of <b>Authentication</b> (Entra ID tenant, username / password / OTP, token issuance) and <b>Authorization</b> (RBAC scoped to Management Groups, Subscriptions and Resource Groups).</p>
    </td>
    <td width="50%" valign="top">
      <h4>🏛️ Enterprise Governance Hierarchy</h4>
      <p>A top-level <b>Tenant Root Group</b> organising child Management Groups (HR, Sales, Recruitment) to enforce unified security, compliance and policy inheritance.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h4>🧱 Multi-Environment Isolation</h4>
      <p>Dedicated subscriptions (<code>Rangoli</code>, <code>Sales</code>, <code>Ads</code>, <code>Recruitment</code>) segmented across <code>dev</code>, <code>qa</code>, <code>uat</code> and <code>prod</code> blast-radius boundaries.</p>
    </td>
    <td width="50%" valign="top">
      <h4>💰 FinOps & Cost Metering</h4>
      <p>Resource Group-level metering, free-tier / budget threshold tracking and automated governance policies to prevent runaway cloud spend.</p>
    </td>
  </tr>
</table>

### How everything fits together

```mermaid
flowchart LR
    ID["Entra ID + RBAC"] --> GOV["Management Groups"]
    GOV --> SUB["Subscriptions: dev / qa / uat / prod"]
    SUB --> RG["Resource Groups"]
    TF["Terraform modules"] --> GOV
    TF --> RG
    CI["GitHub Actions: validate, scan, cost, apply"] --> TF
    RG --> FIN["Budgets and cost metering"]
    FIN --> AUD["Audit scripts and Azure Policy"]
    AUD -. "feedback" .-> CI
```

<img src="assets/divider.svg" width="100%" alt="" />

## 1. Identity, Authentication & Authorization (Entra ID)

A new Azure account initialises three core building blocks: the **Entra ID tenant (Tenant ID)**, the **initial user identity** and the **Tenant Root Group**. Access is governed by two distinct gates:

- **Authentication:** verify who you are at `portal.azure.com` with username, password / OTP and token issuance.
- **Authorization:** decide which Management Group, Subscription or Resource Group the identity may touch, through RBAC.

```mermaid
sequenceDiagram
    participant User as Cloud Engineer
    participant Portal as portal.azure.com
    participant Entra as Entra ID (Tenant)
    participant RBAC as Azure RBAC

    User->>Portal: Open portal
    Portal->>Entra: Redirect for authentication
    User->>Entra: Username + Password / OTP
    Entra-->>User: Issue token (Authentication complete)
    User->>RBAC: Request access to Subscription / Resource Group
    RBAC-->>User: Allow or deny by role assignment (Authorization)
```

| Gate | Question answered | Mechanism |
| :--- | :--- | :--- |
| **Authentication** | Who are you? | Entra ID tenant, password / OTP, token |
| **Authorization** | What can you do, and where? | RBAC role assignment at MG / Subscription / RG scope |

<img src="assets/divider.svg" width="100%" alt="" />

## 2. Azure Governance & Management Group Hierarchy

Management Groups are the top-level containers that group multiple subscriptions under unified security, cost and compliance policy.

```mermaid
graph TD
    A["Entra ID (Tenant ID)"] --> B["Tenant Root Group"]
    B --> C["HR Management Group"]
    B --> D["Sales Management Group"]
    C --> E["Recruitment HR Team (child MG)"]
    C --> F["Rangoli Subscription"]
    E --> G["Recruitment Subscription"]
    D --> H["Sales Subscription"]
    D --> I["Ads Subscription"]
    F --> J["Resource Group - HR"]
    G --> K["Resource Group - Recruitment"]
    H --> L["Resource Group - Sales"]
    I --> M["Resource Group - Ads"]
```

**Design standards**

- [x] Policy and RBAC are assigned as high as sensible and **inherited** downwards.
- [x] One subscription per business workload; billing, quota and blast radius stay separate.
- [x] Resource Groups are the lifecycle and cost-metering unit.
- [x] Everything above the Resource Group is created by Terraform, never by hand.

<img src="assets/divider.svg" width="100%" alt="" />

## 3. FinOps Cost Metering & Environment Isolation

| Governance Layer | Purpose | Implementation Standard |
| :--- | :--- | :--- |
| **Management Group** | Top-level policy & compliance container | `Tenant Root Group` → `HR` / `Sales` / `Recruitment` |
| **Subscription** | Billing, quota & environment boundary | Isolated `dev`, `qa`, `uat`, `prod` subscriptions |
| **Resource Group** | Logical lifecycle & cost-metering unit | Tagged workloads with budget / free-tier alerts |
| **Entra ID & RBAC** | Least-privilege identity & access | Token-based auth + scoped role assignments |

```mermaid
flowchart LR
    RG["Resource Group (tagged)"] --> M["Cost metering"]
    M --> B{"Budget threshold?"}
    B -- "below" --> OK["Keep monitoring"]
    B -- "80% forecast" --> W["Alert owner"]
    B -- "100% actual" --> A["Escalate + review"]
```

**FinOps checklist**

- [x] Mandatory tags: `environment`, `owner`, `cost-center`
- [x] Budget per Resource Group with e-mail alerts
- [x] Free-tier / threshold tracking per subscription
- [x] Automated Policy compliance audit (see repo 4)

<img src="assets/divider.svg" width="100%" alt="" />

## 4. Environment Promotion & DevSecOps Pipeline

Every change travels the same road. Nothing reaches `prod` without passing the earlier environments and the security gates.

```mermaid
flowchart LR
    PR["Pull request"] --> V["validate"]
    V --> S["security-scan"]
    S --> C["cost-estimation"]
    C --> D["apply: dev"]
    D --> Q["apply: qa"]
    Q --> U["apply: uat"]
    U --> P["apply: prod (manual approval)"]
    P --> DR["scheduled drift-detection"]
```

| Stage | Tooling | Gate |
| :--- | :--- | :--- |
| validate | `terraform fmt`, `terraform validate` | Must pass |
| security-scan | Checkov, tfsec | No high / critical findings |
| cost-estimation | Infracost | Reported on every PR |
| apply | Terraform, OIDC to Azure | Approval required for `prod` |
| drift-detection | `terraform plan -detailed-exitcode` | Opens an issue on drift |

Implemented in [azure-devsecops-cicd-pipelines](https://github.com/PrashantPatil240/azure-devsecops-cicd-pipelines).

<img src="assets/divider.svg" width="100%" alt="" />

## 5. Cloud Migration Approach

Workloads move environment by environment, so mistakes are found in `dev` and not in `prod`.

```mermaid
flowchart TD
    A["Discover and assess"] --> B["6R decision matrix"]
    B --> C["Wave plan"]
    C --> W1["Wave 1: dev"]
    W1 --> W2["Wave 2: qa"]
    W2 --> W3["Wave 3: uat"]
    W3 --> W4["Wave 4: prod cutover"]
    W4 --> V["Validate and hypercare"]
```

- **Pre-migration:** inventory, dependency map, landing zone ready, rollback plan agreed
- **During:** replicate, test, freeze window, cutover runbook
- **Post:** validation script, cost review, decommission source

Implemented in [azure-cloud-migration-blueprint](https://github.com/PrashantPatil240/azure-cloud-migration-blueprint).

<img src="assets/divider.svg" width="100%" alt="" />

## Toolchain & Live GitHub Stats

| Domain | Technologies & Platforms |
| :--- | :--- |
| **Cloud & Identity** | ![Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?style=flat-square&logo=microsoftazure&logoColor=white) ![Entra ID](https://img.shields.io/badge/Microsoft_Entra_ID-00A4EF?style=flat-square&logo=microsoft&logoColor=white) ![Azure Policy](https://img.shields.io/badge/Azure_Policy-0078D4?style=flat-square&logo=microsoftazure&logoColor=white) |
| **IaC & Automation** | ![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=flat-square&logo=terraform&logoColor=white) ![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=flat-square&logo=powershell&logoColor=white) ![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white) ![Bash](https://img.shields.io/badge/Bash-4EAA25?style=flat-square&logo=gnubash&logoColor=white) |
| **DevSecOps & CI/CD** | ![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=flat-square&logo=githubactions&logoColor=white) ![Checkov](https://img.shields.io/badge/Checkov-FF6B6B?style=flat-square) ![tfsec](https://img.shields.io/badge/tfsec-1F8ACB?style=flat-square) ![Infracost](https://img.shields.io/badge/Infracost-FF7F50?style=flat-square) |
| **Version Control** | ![Git](https://img.shields.io/badge/Git-F05032?style=flat-square&logo=git&logoColor=white) ![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white) |

<div align="center">

<img src="https://github-profile-trophy.vercel.app/?username=PrashantPatil240&theme=tokyonight&no-frame=true&no-bg=true&row=1&column=6" alt="GitHub Trophies" />

<br/>

<img src="https://github-readme-stats.vercel.app/api?username=PrashantPatil240&show_icons=true&theme=tokyonight&bg_color=0A1120&hide_border=true" height="170" alt="GitHub Stats" />
<img src="https://github-readme-stats.vercel.app/api/top-langs/?username=PrashantPatil240&layout=compact&theme=tokyonight&bg_color=0A1120&hide_border=true" height="170" alt="Top Languages" />

<br/>

<img src="https://streak-stats.demolab.com/?user=PrashantPatil240&theme=tokyonight&background=0A1120&hide_border=true" alt="GitHub Streak" />

<br/>

<img src="https://github-readme-activity-graph.vercel.app/graph?username=PrashantPatil240&theme=tokyo-night&bg_color=0A1120&hide_border=true" width="95%" alt="Activity Graph" />

<br/>


### 🐍 Contribution Snake

<img src="https://raw.githubusercontent.com/PrashantPatil240/PrashantPatil240/output/github-snake-dark.svg" width="95%" alt="Contribution snake animation" />

<br/>

<img src="assets/divider.svg" width="100%" alt="" />

### 🤝 Let's Connect

<a href="mailto:prashantpatil879866@gmail.com"><img src="https://img.shields.io/badge/Hire%20me%20for-Azure%20%2B%20DevSecOps-00D2FF?style=for-the-badge&labelColor=0A1120" alt="Hire me" /></a>
<a href="https://www.linkedin.com/in/prashant-patil-998877406/"><img src="https://img.shields.io/badge/Connect%20on-LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn" /></a>

<br/>

<sub>If something here helped you, a ⭐ on the repos means a lot.</sub>

<br/>

<!-- Waving Footer -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:00D2FF,50:1E293B,100:0A1120&height=120&section=footer" width="100%" alt="Footer" />

</div>
