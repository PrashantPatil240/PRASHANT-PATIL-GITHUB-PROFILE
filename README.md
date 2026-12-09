# PRASHANT-PATIL-GITHUB-PROFILE
PRASHANT-PATIL-GITHUB-PROFILE
<div align="center">

<!-- Animated Header Banner -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0A1120,50:1E293B,100:00D2FF&height=220&section=header&text=Anand%20Kumar%20Singh&fontSize=52&fontColor=FFFFFF&fontAlignY=38&desc=Senior%20DevSecOps%20Engineer%20%7C%20Cloud%20Solutions%20Architect&descSize=20&descAlignY=60&animation=twinkling&font=Outfit" width="100%" alt="Prashant Sheshrao Patil Header" />

<!-- Dual Animated Typing SVGs -->
<a href="https://git.io/typing-svg">
  <img src="https://readme-typing-svg.demolab.com?font=Space+Grotesk&weight=700&size=24&duration=3000&pause=1000&color=00D2FF&center=true&vCenter=true&width=850&lines=DevSecOps+Engineer+%7C+Cloud+Engineer+%7C+DevOps+Engineer;Azure+Infrastructure+%7C+FinOps+Architect;Cloud+Migration+%7C+Transformation+Architect" alt="Role Titles" />
</a>
<br/>
<a href="https://git.io/typing-svg">
  <img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=500&size=16&duration=3200&pause=1000&color=A78BFA&center=true&vCenter=true&width=850&lines=Entra+ID+Zero-Trust+IAM+%7C+Management+Group+Governance;Multi-Subscription+Landing+Zones+%7C+Terraform+IaC+%7C+FinOps" alt="Architectural Focus" />
</a>

<br/><br/>

<!-- Executive Impact & Contact Badges -->
<p>
  <a href="mailto:prashantpatil879866@gmail.com"><img src="https://img.shields.io/badge/Email-prashantpatil879866%40gmail.com-00D2FF?style=for-the-badge&logo=gmail&logoColor=white" alt="Email" /></a>
  <a href="https://www.linkedin.com/in/prashant-patil-998877406/"><img src="https://img.shields.io/badge/LinkedIn-Prashant_Patil-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn" /></a>
  <img src="https://komarev.com/ghpvc/?username=prashantpatil879866-source&color=A78BFA&style=for-the-badge&label=PROFILE+VIEWS" alt="Profile Views" />
</p>

<!-- Quick Navigation -->
<p>
  <a href="#featured-enterprise-repositories--architecture-projects"><b>Featured Repos</b></a> •
  <a href="#executive-summary--architectural-pillars"><b>Architectural Pillars</b></a> •
  <a href="#1-identity-authentication--authorization-entra-id"><b>Entra ID & IAM</b></a> •
  <a href="#2-azure-governance--management-group-hierarchy"><b>Governance Hierarchy</b></a> •
  <a href="#3-finops-cost-metering--environment-isolation"><b>FinOps & Isolation</b></a> •
  <a href="#toolchain--live-github-stats"><b>Tech Stack & Stats</b></a>
</p>

</div>

<img src="https://capsule-render.vercel.app/api?type=rect&color=0:0A1120,50:00D2FF,100:A78BFA&height=3&section=header" width="100%" />

## Featured Enterprise Repositories & Architecture Projects

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <h3>1. <a href="https://github.com/prashantpatil879866-source/azure-landing-zone-governance">azure-landing-zone-governance</a></h3>
      <p><b>Infrastructure & Landing Zone (Terraform)</b></p>
      <p>Modular IaC implementing Tenant Root Group, Child Management Groups (HR, Sales, Recruitment), isolated Subscriptions (<code>dev</code>, <code>qa</code>, <code>uat</code>, <code>prod</code>), and Resource Group RBAC.</p>
    </td>
    <td width="50%" valign="top">
      <h3>2. <a href="https://github.com/prashantpatil879866-source/azure-devsecops-cicd-pipelines">azure-devsecops-cicd-pipelines</a></h3>
      <p><b>DevSecOps & CI/CD Pipelines (GitHub Actions)</b></p>
      <p>Reusable multi-stage YAML pipelines enforcing <code>validate</code>, <code>security-scan</code> (Checkov/TFSec), <code>cost-estimation</code>, <code>apply</code>, and scheduled <code>drift-detection</code>.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>3. <a href="https://github.com/prashantpatil879866-source/azure-cloud-migration-blueprint">azure-cloud-migration-blueprint</a></h3>
      <p><b>Cloud Migration & Transformation Blueprint</b></p>
      <p>Enterprise 6R decision matrix, wave planning (<code>dev</code> -> <code>qa</code> -> <code>uat</code> -> <code>prod</code>), pre/during/post-migration checklists, and cutover runbooks.</p>
    </td>
    <td width="50%" valign="top">
      <h3>4. <a href="https://github.com/prashantpatil879866-source/azure-finops-iam-automation">azure-finops-iam-automation</a></h3>
      <p><b>FinOps, IAM & Governance Automation</b></p>
      <p>Production-ready PowerShell & Python runbooks for Entra ID RBAC auditing, Resource Group cost metering, and Azure Policy compliance.</p>
    </td>
  </tr>
</table>

<img src="https://capsule-render.vercel.app/api?type=rect&color=0:0A1120,50:00D2FF,100:A78BFA&height=3&section=header" width="100%" />

