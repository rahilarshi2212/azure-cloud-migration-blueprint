# Azure Cloud Migration Blueprint

<div align="center">

![Azure Migration](https://img.shields.io/badge/Azure-Migration%20Blueprint-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Workloads](https://img.shields.io/badge/Source-VMware%20%7C%20Hyper--V%20%7C%20IIS%20%7C%20Linux-00D2FF?style=for-the-badge&labelColor=0A1120)
![Automation](https://img.shields.io/badge/Validation-PowerShell%20%7C%20Bash-10B981?style=for-the-badge&labelColor=0A1120)
![License](https://img.shields.io/badge/License-MIT-A78BFA?style=for-the-badge&labelColor=0A1120)

</div>

Structured **Azure Cloud Migration Framework** translating enterprise IT infrastructure operations (VMware, Hyper-V, Windows Server / IIS, Linux / Nginx, Active Directory, DNS/DHCP) into repeatable, low-risk Azure migration waves.

---

## Migration Flow

```mermaid
flowchart LR
    Assess["Discovery & 6R Decision Matrix"] --> Wave0["Wave 0: Landing Zone"]
    Wave0 --> Wave1["Wave 1: Pilot & Non-Prod"]
    Wave1 --> Wave2["Wave 2: Prod Web / App (IIS & Nginx)"]
    Wave2 --> Wave3["Wave 3: Data, AD/DNS & Cutover"]
    Wave3 --> Verify["Post-Migration Validation & Hypercare"]
```

---

## Repository Structure

```text
azure-cloud-migration-blueprint/
├── docs/
│   ├── 01-decision-matrix.md
│   ├── 02-wave-planning.md
│   └── 03-migration-checklists.md
├── runbooks/
│   └── cutover-and-rollback-runbook.md
├── scripts/
│   ├── Test-PostMigrationValidation.ps1
│   ├── Test-PreMigrationReadiness.ps1
│   └── validate-linux-web.sh
├── .gitignore
├── LICENSE
└── README.md
```

---

## Quick-Start Commands

```powershell
# Pre-migration DNS & TCP port readiness test
pwsh scripts/Test-PreMigrationReadiness.ps1 -TargetHost "app.example.internal" -Ports 80,443,1433

# Post-migration HTTP/HTTPS smoke test
pwsh scripts/Test-PostMigrationValidation.ps1 -Urls "https://app.example.com" -ExpectedStatus 200
```

```bash
# Post-migration Linux Nginx validation
bash scripts/validate-linux-web.sh http://localhost
```

---

## Author

**Rahil Ansari** · Azure Cloud & DevOps Engineer  
[GitHub](https://github.com/rahilarshi2212) · [LinkedIn](https://www.linkedin.com/in/ansarirahil) · [rahilarshi@gmail.com](mailto:rahilarshi@gmail.com)
