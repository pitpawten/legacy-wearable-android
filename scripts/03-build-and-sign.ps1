# Rebuild each decompiled tree, zipalign, sign with legacy.keystore, and verify.
# Password comes from legacy.keystore.pass via LEGACY_KS_PASS (not printed).
# Run: powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\03-build-and-sign.ps1

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '_common.ps1')

$Apps = @('wearable', 'gearoplugin', 'accessory')

function Remove-IfPresent {
    param([string]$Path)
    if (Test-Path -LiteralPath $Path) {
        Remove-Item -LiteralPath $Path -Force
    }
}

try {
    Initialize-LegacyToolEnv
    if (-not (Test-Path -LiteralPath $Script:ApktoolBat)) {
        throw "apktool not found: $Script:ApktoolBat"
    }
    if (-not (Test-Path -LiteralPath $Script:KeystorePath)) {
        throw "Keystore missing: $Script:KeystorePath. Run 00-create-keystore.ps1 first."
    }
    $pass = Read-KeystorePassword

    $zipalign = Get-ToolPath 'zipalign.exe'
    $apksigner = Get-ToolPath 'apksigner.bat'
    $decompiledRoot = Join-Path $Script:AndroidRoot 'decompiled'
    $patched = Join-Path $Script:AndroidRoot 'patched'
    if (-not (Test-Path -LiteralPath $patched)) {
        New-Item -ItemType Directory -Path $patched | Out-Null
    }

    & (Join-Path $PSScriptRoot 'Repair-LwIdentifiers.ps1') -Check
    & (Join-Path $PSScriptRoot 'Apply-LwFirstSync.ps1') -Check
    & (Join-Path $PSScriptRoot 'Apply-LwCompanionRole.ps1') -Check
    & (Join-Path $PSScriptRoot 'Apply-LwMmsAndWeather.ps1') -Check
    & (Join-Path $PSScriptRoot 'Apply-LwLogExport.ps1') -Check
    & (Join-Path $PSScriptRoot 'Apply-LwAboutSanitize.ps1') -Check

    foreach ($name in $Apps) {
        $src = Join-Path $decompiledRoot $name
        $manifest = Join-Path $src 'AndroidManifest.xml'
        if (-not (Test-Path -LiteralPath $manifest)) {
            throw "Decompiled tree missing: $src. Run 02-decompile-and-patch.ps1 first."
        }
        $manifestText = [System.IO.File]::ReadAllText($manifest)
        if ($manifestText -match 'android:sharedUserId') {
            throw "Refusing to build $name; android:sharedUserId is still present."
        }

        $unsigned = Join-Path $patched "$name-unsigned.apk"
        $aligned = Join-Path $patched "$name-aligned.apk"
        $signed = Join-Path $patched "$name-signed.apk"

        Write-Host ""
        Write-Host ("==== build {0} ====" -f $name)
        Remove-IfPresent $unsigned
        Invoke-Tool -File $Script:ApktoolBat -Arguments @('b', $src, '--use-aapt2', '-o', $unsigned)

        Write-Host ("==== zipalign {0} ====" -f $name)
        Remove-IfPresent $aligned
        Invoke-Tool -File $zipalign -Arguments @('-f', '-p', '4', $unsigned, $aligned)

        Write-Host ("==== sign {0} ====" -f $name)
        Remove-IfPresent $signed
        Remove-IfPresent "$signed.idsig"
        Write-Host (">> apksigner sign --ks {0} --ks-key-alias {1} --out {2}" -f $Script:KeystorePath, $Script:KeystoreAlias, $signed)
        $env:LEGACY_KS_PASS = $pass
        try {
            & $apksigner sign `
                --ks $Script:KeystorePath `
                --ks-key-alias $Script:KeystoreAlias `
                --ks-pass env:LEGACY_KS_PASS `
                --key-pass env:LEGACY_KS_PASS `
                --out $signed `
                $aligned
            if ($LASTEXITCODE -ne 0) {
                throw "apksigner sign failed for $name (exit $LASTEXITCODE)"
            }
        }
        finally {
            Remove-Item Env:LEGACY_KS_PASS -ErrorAction SilentlyContinue
        }

        Write-Host ("==== verify {0} ====" -f $name)
        Invoke-Tool -File $apksigner -Arguments @('verify', $signed)
        Write-Host ("signed {0}" -f $signed)
    }

    Write-Host ""
    Write-Host "Build and sign complete."
    exit 0
}
catch {
    Remove-Item Env:LEGACY_KS_PASS -ErrorAction SilentlyContinue
    Write-Host ("ERROR: {0}" -f $_.Exception.Message)
    exit 1
}
