<#
.SYNOPSIS
    Validates HTTP/HTTPS endpoint health and response latency after Azure cutover.
.PARAMETER Urls
    One or more URLs to smoke-test.
.PARAMETER ExpectedStatus
    Expected HTTP status code (default: 200).
#>
param(
    [Parameter(Mandatory = $true)]
    [string[]]$Urls,

    [int]$ExpectedStatus = 200
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Continue"

$failed = 0
Write-Host "=== Post-Migration Endpoint Validation ===" -ForegroundColor Cyan

foreach ($url in $Urls) {
    $sw = [System.Diagnostics.Stopwatch]::StartNew()
    try {
        $resp = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 15 -ErrorAction Stop
        $sw.Stop()
        if ($resp.StatusCode -eq $ExpectedStatus) {
            Write-Host ("[PASS] {0} -> HTTP {1} ({2} ms)" -f $url, $resp.StatusCode, $sw.ElapsedMilliseconds) -ForegroundColor Green
        }
        else {
            Write-Host ("[FAIL] {0} -> HTTP {1} (expected {2})" -f $url, $resp.StatusCode, $ExpectedStatus) -ForegroundColor Red
            $failed++
        }
    }
    catch {
        $sw.Stop()
        Write-Host ("[FAIL] {0} -> Error: {1}" -f $url, $_.Exception.Message) -ForegroundColor Red
        $failed++
    }
}

if ($failed -gt 0) {
    Write-Host "Validation completed with $failed failure(s)." -ForegroundColor Red
    exit 1
}
Write-Host "All post-migration endpoint checks passed." -ForegroundColor Green
