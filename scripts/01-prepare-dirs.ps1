# Ensure workspace directories exist and print tool versions.
# Run: powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\01-prepare-dirs.ps1

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '_common.ps1')

function Show-NativeVersion {
    param(
        [Parameter(Mandatory = $true)][string]$Label,
        [Parameter(Mandatory = $true)][string]$File,
        [Parameter(Mandatory = $true)][string[]]$Arguments
    )
    Write-Host ""
    Write-Host "---- $Label ----"
    Write-Host "path: $File"
    if (-not (Test-Path -LiteralPath $File)) {
        throw "$Label not found: $File"
    }
    & $File @Arguments 2>&1 | ForEach-Object { Write-Host $_ }
    if ($LASTEXITCODE -ne 0 -and $Label -ne 'zipalign') {
        throw "$Label failed (exit $LASTEXITCODE)"
    }
}

try {
    Initialize-LegacyToolEnv

    $dirs = @(
        'originals',
        'decompiled',
        'patched',
        'scripts',
        'bin'
    )
    foreach ($name in $dirs) {
        $path = Join-Path $Script:AndroidRoot $name
        if (-not (Test-Path -LiteralPath $path)) {
            New-Item -ItemType Directory -Path $path | Out-Null
            Write-Host "Created $path"
        }
        else {
            Write-Host "Present $path"
        }
    }

    $java = Join-Path $env:JAVA_HOME 'bin\java.exe'
    $zipalign = Get-ToolPath 'zipalign.exe'
    $apksigner = Get-ToolPath 'apksigner.bat'
    $adb = Join-Path $Script:AndroidSdk 'platform-tools\adb.exe'

    Show-NativeVersion -Label 'java' -File $java -Arguments @('-version')
    Show-NativeVersion -Label 'apktool' -File $Script:ApktoolBat -Arguments @('--version')
    Show-NativeVersion -Label 'apksigner' -File $apksigner -Arguments @('--version')
    Show-NativeVersion -Label 'adb' -File $adb -Arguments @('version')

    Write-Host ""
    Write-Host "---- zipalign ----"
    Write-Host "path: $zipalign"
    if (-not (Test-Path -LiteralPath $zipalign)) {
        throw "zipalign not found: $zipalign"
    }
    $zipInfo = Get-Item -LiteralPath $zipalign
    Write-Host ("build-tools: {0}" -f (Split-Path $zipalign -Parent))
    Write-Host ("file-version: {0}" -f $zipInfo.VersionInfo.FileVersion)
    Write-Host ("product-version: {0}" -f $zipInfo.VersionInfo.ProductVersion)

    Write-Host ""
    Write-Host "Workspace ready: $Script:AndroidRoot"
    exit 0
}
catch {
    Write-Host ("ERROR: {0}" -f $_.Exception.Message)
    exit 1
}
