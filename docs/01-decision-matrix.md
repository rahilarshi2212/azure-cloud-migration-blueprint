# 01. Cloud Migration Decision Matrix (6R Strategy)

This matrix maps common on-premises workloads (VMware, Hyper-V, Windows Server / IIS, Linux / Nginx, SQL Server, Active Directory / DNS) to the optimal **Azure migration strategy**.

| Strategy | Workload Characteristics | Source Example | Recommended Azure Target | Downtime Tolerance |
|---|---|---|---|---|
| **Rehost (Lift & Shift)** | Legacy OS/apps, urgent datacenter exit, minimal code changes allowed | VMware / Hyper-V VMs, internal Windows/Linux servers | Azure Virtual Machines (via Azure Migrate) | Low (delta sync + cutover) |
| **Replatform (Lift & Reshape)** | Web/database apps ready to offload OS patching with minor config changes | IIS web sites, Nginx static/app tiers, SQL Server | Azure App Service, Azure SQL Database | Low-Medium |
| **Refactor / Re-architect** | Apps needing horizontal scale, containers, or CI/CD modernization | Microservices, React/Node web apps, APIs | Docker + Azure Kubernetes Service (AKS) | Planned release window |
| **Repurchase** | Commodity software replaceable by managed SaaS | Legacy monitoring, ticketing, or collaboration tools | SaaS Equivalent | Coordinated user cutover |
| **Retire** | Decommissioned, duplicate, or zero-usage servers | Orphaned lab VMs, stale web apps | Decommission after stakeholder sign-off | None |
| **Retain** | Latency-sensitive or compliance-bound workloads | Local DHCP/AD branch controllers | Hybrid connectivity (VPN / ExpressRoute) | None |

## Quick Selection Criteria

1. **Can the workload run in a container cleanly?** -> Evaluate **Refactor (Docker / AKS)**.
2. **Is it a standard IIS web app or SQL database without OS dependencies?** -> Evaluate **Replatform (App Service / Azure SQL)**.
3. **Is timeline critical or does the vendor require full OS control?** -> Select **Rehost (Azure VM)**.
4. **Is active usage zero for 30+ days?** -> Flag for **Retire**.
