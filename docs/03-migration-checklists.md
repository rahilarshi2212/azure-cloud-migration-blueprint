# 03. Pre-, During-, and Post-Migration Checklists

## Pre-Migration Checklist (T-14 to T-1 Days)

- [ ] Confirm application owner, change ticket ID, and maintenance window sign-off
- [ ] Complete dependency mapping (inbound/outbound ports, AD/DNS, SQL connection strings)
- [ ] Verify target Azure Resource Group, VNet, Subnet CIDR, and NSG rules exist via Terraform
- [ ] Lower DNS TTL to `300` seconds at least 24 hours before cutover
- [ ] Verify latest full backup of source VM / database and test restore location
- [ ] Run `scripts/Test-PreMigrationReadiness.ps1` and archive output with the change ticket
- [ ] Confirm rollback owner and exact rollback decision deadline (Go/No-Go point)

## During-Migration Checklist (Cutover Window)

- [ ] Post start notice to operations/stakeholder channel
- [ ] Stop writes or place source application in maintenance mode (for stateful workloads)
- [ ] Execute final delta replication / database sync
- [ ] Boot or promote target workload in Azure (VM / App Service / AKS / IIS / Nginx)
- [ ] Verify local binding and internal health endpoint before switching DNS / Load Balancer
- [ ] Update DNS / Load Balancer backend pool to target Azure endpoint
- [ ] Record timestamp for every checkpoint in the cutover log

## Post-Migration Checklist (T+0 to T+14 Days)

- [ ] Run `scripts/Test-PostMigrationValidation.ps1` (Windows/Azure) or `scripts/validate-linux-web.sh` (Linux/Nginx)
- [ ] Validate HTTPS certificates, login flows, and downstream database connectivity
- [ ] Verify Azure tags (`Environment`, `Owner`, `Project`, `CostCenter`) and backup policy attachment
- [ ] Confirm monitoring alerts (CPU, memory, disk space, HTTP availability) are active
- [ ] Obtain business owner sign-off and close the change ticket
- [ ] Keep source VM powered **off** (not deleted) for the agreed rollback retention period
