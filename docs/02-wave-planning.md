# 02. Wave Planning & Migration Roadmap

```mermaid
flowchart LR
    W0["Wave 0: Foundation & Landing Zone"] --> W1["Wave 1: Pilot & Non-Prod"]
    W1 --> W2["Wave 2: Production Web & App Tiers"]
    W2 --> W3["Wave 3: Databases, AD/DNS & Cutover"]
    W3 --> Post["Hypercare & Decommission"]
```

| Wave | Scope | Exit Criteria | Rollback Window |
|---|---|---|---|
| **Wave 0 - Foundation** | Landing Zone (VNet, Subnets, NSGs, Key Vault, Storage), Terraform backend, Azure Migrate appliance, tagging policy | All Terraform checks pass; network connectivity validated | N/A |
| **Wave 1 - Pilot & Non-Prod** | 2-3 low-risk dev/test Linux & Windows VMs, non-prod IIS/Nginx web apps | Smoke tests green; replication RPO met; team runbook dry-run signed off | Immediate (DNS revert) |
| **Wave 2 - Production Web/App** | Stateless frontend/app tiers (IIS, Nginx, containerized workloads) behind Azure Load Balancer | HTTP/HTTPS 200 checks, TLS certificate validity, monitoring alerts active | 2-hour window |
| **Wave 3 - Data & Core Services** | Azure SQL / DB servers, Active Directory / DNS integration, business-critical VMs | Row-count/checksum integrity passed; AD replication healthy; app owner sign-off | Pre-agreed change window |
| **Hypercare (14 Days)** | Daily health checks, performance tuning, cost rightsizing, source VM shutdown (before delete) | Zero Severity-1/2 incidents; final backup verified before decommissioning | Source held powered-off |
