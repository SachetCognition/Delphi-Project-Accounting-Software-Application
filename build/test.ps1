<#
.SYNOPSIS
    Test/verification script for Hesabdar (Delphi Accounting Application)
.DESCRIPTION
    Verifies the build environment, database connectivity, and that the
    compiled executable starts without crashing.
#>

$ErrorActionPreference = "Continue"
$RepoRoot  = Split-Path -Parent $PSScriptRoot
$BuildDir  = Join-Path $RepoRoot "build"
$OutputDir = Join-Path $BuildDir "output"
$passed = 0
$failed = 0

function Test-Check {
    param([string]$Name, [scriptblock]$Test)
    Write-Host -NoNewline "  $Name ... "
    try {
        $result = & $Test
        if ($result) {
            Write-Host "PASS" -ForegroundColor Green
            $script:passed++
        } else {
            Write-Host "FAIL" -ForegroundColor Red
            $script:failed++
        }
    } catch {
        Write-Host "FAIL ($_)" -ForegroundColor Red
        $script:failed++
    }
}

Write-Host "=== Hesabdar Test Suite ===" -ForegroundColor Cyan
Write-Host ""

# 1. Toolchain checks
Write-Host "[Toolchain]" -ForegroundColor Yellow
Test-Check "FPC compiler exists" {
    Test-Path "C:\lazarus\fpc\3.2.2\bin\x86_64-win64\fpc.exe"
}
Test-Check "FPC version is 3.2.2" {
    $v = & "C:\lazarus\fpc\3.2.2\bin\x86_64-win64\fpc.exe" -iV 2>&1
    $v -match "3\.2\.2"
}

# 2. Build checks
Write-Host ""
Write-Host "[Build]" -ForegroundColor Yellow
Test-Check "Build script exists" {
    Test-Path (Join-Path $BuildDir "build.ps1")
}
Test-Check "Compatibility stubs directory exists" {
    Test-Path (Join-Path $BuildDir "compat")
}
Test-Check "Compiled executable exists" {
    Test-Path (Join-Path $OutputDir "golshaN_lcl.exe")
}
Test-Check "Executable size > 1MB" {
    (Get-Item (Join-Path $OutputDir "golshaN_lcl.exe")).Length -gt 1MB
}

# 3. Database checks
Write-Host ""
Write-Host "[Database]" -ForegroundColor Yellow
Test-Check "SQL Server Express is running" {
    (Get-Service -Name "MSSQL`$SQLEXPRESS" -ErrorAction SilentlyContinue).Status -eq "Running"
}
Test-Check "Database kharid_jens accessible" {
    $r = sqlcmd -S ".\SQLEXPRESS" -U sa -P "montaserisoftwaredatabase" -d kharid_jens -Q "SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES" -h -1 -W 2>&1
    [int]($r | Where-Object { $_ -match "^\d+$" } | Select-Object -First 1) -gt 0
}

# 4. Runtime check
Write-Host ""
Write-Host "[Runtime]" -ForegroundColor Yellow
Test-Check "Executable starts without immediate crash" {
    $exe = Join-Path $OutputDir "golshaN_lcl.exe"
    $p = Start-Process $exe -PassThru
    Start-Sleep -Seconds 3
    $running = -not $p.HasExited
    if (-not $p.HasExited) { $p.Kill() }
    $running
}

# Summary
Write-Host ""
Write-Host "=== Results: $passed passed, $failed failed ===" -ForegroundColor $(if ($failed -eq 0) { "Green" } else { "Red" })
exit $failed
