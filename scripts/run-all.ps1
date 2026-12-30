# Run keystore ensure (if needed), prepare, decompile/patch, and build/sign.
# Stops on the first failure. Does not install to a device — run 04-install-legacy.ps1 separately.
# Run: powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\run-all.ps1

$ErrorActionPreference = 'Stop'

. (Join-Path $PSScriptRoot '_common.ps1')

$steps = [System.Collections.Generic.List[string]]::new()
# Always run 00 when keystore or pass file is missing so cold machines fail early/clearly.
if (-not (Test-Path -LiteralPath $Script:KeystorePath) -or -not (Test-Path -LiteralPath $Script:KeystorePassPath)) {
    $steps.Add('00-create-keystore.ps1')
}
$steps.Add('01-prepare-dirs.ps1')
$steps.Add('02-decompile-and-patch.ps1')
$steps.Add('Apply-LwFirstSync.ps1')
$steps.Add('Apply-LwCompanionRole.ps1')
$steps.Add('Apply-LwMmsAndWeather.ps1')
$steps.Add('03-build-and-sign.ps1')

foreach ($step in $steps) {
    $path = Join-Path $PSScriptRoot $step
    if (-not (Test-Path -LiteralPath $path)) {
        Write-Host "MISSING: $path"
        exit 1
    }
    Write-Host ""
    Write-Host ("======== {0} ========" -f $step)
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $path
    if ($LASTEXITCODE -ne 0) {
        Write-Host ("FAILED: {0} (exit {1})" -f $step, $LASTEXITCODE)
        exit $LASTEXITCODE
    }
}

Write-Host ""
Write-Host "Pipeline complete (keystore if needed, 01, 02, first-sync/companion/mms patches, 03)."
exit 0