## Executive Summary & Architectural Pillars

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <h4>Zero-Trust Identity & Access (Entra ID)</h4>
      <p>Strict separation of <b>Authentication</b> (Entra ID Tenant, Username/Password/OTP, Token issuance) and <b>Authorization</b> (RBAC scoped to Management Groups, Subscriptions, and Resource Groups).</p>
    </td>
    <td width="50%" valign="top">
      <h4>Enterprise Governance Hierarchy</h4>
      <p>Top-level <b>Tenant Root Group</b> organizing Child Management Groups (HR, Sales, Recruitment) to enforce unified security, compliance, and policy inheritance.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h4>Multi-Environment Isolation</h4>
      <p>Dedicated Subscriptions (<code>Rangoli</code>, <code>Sales</code>, <code>Ads</code>, <code>Recruitment</code>) segmented across <code>dev</code>, <code>qa</code>, <code>uat</code>, and <code>prod</code> blast-radius boundaries.</p>
    </td>
    <td width="50%" valign="top">
      <h4>FinOps & Cost Metering</h4>
      <p>Resource Group-level metering, free-tier/budget threshold tracking, and automated governance policies to prevent runaway cloud spend.</p>
    </td>
  </tr>
</table>

<img src="https://capsule-render.vercel.app/api?type=rect&color=0:0A1120,50:00D2FF,100:A78BFA&height=3&section=header" width="100%" />

## 1. Identity, Authentication & Authorization (Entra ID)

When a new Azure account is provisioned, three core pillars are initialized: **Entra ID (Tenant ID)**, the **initial user identity**, and the **Tenant Root Group**. Access is governed by two distinct gates:
- **Authentication:** Verifying identity via `portal.azure.com` using Username, Password/OTP, and Token issuance.
- **Authorization:** Determining which specific Management Group, Subscription, or Resource Group the authenticated identity can access via RBAC.

```mermaid
sequenceDiagram
    participant User as Cloud Engineer / User
    participant Entra as Entra ID (Tenant ID)
    participant Portal as portal.azure.com
    participant RBAC as Azure RBAC Gate

    User->>Portal: Navigate to portal.azure.com
    Portal->>Entra: Redirect for Authentication
    User->>Entra: Submit Username + Password / OTP
    Entra-->>User: Issue Auth Token (Authentication Complete)
    User->>RBAC: Request Access to Subscription / Resource Group
    RBAC-->>User: Grant or Deny Scope (Authorization)
```

---

## 2. Azure Governance & Management Group Hierarchy

Management Groups act as top-level containers to group multiple Subscriptions under unified security, cost, and governance compliance policies.

```mermaid
graph TD
    A["Entra ID (Tenant ID)"] --> B["MG: Tenant Root Group"]
    B --> C["HR Management Group"]
    B --> D["Sales Management Group"]
    C --> E["Recruitment HR Team (Child MG)"]
    C --> F["Rangoli Subscription"]
    E --> G["Recruitment Sub"]
    D --> H["Sales Subscription"]
    D --> I["Ads Subscription"]
    F --> J["Resource Group (HR)"]
    G --> K["Resource Group (Recruitment)"]
    H --> L["Resource Group (Sales)"]
    I --> M["Resource Group (Ads)"]
```

---

## 3. FinOps Cost Metering & Environment Isolation

| Governance Layer | Purpose | Implementation Standard |
| :--- | :--- | :--- |
| **Management Group** | Top-level policy & compliance container | `Tenant Root Group` -> `HR` / `Sales` / `Recruitment` |
| **Subscription** | Billing, quota & environment boundary | Isolated `dev`, `qa`, `uat`, `prod` subscriptions |
| **Resource Group** | Logical lifecycle & cost metering unit | Tagged workloads with budget/free-tier unit alerts |
| **Entra ID & RBAC** | Least-privilege identity & access control | Token-based auth + scoped RBAC role assignments |

---

<img src="https://capsule-render.vercel.app/api?type=rect&color=0:0A1120,50:00D2FF,100:A78BFA&height=3&section=header" width="100%" />

## Toolchain & Live GitHub Stats

| Domain | Technologies & Platforms |
| :--- | :--- |
| **Cloud & Identity** | ![Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?style=flat-square&logo=microsoftazure&logoColor=white) ![Entra ID](https://img.shields.io/badge/Microsoft_Entra_ID-00A4EF?style=flat-square&logo=microsoft&logoColor=white) |
| **IaC & Automation** | ![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=flat-square&logo=terraform&logoColor=white) ![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=flat-square&logo=powershell&logoColor=white) ![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white) |
| **DevSecOps & CI/CD** | ![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=flat-square&logo=githubactions&logoColor=white) ![Checkov](https://img.shields.io/badge/Checkov-FF6B6B?style=flat-square) |

<div align="center">

<img src="https://github-profile-trophy.vercel.app/?username=prashantpatil879866-source&theme=tokyonight&no-frame=true&no-bg=true&row=1&column=6" alt="GitHub Trophies" />

<br/>

<img src="https://github-readme-stats.vercel.app/api?username=prashantpatil879866-source&show_icons=true&theme=tokyonight&bg_color=0A1120&hide_border=true" height="170" alt="GitHub Stats" />
<img src="https://github-readme-stats.vercel.app/api/top-langs/?username=prashantpatil879866-source&layout=compact&theme=tokyonight&bg_color=0A1120&hide_border=true" height="170" alt="Top Languages" />

<br/>

<img src="https://github-readme-streak-stats.herokuapp.com/?user=prashantpatil879866-source&theme=tokyonight&background=0A1120&hide_border=true" alt="GitHub Streak" />

<br/>

<img src="https://github-readme-activity-graph.vercel.app/graph?username=prashantpatil879866-source&theme=tokyo-night&bg_color=0A1120&hide_border=true" width="95%" alt="Activity Graph" />

<!-- Waving Footer -->
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:00D2FF,50:1E293B,100:0A1120&height=120&section=footer" width="100%" alt="Footer" />

</div>
