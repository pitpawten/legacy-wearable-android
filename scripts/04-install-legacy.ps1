# Install only the three signed legacy APKs. Never uninstalls com.samsung.*.
# Order: accessory, wearable, gearoplugin. Re-run uses adb install -r.
# Run: powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\04-install-legacy.ps1 [-Serial SERIAL]

param(
    [string]$Serial = '',
    [switch]$AllowMissingStock
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '_common.ps1')

$InstallOrder = @('accessory', 'wearable', 'gearoplugin')
$LegacyPackages = @(
    'com.legacywearable.accessory',
    'com.legacywearable.watchmanager',
    'com.legacywearable.gearoplugin'
)
$StockWatchmanager = 'com.samsung.android.app.watchmanager'

function Invoke-Adb {
    param([Parameter(Mandatory = $true)][string[]]$Arguments)
    $flat = $Arguments -join ' '
    if ($flat -match '(^|\s)uninstall(\s|$)') {
        throw "Refusing adb uninstall ($flat). This script never removes packages."
    }
    if ($flat -match 'com\.samsung\.') {
        throw "Refusing adb command that names a stock Samsung package: $flat"
    }
    Write-Host (">> adb {0}" -f $flat)
    $output = & $script:AdbExe @script:AdbPrefix @Arguments 2>&1
    $output | ForEach-Object { Write-Host $_ }
    return @($output)
}

function Get-PackagePath {
    param([string]$PackageName)
    $output = & $script:AdbExe @script:AdbPrefix shell pm path $PackageName 2>&1
    $text = ($output | Out-String)
    $match = [regex]::Match($text, '(?m)^package:\S+')
    if ($match.Success) { return $match.Value }
    return $null
}

