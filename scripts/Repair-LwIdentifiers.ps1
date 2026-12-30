# Keeps internal identifiers consistent after the package rename, moves weather
# location off Samsung's SLocation service, and retries contacts observers after
# permissions are granted.
#   Repair-LwIdentifiers.ps1          apply fixes, then verify
#   Repair-LwIdentifiers.ps1 -Check   verify only (run by 03-build-and-sign.ps1)

param([switch]$Check)

$ErrorActionPreference = 'Stop'
if (-not $Script:AndroidRoot) { . (Join-Path $PSScriptRoot '_common.ps1') }

$Script:LwApps = @('wearable', 'gearoplugin', 'accessory')
$Script:LwPrefixes = [ordered]@{
    'com.samsung.accessory'                = 'com.legacywearable.accessory'
    'com.samsung.android.gearoplugin'      = 'com.legacywearable.gearoplugin'
    'com.samsung.android.app.watchmanager' = 'com.legacywearable.watchmanager'
}

# Broadcasts to reconnect: the manifest also accepts the form the code sends.
$Script:LwReconnect = @(
    'com.legacywearable.accessory.saproviders.sacontact.DATA_CHANGED',
    'com.legacywearable.gearoplugin.BR_SHARE_BUDDY',
    'com.legacywearable.accessory.saproviders.samessage.DATA_CHANGED',
    'com.legacywearable.accessory.saproviders.samessage.ACTION_DEFAULT_SMS_CHANGED',
    'com.legacywearable.accessory.saproviders.SCREEN_OFF',
    'com.legacywearable.gearoplugin.wearable.upsmode'
)
# Only these receivers get the extra actions. Samsung Pay and Health stay disconnected.
$Script:LwReceivers = '\.(SAContactB2DataChangeReceiver|SAOtherIntentReceiver|PowerSaveReceiver)$'

# Class names the rename broke; restored to the real Java class.
$Script:LwRestoreClasses = @(
    'com.legacywearable.accessory.saproviders.sacalendar.SACalendarEventsBroadcastReceiver',
    'com.legacywearable.gearoplugin.activity.CommonSendingIntentActivity'
)

# Known mismatches left alone on purpose (regex => reason).
$Script:LwAccepted = [ordered]@{
    'sacameracontrolprovider\.'                       = 'camera control is unused'
    'action\.AUTO_CONNECT$'                           = 'implicit alarm intent, not deliverable on modern Android'
    'STOP_CMAS_ALERT$'                                = 'external emergency-alert signal, no internal sender'
    'upsmode_off$'                                    = 'only Pay/Health receivers act on it'
    'ACTION_BACKGROUND_DATA_SETTINGS$'                = 'Samsung push service'
    'ACTION_(COMPANION|MASTER)_APP_'                  = 'Galaxy Store companion prompts; Library listens dynamically'
    'ACTION_(INSTALL_FAIL_B_SIDE|UNINSTALL_FAIL_NO_CONNECTION)$|SHOW_FORCE_WIFI_DIRECT_INSTALL_DIALOG$|SHOW_UNKNOWN_SOURCE_ALERT$' = 'stock installer prompts that conflict with Library sideloading'
    'launchhealthdirectshare$'                        = 'Samsung Health is deferred'
    'watchmanager\.(ACTION_START_APPLICATION|BACKGROUND_AUTO_SWITCH)$' = 'no internal sender'
    'DefaultMsgGuideActivity$'                        = 'would reopen the default-messaging prompt'
    'HMSALoginActivity$|AccountLinkingActivity$|HMAccountAndBackupRemoteFragment$' = 'Samsung account and cloud backup'
    'HMBackgroundDataSPPInstallDialog$|MobileWebStoreReceiver$' = 'Samsung push and web store'
    'SetupWizardAlertDialogActivity$'                 = 'stock setup alerts'
    'esim\.android\.CaptureActivity$'                 = 'eSIM is deferred'
    'SetupWizardWelcomeActivity$'                     = 'auto device switching'
    'FileEncryptionUtils$'                            = 'FOTA lookup; fallback already reports unlocked'
    'accessory\.goproviders\.sanotificationservice\.' = 'accessory copy of notification util'
    '\.I[A-Z]\w+$'                                    = 'AIDL descriptor, consistent on both ends'
}

