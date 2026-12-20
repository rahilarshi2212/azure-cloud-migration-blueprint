# Cutover & Rollback Runbook

## 1. Roles & Responsibilities

| Role | Responsibility |
|---|---|
| **Migration Lead** | Calls Go/No-Go checkpoints and tracks cutover timeline |
| **Cloud / DevOps Engineer** | Executes Azure promotion, DNS/LB updates, and validation scripts |
| **Application Owner** | Performs functional smoke tests and issues business sign-off |
| **24x7 Support / Ops** | Monitors alerts during window and handles hypercare escalation |

## 2. Cutover Execution Steps

1. **Freeze Changes:** Confirm no pending CI/CD deployments for the target app.
2. **Pre-Check:** Run `scripts/Test-PreMigrationReadiness.ps1`.
3. **Final Sync:** Trigger final replication sync from VMware/Hyper-V or database backup/restore.
4. **Target Bring-Up:** Start target Azure VM / deploy IIS or Nginx artifacts / verify Key Vault secret access.
5. **Internal Smoke Test:** Verify service ports and HTTP status via private IP before public cutover.
6. **Traffic Switch:** Update DNS record (TTL 300s) or Azure Load Balancer backend pool.
7. **Post-Validation:** Run `scripts/Test-PostMigrationValidation.ps1` and `scripts/validate-linux-web.sh`.
8. **Go-Live Confirmation:** Notify stakeholders and begin 14-day hypercare monitoring.

## 3. Rollback Trigger Criteria

Initiate rollback **immediately** if any of the following occur and cannot be resolved within 20 minutes of the Go/No-Go mark:
- Critical authentication/AD failure or unreachable Azure SQL database
- HTTP 5xx error rate or primary endpoint timeout persisting across 3 consecutive checks
- Data integrity mismatch (row counts / checksums fail post-sync validation)

## 4. Rollback Steps

1. Revert DNS record / Load Balancer backend pool back to the source on-premises endpoint.
2. Re-enable source application services (keep target Azure workload online in isolation for log analysis).
3. Flush local/proxy DNS caches where required and verify end-user connectivity.
4. Document root cause, update the wave backlog, and reschedule after remediation.
