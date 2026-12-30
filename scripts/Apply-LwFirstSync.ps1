# Keeps the first sync after pairing from repeating itself and holds the
# "Finishing pairing" screen until that sync is done.
#   Apply-LwFirstSync.ps1          compile the helper, apply fixes, then verify
#   Apply-LwFirstSync.ps1 -Check   verify only (run by 03-build-and-sign.ps1)

param([switch]$Check)

$ErrorActionPreference = 'Stop'
if (-not $Script:AndroidRoot) { . (Join-Path $PSScriptRoot '_common.ps1') }

$plug = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin'
$hmDir = 'smali_classes3\com\samsung\android\hostmanager'
$hm = 'Lcom/samsung/android/hostmanager'
$helper = 'Lcom/legacywearable/sync/LwFirstSync;'
$helperDir = Join-Path $plug 'smali_classes4\com\legacywearable\sync'
$str = 'Ljava/lang/String;'
$wiz = 'Lcom/samsung/android/gearoplugin/activity/setupwizard/fragment/SetupWizardConnectFragment;'
$sock = "$hm/connection/HMSAPSASocket;"
$buf = 'Ljava/io/ByteArrayOutputStream;'

$mdec = "    invoke-direct {p0, p1, v0}, $hm/jsoncontroller/ConnectionExchangeJSONReceiver;->updateMDECContentProvider($str$str)V"
$dispatch = "    invoke-virtual {p1, p3, p2}, $hm/jsoncontroller/JSONController;->onDataAvailable($str$str)Z"
$send = ".method public sendNotSecureMessage($str)V`n    .locals 7"
$retry = "    sput v0, $wiz->sDisconnectSoftRetry:I"
$err1 = "    iget-object p1, p0, $sock->out:$buf`n`n    if-eqz p1, :cond_2"
$err2 = "    .catchall {:try_start_8 .. :try_end_8} :catchall_1"
$ctFile = 'smali_classes2\com\samsung\accessory\goproviders\sacontact\SAContactB2ContactProviderImpl.smali'
$ct = 'Lcom/samsung/accessory/goproviders/sacontact'
$ctImpl = "$ct/SAContactB2ContactProviderImpl;"
$ctTask = "$ct/sync/SAContactSyncTask;"
$ctInit = "    invoke-static {v7}, $ct/utils/SAContactB2Utils;->setForceResetFlag(Z)V`n`n    goto/16 :goto_13"
$ctPrep = ".method private initPrepareContactModelBuilder()V"