function Write-LwText([string]$Path, [string]$Text) {
    [System.IO.File]::WriteAllText($Path, $Text, [System.Text.UTF8Encoding]::new($false))
}

function Get-LwCounterpart([string]$Id) {
    foreach ($old in $Script:LwPrefixes.Keys) {
        $new = $Script:LwPrefixes[$old]
        if ($Id.StartsWith("$old.")) { return $new + $Id.Substring($old.Length) }
        if ($Id.StartsWith("$new.")) { return $old + $Id.Substring($new.Length) }
    }
    return $null
}

function Get-LwInventory {
    $root = Join-Path $Script:AndroidRoot 'decompiled'
    $classes = New-Object 'System.Collections.Generic.HashSet[string]'
    $used = @{}
    $actions = New-Object 'System.Collections.Generic.HashSet[string]'
    $rx = [regex]'(?m)^\s*const-string(?:/jumbo)? \w+, "(com\.(?:samsung\.accessory|samsung\.android\.gearoplugin|samsung\.android\.app\.watchmanager|legacywearable\.accessory|legacywearable\.gearoplugin|legacywearable\.watchmanager)\.[\w.$]+)"'
    foreach ($app in $Script:LwApps) {
        $dir = Join-Path $root $app
        $manifest = [System.IO.File]::ReadAllText((Join-Path $dir 'AndroidManifest.xml'))
        foreach ($m in [regex]::Matches($manifest, '<action android:name="([^"]+)"')) { [void]$actions.Add($m.Groups[1].Value) }
        foreach ($smali in Get-ChildItem -LiteralPath $dir -Directory -Filter 'smali*') {
            $base = $smali.FullName.Length + 1
            foreach ($file in [System.IO.Directory]::EnumerateFiles($smali.FullName, '*.smali', 'AllDirectories')) {
                [void]$classes.Add($file.Substring($base, $file.Length - $base - 6).Replace('\', '.'))
                $text = [System.IO.File]::ReadAllText($file)
                if ($text.IndexOf('"com.', [StringComparison]::Ordinal) -lt 0) { continue }
                foreach ($m in $rx.Matches($text)) {
                    $id = $m.Groups[1].Value
                    if (-not $used.ContainsKey($id)) { $used[$id] = New-Object 'System.Collections.Generic.HashSet[string]' }
                    [void]$used[$id].Add($file)
                }
            }
        }
    }
    return @{ Classes = $classes; Used = $used; Actions = $actions }
}

function Set-LwSmaliMethod([string]$Path, [string]$Sig, [string]$Body) {
    $text = [System.IO.File]::ReadAllText($Path)
    $pattern = '(?ms)^' + [regex]::Escape($Sig) + '.*?^\.end method'
    if ($text -notmatch $pattern) { throw "method not found: $Sig in $Path" }
    $new = [regex]::Replace($text, $pattern, { param($m) $Body.TrimEnd() })
    if ($new -ne $text) { Write-LwText $Path $new }
}

function Set-LwWeatherLocation {
    $p = 'Lcom/samsung/android/weather/service/location/requester'
    $l = 'Lcom/samsung/android/weather/service/location/IWeatherLocationListener;'
    $dir = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes3\com\samsung\android\weather\service\location\requester'

    $sig = ".method public static getInstance(Landroid/content/Context;)$p/LocationRequester;"
    Set-LwSmaliMethod (Join-Path $dir 'LocationRequesterFactory.smali') $sig @"
$sig
    .locals 1

    # (legacy dual-stack) Samsung SLocation rejects this package, so always use Android providers.
    new-instance v0, $p/ProviderRequester;

    invoke-direct {v0, p0}, $p/ProviderRequester;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
"@

    $blocks = foreach ($pair in @(@('network', 'n'), @('gps', 'g'))) {
        $name = $pair[0]; $k = $pair[1]
@"
    :try_$k
    iget-object v0, p0, $p/ProviderRequester;->locationManager:Landroid/location/LocationManager;

    const-string v1, "$name"

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :end_$k

    iget-object v2, p0, $p/ProviderRequester;->mListener:$l

    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/location/LocationManager;->requestSingleUpdate(Ljava/lang/String;Landroid/location/LocationListener;Landroid/os/Looper;)V
    :end_$k
    .catch Ljava/lang/Exception; {:try_$k .. :end_$k} :fail_$k

    goto :next_$k

    :fail_$k
    move-exception v0

    :next_$k
"@
    }
    $sig = ".method public requestLocationUpdates(Landroid/content/Context;$l)V"
    Set-LwSmaliMethod (Join-Path $dir 'ProviderRequester.smali') $sig @"
$sig
    .locals 4

    # (legacy dual-stack) ask network and GPS together; after 8s fall back to the last known fix.
    invoke-super {p0, p1, p2}, $p/LocationRequester;->requestLocationUpdates(Landroid/content/Context;$l)V

    const-string v0, "network"

    invoke-virtual {p0, v0}, $p/ProviderRequester;->setCurrentProvider(Ljava/lang/String;)V

    invoke-virtual {p0}, $p/ProviderRequester;->stopTimer()V

    const-wide/16 v0, 0x1f40

    invoke-virtual {p0, v0, v1}, $p/ProviderRequester;->startTimer(J)V

$($blocks -join "`n")
    return-void
.end method
"@

    $sig = '.method public removeUpdates()V'
    Set-LwSmaliMethod (Join-Path $dir 'ProviderRequester.smali') $sig @"
$sig
    .locals 2

    # (lw-guard) callers cancel before the first request, when there is no listener yet.
    invoke-virtual {p0}, $p/ProviderRequester;->stopTimer()V

    iget-object v0, p0, $p/ProviderRequester;->locationManager:Landroid/location/LocationManager;

    if-eqz v0, :done

    iget-object v1, p0, $p/ProviderRequester;->mListener:$l

    if-eqz v1, :done

    :try_r
    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :end_r
    .catch Ljava/lang/Exception; {:try_r .. :end_r} :fail_r

    goto :done

    :fail_r
    move-exception v0

    :done
    invoke-super {p0}, $p/LocationRequester;->removeUpdates()V

    return-void
.end method
"@
}

# HMApplication.initObserver runs once at process start and gives up without contacts and
# call log permissions. On a fresh install the permission screen starts the process first,
# so retry later. Each hook is (file under decompiled\gearoplugin, method signature).
$Script:LwHmApp = 'Lcom/samsung/android/hostmanager/HMApplication;'
$Script:LwRetry = "invoke-static {}, $($Script:LwHmApp)->lwRetryInitObserver()V"
$Script:LwPermsSmali = 'smali_classes4\com\legacywearable\perm\LwPermsActivity.smali'
$lwHm = 'smali_classes3\com\samsung\android\hostmanager\service\HostManager.smali'
$lwCt = 'smali_classes2\com\samsung\accessory\goproviders\sacontact'
$Script:LwRetrySig = '.method public static lwRetryInitObserver()V'
$Script:LwHmAppSmali = 'smali_classes3\com\samsung\android\hostmanager\HMApplication.smali'
$Script:LwIuHm = 'smali_classes3\com\samsung\android\hostmanager\service\IUHostManager.smali'
$Script:LwRetryHooks = @(
    @($Script:LwPermsSmali, '.method private continueFlow()V'),
    @('smali_classes3\com\samsung\android\hostmanager\HMApplication$2.smali', '.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V'),
    @($lwHm, '.method public onCreate()V'),
    @($lwHm, '.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;'),
    @($lwHm, '.method public onStartCommand(Landroid/content/Intent;II)I'),
    @("$lwCt\SAContactB2ContactProviderImpl.smali", '.method private onCreate()V'),
    @("$lwCt\SAContactB2ContactProviderImpl.smali", '.method protected onServiceConnectionResponse(Lcom/samsung/android/sdk/accessory/SAPeerAgent;Lcom/samsung/android/sdk/accessory/SASocket;I)V'),
    @("$lwCt\sync\SAContactDBSyncManager.smali", '.method public static startSync(Landroid/content/Context;J)V')
)

function Get-LwMethodPattern([string]$Sig) {
    return '(?ms)^' + [regex]::Escape($Sig) + '\r?\n.*?^\.end method'
}

function Add-LwSmaliMethod([string]$Path, [string]$Sig, [string]$Body) {
    $text = [System.IO.File]::ReadAllText($Path)
    if ($text -match (Get-LwMethodPattern $Sig)) { Set-LwSmaliMethod $Path $Sig $Body }
    else { Write-LwText $Path ($text.TrimEnd() + "`n`n" + $Body.TrimEnd() + "`n") }
}

function Set-LwObserverRetry {
    $root = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin'
    $a = $Script:LwHmApp
    $sig = $Script:LwRetrySig
    Add-LwSmaliMethod (Join-Path $root $Script:LwHmAppSmali) $sig @"
$sig
    .locals 3

    # (lw-retry) mProfileObserver is registered last, so its presence means setup finished.
    sget-object v0, $a->mProfileObserver:Lcom/samsung/android/hostmanager/HMApplication`$ProfileChangeObserver;

    if-nez v0, :done

    sget-object v0, $a->mContext:Landroid/content/Context;

    if-eqz v0, :done

    # Hooks run on several threads; declared-synchronized alone would not lock.
    const-class v2, $a

    monitor-enter v2

    :try_o
    invoke-static {}, $a->initObserver()V
    :end_o
    .catchall {:try_o .. :end_o} :fail_o

    monitor-exit v2

    goto :done

    :fail_o
    move-exception v0

    monitor-exit v2

    const-string v1, "HMApplication"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method
"@

    $sig = '.method protected onDestroy()V'
    Add-LwSmaliMethod (Join-Path $root $Script:LwPermsSmali) $sig @"
$sig
    .locals 0

    # (lw-retry) permissions may have just been granted.
    $($Script:LwRetry)

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
"@

    $path = Join-Path $root $Script:LwIuHm
    $text = [System.IO.File]::ReadAllText($path)
    $new = $text.Replace("invoke-static {}, $a->initObserver()V", $Script:LwRetry)
    if ($new -ne $text) { Write-LwText $path $new }

    foreach ($h in $Script:LwRetryHooks) {
        $path = Join-Path $root $h[0]
        $text = [System.IO.File]::ReadAllText($path)
        $m = [regex]::Match($text, (Get-LwMethodPattern $h[1]))
        if (-not $m.Success) { throw "method not found: $($h[1]) in $path" }
        if ($m.Value.Contains($Script:LwRetry)) { continue }
        $body = ([regex]'(?m)^[ \t]*\.(locals|registers) \d+').Replace($m.Value, { param($r) "$($r.Value)`n`n    $($Script:LwRetry)" }, 1)
        if ($body -eq $m.Value) { throw "no register declaration in $($h[1])" }
        Write-LwText $path ($text.Substring(0, $m.Index) + $body + $text.Substring($m.Index + $m.Length))
    }
}

function Repair-LwIdentifiers {
    $root = Join-Path $Script:AndroidRoot 'decompiled'
    foreach ($app in $Script:LwApps) {
        $path = Join-Path $root "$app\AndroidManifest.xml"
        $text = [System.IO.File]::ReadAllText($path)
        $new = [regex]::Replace($text, '(?s)<receiver\b[^>]*?(?<!/)>.*?</receiver>', {
            param($r)
            $block = $r.Value
            if (([regex]::Match($block, 'android:name="([^"]+)"').Groups[1].Value) -notmatch $Script:LwReceivers) { return $block }
            foreach ($id in $Script:LwReconnect) {
                $add = "<action android:name=`"$id`"/>"
                $have = "<action android:name=`"$(Get-LwCounterpart $id)`"/>"
                if ($block.Contains($have) -and -not $block.Contains($add)) {
                    $block = $block.Replace($have, "$have`r`n                $add")
                }
            }
            return $block
        })
        if ($new -ne $text) { Write-LwText $path $new; Write-Host "  reconnected broadcasts in $app" }
    }
    $inv = Get-LwInventory
    foreach ($id in $Script:LwRestoreClasses) {
        if (-not $inv.Used.ContainsKey($id)) { continue }
        $real = Get-LwCounterpart $id
        if (-not $inv.Classes.Contains($real)) { throw "class not found: $real" }
        foreach ($file in $inv.Used[$id]) {
            Write-LwText $file ([System.IO.File]::ReadAllText($file).Replace("`"$id`"", "`"$real`""))
            Write-Host "  restored class name $real"
        }
    }
    Set-LwWeatherLocation
    Write-Host '  weather location uses Android providers'
    Set-LwObserverRetry
    Write-Host '  contacts observers retry after permissions are granted'
}

