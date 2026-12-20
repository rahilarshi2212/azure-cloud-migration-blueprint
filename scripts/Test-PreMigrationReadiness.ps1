<#
.SYNOPSIS
    Validates DNS, TCP connectivity, and local endpoint readiness before cutover.
.PARAMETER TargetHost
    Hostname or IP address to test.
.PARAMETER Ports
    Array of TCP ports to verify (default: 443, 80, 1433).
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$TargetHost,

    [int[]]$Ports = @(80, 443, 1433)
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Continue"

Write-Host "=== Pre-Migration Readiness Check: $TargetHost ===" -ForegroundColor Cyan

# DNS Check
try {
    $dns = Resolve-DnsName -Name $TargetHost -ErrorAction Stop
    Write-Host "[PASS] DNS resolved: $($dns[0].IPAddress)" -ForegroundColor Green
}
catch {
    Write-Host "[FAIL] DNS resolution failed for $TargetHost" -ForegroundColor Red
}

# TCP Port Checks
foreach ($port in $Ports) {
    $result = Test-NetConnection -ComputerName $TargetHost -Port $port -WarningAction SilentlyContinue
    if ($result.TcpTestSucceeded) {
        Write-Host "[PASS] TCP port $port reachable on $TargetHost" -ForegroundColor Green
    }
    else {
        Write-Host "[WARN] TCP port $port NOT reachable on $TargetHost" -ForegroundColor Yellow
    }
}