try {
    Initialize-LegacyToolEnv
    $script:AdbExe = Join-Path $Script:AndroidSdk 'platform-tools\adb.exe'
    if (-not (Test-Path -LiteralPath $script:AdbExe)) {
        throw "adb not found: $script:AdbExe"
    }
    if ([string]::IsNullOrWhiteSpace($Serial)) {
        $script:AdbPrefix = @()
    }
    else {
        $script:AdbPrefix = @('-s', $Serial)
    }

    $deviceLines = @(& $script:AdbExe devices 2>&1 | ForEach-Object { "$_" })
    $ready = @($deviceLines | Where-Object { $_ -match '\tdevice$' })
    if ($Serial) {
        $matched = @($ready | Where-Object { $_ -like ($Serial + "`t*") })
        if ($matched.Count -eq 0) {
            throw "adb device '$Serial' is not connected (adb devices shows no matching 'device' row)."
        }
    }
    elseif ($ready.Count -eq 0) {
        throw "No adb device in the 'device' state. Enable USB debugging and accept the prompt."
    }
    elseif ($ready.Count -gt 1) {
        throw "More than one adb device. Re-run with -Serial."
    }

    $patched = Join-Path $Script:AndroidRoot 'patched'
    $apkPaths = @()
    foreach ($name in $InstallOrder) {
        $apk = Join-Path $patched "$name-signed.apk"
        if (-not (Test-Path -LiteralPath $apk)) {
            throw "Signed APK missing: $apk. Run 03-build-and-sign.ps1 first."
        }
        $apkPaths += $apk
    }

    Write-Host "Stock package check before install (read-only):"
    $stockBefore = Get-PackagePath -PackageName $StockWatchmanager
    if (-not $stockBefore) {
        if ($AllowMissingStock) {
            Write-Host ("  WARN: Stock {0} not installed (AllowMissingStock). Emulator/dev OK; required on Fold 7." -f $StockWatchmanager)
        } else {
            throw "Stock $StockWatchmanager is not installed. Refusing to continue. Use -AllowMissingStock for emulator-only smoke."
        }
    } else {
        Write-Host ("  {0}  {1}" -f $StockWatchmanager, $stockBefore)
    }
    foreach ($info in @(
            'com.samsung.accessory',
            'com.samsung.android.gearoplugin'
        )) {
        $path = Get-PackagePath -PackageName $info
        if ($path) { Write-Host ("  {0}  {1}" -f $info, $path) }
        else { Write-Host ("  {0}  (not installed)" -f $info) }
    }

    Write-Host ""
    Write-Host "Installing legacy APKs only. This script does not uninstall anything."
    for ($i = 0; $i -lt $InstallOrder.Count; $i++) {
        $name = $InstallOrder[$i]
        $output = Invoke-Adb -Arguments @('install', '-r', $apkPaths[$i])
        $text = $output -join "`n"
        if ($LASTEXITCODE -ne 0 -or $text -notmatch 'Success') {
            throw "adb install failed for $name. Stock packages were not removed."
        }
    }

    Write-Host ""
    Write-Host "Package check after install:"
    $stockAfter = Get-PackagePath -PackageName $StockWatchmanager
    if (-not $stockAfter) {
        if ($AllowMissingStock) {
            Write-Host ("  WARN: Stock {0} still absent after install (expected on emulator)." -f $StockWatchmanager)
        } else {
            throw "Stock $StockWatchmanager is missing after install. Stop and restore it from the Play Store or a backup."
        }
    } else {
        Write-Host ("  STOCK  {0}  {1}" -f $StockWatchmanager, $stockAfter)
    }

    foreach ($pkg in $LegacyPackages) {
        $path = Get-PackagePath -PackageName $pkg
        if (-not $path) {
            throw "Legacy package not installed: $pkg"
        }
        Write-Host ("  LEGACY {0}  {1}" -f $pkg, $path)
    }

    Write-Host ""
    Write-Host "Granting Nearby Devices / BT / location / notifications (Android 12+)..."
    $runtimePerms = @(
        'android.permission.BLUETOOTH_CONNECT',
        'android.permission.BLUETOOTH_SCAN',
        'android.permission.BLUETOOTH_ADVERTISE',
        'android.permission.ACCESS_FINE_LOCATION',
        'android.permission.ACCESS_COARSE_LOCATION',
        'android.permission.ACCESS_BACKGROUND_LOCATION',
        'android.permission.POST_NOTIFICATIONS',
        'android.permission.READ_SMS',
        'android.permission.SEND_SMS',
        'android.permission.RECEIVE_SMS',
        'android.permission.READ_PHONE_STATE',
        'android.permission.CALL_PHONE',
        'android.permission.ANSWER_PHONE_CALLS',
        'android.permission.READ_CALL_LOG',
        'android.permission.WRITE_CALL_LOG',
        'android.permission.PROCESS_OUTGOING_CALLS',
        'android.permission.READ_CONTACTS',
        'android.permission.WRITE_CONTACTS',
        'android.permission.RECORD_AUDIO'
    )
    foreach ($pkg in $LegacyPackages) {
        foreach ($perm in $runtimePerms) {
            $grantOut = & $script:AdbExe @script:AdbPrefix shell pm grant $pkg $perm 2>&1 | Out-String
            if ($LASTEXITCODE -eq 0) {
                Write-Host ("  OK {0} {1}" -f $pkg, $perm)
            }
            else {
                Write-Host ("  SKIP {0} {1} ({2})" -f $pkg, $perm, ($grantOut.Trim() -replace '\s+', ' '))
            }
        }
    }
    & $script:AdbExe @script:AdbPrefix shell dumpsys deviceidle whitelist +com.legacywearable.accessory 2>&1 | Out-Null
    & $script:AdbExe @script:AdbPrefix shell dumpsys deviceidle whitelist +com.legacywearable.gearoplugin 2>&1 | Out-Null
    # WRITE_SETTINGS / location app-ops (portable on modern Samsung; names vary by OEM)
    foreach ($pkg in @('com.legacywearable.gearoplugin', 'com.legacywearable.watchmanager', 'com.legacywearable.accessory')) {
        foreach ($op in @('WRITE_SETTINGS', 'FINE_LOCATION', 'COARSE_LOCATION', 'android:fine_location', 'android:coarse_location', 'android:monitor_location')) {
            $null = & $script:AdbExe @script:AdbPrefix shell appops set $pkg $op allow 2>&1
        }
    }

    Write-Host ""
    Write-Host "Enabling notification listener for legacy Gear S plugin..."
    $nlComponent = 'com.legacywearable.gearoplugin/com.samsung.accessory.goproviders.sanotificationservice.eventhandler.NotificationListener'
    $enabled = (& $script:AdbExe @script:AdbPrefix shell settings get secure enabled_notification_listeners 2>&1 | Out-String).Trim()
    if ($enabled -notlike "*$nlComponent*") {
        if ([string]::IsNullOrWhiteSpace($enabled) -or $enabled -eq 'null') {
            $newEnabled = $nlComponent
        } else {
            $newEnabled = $enabled.Trim() + ':' + $nlComponent
        }
        & $script:AdbExe @script:AdbPrefix shell settings put secure enabled_notification_listeners $newEnabled 2>&1 | Out-Null
        Write-Host ("  set enabled_notification_listeners += {0}" -f $nlComponent)
    } else {
        Write-Host ("  already enabled: {0}" -f $nlComponent)
    }
    # Also grant via cmd notification (Android 13+)
    & $script:AdbExe @script:AdbPrefix shell cmd notification allow_listener $nlComponent 2>&1 | Out-Null

    Write-Host ""
    Write-Host "Starting accessory FT agents (watch-face file transfer)..."
    # Prefer startservice: start-foreground-service from shell trips ForegroundServiceDidNotStartInTimeException on Android 12+
    & $script:AdbExe @script:AdbPrefix shell am startservice -n com.legacywearable.accessory/com.samsung.accessory.safiletransfer.core.SAFTService 2>&1 | Out-Null
    & $script:AdbExe @script:AdbPrefix shell am broadcast -a com.samsung.accessory.action.REGISTER_AGENT -p com.legacywearable.accessory 2>&1 | Out-Null

    Write-Host ""
    Write-Host "Post-install sanity:"
    $sanityOk = $true
    foreach ($pkg in $LegacyPackages) {
        $path = Get-PackagePath -PackageName $pkg
        if (-not $path) {
            Write-Host ("  FAIL package missing: {0}" -f $pkg)
            $sanityOk = $false
        } else {
            Write-Host ("  OK package {0}" -f $pkg)
        }
    }
    $nlAfter = (& $script:AdbExe @script:AdbPrefix shell settings get secure enabled_notification_listeners 2>&1 | Out-String)
    if ($nlAfter -like "*$nlComponent*") {
        Write-Host "  OK notification listener enabled"
    } else {
        Write-Host "  FAIL notification listener not enabled"
        $sanityOk = $false
    }
    if (-not $stockAfter -and -not $AllowMissingStock) {
        Write-Host "  FAIL stock watchmanager missing"
        $sanityOk = $false
    } elseif ($stockAfter) {
        Write-Host "  OK stock watchmanager still present (coexistence)"
    }

    Write-Host ""
    if ($sanityOk) {
        Write-Host "Legacy suite installed. Open Legacy Wearable only (not stock Galaxy Wearable) for Gear S3."
        exit 0
    } else {
        throw "Post-install sanity failed. See messages above."
    }
}
catch {
    Write-Host ("ERROR: {0}" -f $_.Exception.Message)
    exit 1
}