function Test-LwIdentifiers {
    $inv = Get-LwInventory
    $bad = @()
    foreach ($id in $inv.Used.Keys) {
        $other = Get-LwCounterpart $id
        $split = $inv.Actions.Contains($other) -and -not $inv.Actions.Contains($id)
        $brokenClass = $id.StartsWith('com.legacywearable.') -and $inv.Classes.Contains($other)
        if (-not ($split -or $brokenClass)) { continue }
        $ok = $false
        foreach ($k in $Script:LwAccepted.Keys) { if ($id -cmatch $k) { $ok = $true; break } }
        if (-not $ok) { $bad += "$id (used in $(Split-Path (@($inv.Used[$id])[0]) -Leaf))" }
    }
    foreach ($id in $Script:LwReconnect) {
        if (-not $inv.Actions.Contains($id)) { $bad += "$id is missing from the manifest" }
    }
    $contacts = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\accessory\goproviders\sacontact'
    if (Get-ChildItem -LiteralPath $contacts -Recurse -Filter *.smali | Select-String -Pattern 'legacy dual-stack|markSaContactJsonSent|pref_sa_contact_json_sent' -List) {
        $bad += 'old contacts workarounds are present; restore the stock sacontact smali'
    }
    $factory = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes3\com\samsung\android\weather\service\location\requester\LocationRequesterFactory.smali'
    if ([System.IO.File]::ReadAllText($factory).Contains('SLocationRequester')) { $bad += 'weather location still uses SLocation' }
    if (-not [System.IO.File]::ReadAllText((Join-Path (Split-Path $factory) 'ProviderRequester.smali')).Contains('(lw-guard)')) {
        $bad += 'weather removeUpdates has no null-listener guard'
    }
    $plug = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin'
    if ([System.IO.File]::ReadAllText((Join-Path $plug $Script:LwHmAppSmali)) -notmatch (Get-LwMethodPattern $Script:LwRetrySig)) {
        $bad += 'lwRetryInitObserver is missing from HMApplication'
    }
    if (-not [System.IO.File]::ReadAllText((Join-Path $plug $Script:LwIuHm)).Contains($Script:LwRetry)) {
        $bad += 'contacts observer retry missing in IUHostManager'
    }
    foreach ($h in $Script:LwRetryHooks + , @($Script:LwPermsSmali, '.method protected onDestroy()V')) {
        $m = [regex]::Match([System.IO.File]::ReadAllText((Join-Path $plug $h[0])), (Get-LwMethodPattern $h[1]))
        if (-not $m.Value.Contains($Script:LwRetry)) { $bad += "contacts observer retry missing in $($h[1])" }
    }
    if ($bad.Count) {
        throw ("Identifier check failed. Run scripts\Repair-LwIdentifiers.ps1 or review these:`n  " + ($bad -join "`n  "))
    }
    Write-Host 'Identifier check passed'
}

if (-not $Check) { Repair-LwIdentifiers }
Test-LwIdentifiers
