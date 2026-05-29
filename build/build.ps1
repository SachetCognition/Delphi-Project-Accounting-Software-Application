<#
.SYNOPSIS
    Build script for Hesabdar (Delphi Accounting Application)
    Compiles the project using Free Pascal Compiler (FPC) with Lazarus LCL
.DESCRIPTION
    This script compiles the golshaN.dpr Delphi 7 project using FPC in Delphi
    compatibility mode, with stub/compatibility units for third-party components.
    It creates a wrapper .dpr that adds the LCL Interfaces unit required for
    Lazarus widgetset initialization.
.NOTES
    Requirements: Lazarus 4.0+ with FPC 3.2.2+ installed at C:\lazarus
#>

param(
    [string]$LazarusDir = "C:\lazarus",
    [string]$OutputDir  = "",
    [switch]$Clean,
    [switch]$Verbose
)

$ErrorActionPreference = "Stop"
$RepoRoot  = Split-Path -Parent $PSScriptRoot
$SourceDir = Join-Path $RepoRoot "source code"
$BuildDir  = Join-Path $RepoRoot "build"
$CompatDir = Join-Path $BuildDir "compat"

if (-not $OutputDir) {
    $OutputDir = Join-Path $BuildDir "output"
}

$FPC = Join-Path $LazarusDir "fpc\3.2.2\bin\x86_64-win64\fpc.exe"

# Verify toolchain
if (-not (Test-Path $FPC)) {
    Write-Error "FPC not found at $FPC"
    exit 1
}
Write-Host "Using FPC: $FPC" -ForegroundColor Cyan
& $FPC -iV

# Clean output
if ($Clean -and (Test-Path $OutputDir)) {
    Remove-Item -Recurse -Force $OutputDir
}
New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null

# Create wrapper DPR that adds Interfaces unit for LCL
$origDpr = Join-Path $SourceDir "golshaN.dpr"
$wrapperDpr = Join-Path $BuildDir "golshaN_lcl.dpr"
$origContent = [System.IO.File]::ReadAllText($origDpr, [System.Text.Encoding]::GetEncoding(1256))
$wrapperContent = $origContent -replace "uses\s+Forms,", "uses`r`n  Interfaces,`r`n  DFMStreamCompat,`r`n  SysUtils,`r`n  Forms,"

# Insert a debug log file variable and procedure after 'var' declarations
$wrapperContent = $wrapperContent -replace "{\`$R \*\.res}", "{\`$R *.res}`r`nvar`r`n  _lf: TextFile;`r`nprocedure _log(const s: string);`r`nbegin`r`n  Append(_lf);`r`n  WriteLn(_lf, s);`r`n  Close(_lf);`r`nend;`r`n"

# Suppress DFM reader error dialogs during form creation
$wrapperContent = $wrapperContent -replace "Application\.Initialize;", "AssignFile(_lf, ExtractFilePath(ParamStr(0)) + 'debug.log');`r`n  Rewrite(_lf); WriteLn(_lf, 'START'); Close(_lf);`r`n  Application.Initialize;`r`n  _log('Initialized');`r`n  Application.Flags := Application.Flags + [AppNoExceptionMessages];"

# Wrap each Application.CreateForm in try/except with logging
$wrapperContent = $wrapperContent -replace "Application\.CreateForm\((\w+),\s*(\w+)\);", "_log('Creating: `$1');`r`n  try Application.CreateForm(`$1, `$2); _log('  OK: `$1'); except on E: Exception do _log('  FAIL `$1: ' + E.ClassName + ': ' + E.Message); end;"

# Re-enable exception messages after form creation (before Application.Run)
$wrapperContent = $wrapperContent -replace "Application\.Run;", "_log('MainForm=' + BoolToStr(Application.MainForm <> nil, True));`r`n  Application.Flags := Application.Flags - [AppNoExceptionMessages];`r`n  _log('Starting Run');`r`n  Application.Run;`r`n  _log('Exited');"
[System.IO.File]::WriteAllText($wrapperDpr, $wrapperContent, [System.Text.Encoding]::GetEncoding(1256))

# Copy resource file for the wrapper
$origRes = Join-Path $SourceDir "golshaN.res"
$wrapperRes = Join-Path $BuildDir "golshaN_lcl.res"
if (Test-Path $origRes) {
    Copy-Item $origRes $wrapperRes -Force
}

# Preprocess DFM files: strip non-standard properties from custom component objects
Write-Host "Preprocessing DFM files..." -ForegroundColor Cyan
$stripScript = Join-Path $BuildDir "strip_dfm_props.ps1"
& $stripScript -SourceDir $SourceDir

# Build unit search paths
$lclUnits = "$LazarusDir\lcl\units\x86_64-win64;$LazarusDir\lcl\units\x86_64-win64\win32"
$lazUtils = "$LazarusDir\components\lazutils\lib\x86_64-win64"
$fpcUnits = "$LazarusDir\fpc\3.2.2\units\x86_64-win64\*"
$printerUnits = "$LazarusDir\components\printers\lib\x86_64-win64\win32"

$compatSubDirs = Get-ChildItem -Path $CompatDir -Directory | ForEach-Object { $_.FullName }
$searchPaths = @($SourceDir) + $compatSubDirs + @(
    (Join-Path $SourceDir "icon"),
    (Join-Path $SourceDir "((Correcction))"),
    $lclUnits,
    $lazUtils,
    $fpcUnits,
    $printerUnits
)
$unitPath = ($searchPaths -join ";")

# FPC arguments
$fpcArgs = @(
    "-Sd",              # Delphi mode
    "-Twin64",          # Target Windows 64-bit
    "-WG",              # GUI application
    "-O1",              # Optimization level 1
    "-Fu$unitPath",     # Unit search paths
    "-FE$OutputDir",    # Output directory for exe
    "-FU$OutputDir",    # Output directory for units
    "-Fi$SourceDir",    # Include file search path
    "-dMSWINDOWS",      # Define MSWINDOWS
    "-dWINDOWS",        # Define WINDOWS
    "-dLCL",            # Define LCL
    "-dLCLwin32",       # Define LCLwin32
    "-vm5024",          # Suppress hint about unused param
    "-vm5023",          # Suppress hint about unused unit
    "-vm6058"           # Suppress note about call conventions
)

if ($Verbose) {
    $fpcArgs += "-va"
}

Write-Host ""
Write-Host "=== Building Hesabdar (golshaN) ===" -ForegroundColor Green
Write-Host "Source: $SourceDir"
Write-Host "Output: $OutputDir"
Write-Host ""

# Run FPC
$fullArgs = $fpcArgs + @($wrapperDpr)
if ($Verbose) {
    Write-Host "fpc $($fullArgs -join ' ')" -ForegroundColor DarkGray
}
& $FPC @fullArgs 2>&1 | ForEach-Object { Write-Host $_ }
$exitCode = $LASTEXITCODE

if ($exitCode -eq 0) {
    Write-Host ""
    Write-Host "BUILD SUCCESSFUL" -ForegroundColor Green
    $exe = Join-Path $OutputDir "golshaN_lcl.exe"
    if (Test-Path $exe) {
        $size = [Math]::Round((Get-Item $exe).Length / 1MB, 1)
        Write-Host "Output: $exe ($size MB)"
    }
} else {
    Write-Host ""
    Write-Host "BUILD FAILED (exit code: $exitCode)" -ForegroundColor Red
}

exit $exitCode