# Each patch: file, original text, replacement. Replacements are applied once.
$patches = @(
    # The mdec provider rejects this package. End the handler normally so the caller
    # finishes its own bookkeeping. The steps after this call have never run in this
    # suite and include resetting notification data, so they stay skipped.
    @("$hmDir\jsoncontroller\ConnectionExchangeJSONReceiver.smali", $mdec, @"
    :lw_try
$mdec
    :lw_end
    .catch Ljava/lang/Exception; {:lw_try .. :lw_end} :lw_fail

    goto :lw_ok

    :lw_fail
    move-exception v0

    invoke-static {p1}, $hm/service/HMSAPProviderService;->resetReadyForRestoreTimer($str)V

    return-void

    :lw_ok
"@),
    # A failed handler must not leave its data in the buffer for the next message.
    @("$hmDir\connection\HMSAPSASocket.smali", $err1, "    iput-object v6, p0, $sock->out:$buf`n`n$err1"),
    @("$hmDir\connection\HMSAPSASocket.smali", $err2, "$err2`n`n    iput-object v6, p0, $sock->out:$buf"),
    @("$hmDir\service\HMSAPProviderService.smali", $dispatch, "$dispatch`n`n    invoke-static {p3, p2}, $helper->onReceived($str$str)V"),
    @("$hmDir\service\JSONSender.smali", $send, @"
$send

    invoke-static {p1}, $helper->dropDuplicate($str)Z

    move-result v0

    if-eqz v0, :lw_send

    return-void

    :lw_send
"@),
    @('smali_classes2\com\samsung\android\gearoplugin\activity\setupwizard\fragment\SetupWizardConnectFragment.smali', $retry, @"
$retry

    iget-object v0, p0, $wiz->mActivity:Landroid/app/Activity;

    iget-object v1, p0, $wiz->mDeviceId:$str

    iget-object v2, p0, $wiz->mText:Landroid/widget/TextView;

    iget-object v3, p0, $wiz->mTutorialButton:Landroid/widget/Button;

    invoke-static {p0, v0, v1, v2, v3}, $helper->hold(Ljava/lang/Object;Landroid/app/Activity;${str}Landroid/widget/TextView;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :lw_go

    return-void

    :lw_go
"@),
    # Stock starts the contacts cache fill before the device registry reports the watch
    # as connected, so the first sync sends an empty list. Start the fill once the watch
    # asks for that first sync; the cache observer then delivers the contacts.
    @($ctFile, $ctInit, "    invoke-direct {v1}, $ctImpl->lwStartCacheSync()V`n`n$ctInit"),
    @($ctFile, $ctPrep, @"
.method private lwStartCacheSync()V
    .locals 3

    :try_start_0
    invoke-static {}, $ct/utils/SAContactB2Utils;->isSupportCacheDB()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "LwFirstSync"

    const-string v1, "starting contacts cache sync"

    invoke-static {v0, v1}, Landroid/util/Log;->i(${str}${str})I

    iget-object v0, p0, $ctImpl->mContactSyncTask:$ctTask

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_0
    new-instance v0, $ctTask

    iget-object v1, p0, $ctImpl->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, $ctTask-><init>(Landroid/content/Context;)V

    iput-object v0, p0, $ctImpl->mContactSyncTask:$ctTask

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

$ctPrep
"@)
)

function Read-Smali([string]$Rel) { [System.IO.File]::ReadAllText((Join-Path $plug $Rel)) }
function Norm([string]$s, [string]$nl) { $s.Replace("`r`n", "`n").Replace("`n", $nl) }

if (-not $Check) {
    $src = Join-Path $Script:AndroidRoot 'tools\lw-sync-helper\src\com\legacywearable\sync\LwFirstSync.java'
    $jar = 'C:\Android\Sdk\platforms\android-36\android.jar'
    $tmp = Join-Path $env:TEMP 'lw-sync-build'
    if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
    New-Item -ItemType Directory -Force "$tmp\classes", "$tmp\dex" | Out-Null
    & javac --release 8 -nowarn -encoding UTF-8 -classpath $jar -d "$tmp\classes" $src
    if ($LASTEXITCODE) { throw 'javac failed' }
    $classes = @(Get-ChildItem "$tmp\classes" -Recurse -Filter *.class | ForEach-Object FullName)
    & 'C:\Android\Sdk\build-tools\36.0.0\d8.bat' --min-api 26 --lib $jar --output "$tmp\dex" @classes
    if ($LASTEXITCODE) { throw 'd8 failed' }
    & java -jar (Join-Path $Script:AndroidRoot 'bin\baksmali.jar') disassemble --output "$tmp\smali" "$tmp\dex\classes.dex"
    if ($LASTEXITCODE) { throw 'baksmali failed' }
    if (Test-Path $helperDir) { Remove-Item $helperDir -Recurse -Force }
    Copy-Item "$tmp\smali\com\legacywearable\sync" $helperDir -Recurse
}

$missing = @()
if (-not (Test-Path (Join-Path $helperDir 'LwFirstSync.smali'))) { $missing += 'LwFirstSync helper' }
foreach ($p in $patches) {
    $text = Read-Smali $p[0]
    $nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
    $old = Norm $p[1] $nl
    $new = (Norm $p[2] $nl).TrimEnd()
    if ($text.Contains($new)) { continue }
    if ($Check) { $missing += $p[0]; continue }
    $at = $text.IndexOf($old)
    if ($at -lt 0 -or $text.IndexOf($old, $at + 1) -ge 0) { throw "patch site not unique in $($p[0]): $old" }
    $text = $text.Substring(0, $at) + $new + $text.Substring($at + $old.Length)
    [System.IO.File]::WriteAllText((Join-Path $plug $p[0]), $text, [System.Text.UTF8Encoding]::new($false))
}
if ($missing) { throw ("First-sync patches missing. Run scripts\Apply-LwFirstSync.ps1:`n  " + ($missing -join "`n  ")) }
Write-Host 'First-sync check passed'
