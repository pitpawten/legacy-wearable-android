# First-run runtime permission gate + BT getName soft-fail for sideload installs.
# Idempotent. Source: tools/lw-perm-helper/

. (Join-Path $PSScriptRoot '_common.ps1')

function Write-PermNote([string]$Message) {
    Write-Host "  [perms] $Message"
}

function Apply-LwRuntimePerms {
    Write-Host '=== Apply LW runtime permission gate ==='
    $plug = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin'
    $wear = Join-Path $Script:AndroidRoot 'decompiled\wearable'
    $acc = Join-Path $Script:AndroidRoot 'decompiled\accessory'
    $helperSmali = Join-Path $Script:AndroidRoot 'tools\lw-perm-helper\smali-out\com\legacywearable\perm'
    if (-not (Test-Path (Join-Path $helperSmali 'LwPermsActivity.smali'))) {
        throw "Compile tools/lw-perm-helper first (missing $helperSmali)"
    }

    # --- soft-fail already applied in SharedCommonUtils via direct edit; ensure marker ---
    $shared = Join-Path $plug 'smali_classes3\com\samsung\android\hostmanager\sharedlib\utils\SharedCommonUtils.smali'
    if (Test-Path $shared) {
        $t = [System.IO.File]::ReadAllText($shared)
        if ($t -notmatch 'getBTName skipped \(no BLUETOOTH_CONNECT\)') {
            Write-PermNote 'WARN: SharedCommonUtils SecurityException soft-fail marker missing — re-apply smali catch'
        } else {
            Write-PermNote 'SharedCommonUtils getBTName soft-fail present'
        }
    }

    function Install-PermHelperInto([string]$AppRoot, [string]$SmaliDirName) {
        $dst = Join-Path $AppRoot "$SmaliDirName\com\legacywearable\perm"
        New-Item -ItemType Directory -Force -Path $dst | Out-Null
        Get-ChildItem -LiteralPath $dst -Filter '*.smali' | Remove-Item -Force
        Copy-Item -Force (Join-Path $helperSmali '*.smali') $dst
        Write-PermNote "helper → $dst"
    }

    function Ensure-UsesPermission([string]$ManifestPath, [string[]]$Perms) {
        if (-not (Test-Path $ManifestPath)) { return }
        $m = [System.IO.File]::ReadAllText($ManifestPath)
        $added = @()
        foreach ($p in $Perms) {
            if ($m -match [regex]::Escape("android:name=`"$p`"")) { continue }
            $line = "    <uses-permission android:name=`"$p`"/>"
            if ($m -match '(?s)(<application\b)') {
                $m = $m -replace '(<application\b)', ($line + "`r`n    `$1")
                $added += $p
            }
        }
        if ($added.Count -gt 0) {
            [System.IO.File]::WriteAllText($ManifestPath, $m, [System.Text.UTF8Encoding]::new($false))
            Write-PermNote ("uses-permission + " + ($added -join ', '))
        }
    }

    function Remove-UsesPermission([string]$ManifestPath, [string[]]$Perms) {
        if (-not (Test-Path $ManifestPath)) { return }
        $m = [System.IO.File]::ReadAllText($ManifestPath)
        $names = ($Perms | ForEach-Object { [regex]::Escape($_) }) -join '|'
        $m2 = [regex]::Replace($m, '(?m)^[ \t]*<uses-permission(?:-sdk-23)?\b[^>]*android:name="(?:' + $names + ')"[^>]*/>[ \t]*\r?\n', '')
        if ($m2 -ne $m) {
            [System.IO.File]::WriteAllText($ManifestPath, $m2, [System.Text.UTF8Encoding]::new($false))
            Write-PermNote "removed unused uses-permission entries ($ManifestPath)"
        }
    }

    function Ensure-PermActivity([string]$ManifestPath, [string]$ProcessAttr) {
        if (-not (Test-Path $ManifestPath)) { return }
        $m = [System.IO.File]::ReadAllText($ManifestPath)
        if ($m -match 'com\.legacywearable\.perm\.LwPermsActivity') {
            Write-PermNote "manifest already has LwPermsActivity ($ManifestPath)"
            return
        }
        $proc = if ($ProcessAttr) { " android:process=`"$ProcessAttr`"" } else { '' }
        $block = @"
        <activity android:name="com.legacywearable.perm.LwPermsActivity" android:exported="true" android:excludeFromRecents="true" android:theme="@android:style/Theme.DeviceDefault.NoActionBar"$proc/>
"@
        if ($m -notmatch '</application>') { throw "No </application> in $ManifestPath" }
        $m2 = $m.Replace('</application>', $block + "`r`n    </application>")
        [System.IO.File]::WriteAllText($ManifestPath, $m2, [System.Text.UTF8Encoding]::new($false))
        Write-PermNote "manifest + LwPermsActivity ($ManifestPath)"
    }

    $criticalPerms = @(
        'android.permission.BLUETOOTH_CONNECT',
        'android.permission.BLUETOOTH_SCAN',
        'android.permission.BLUETOOTH_ADVERTISE',
        'android.permission.ACCESS_FINE_LOCATION',
        'android.permission.ACCESS_COARSE_LOCATION',
        'android.permission.POST_NOTIFICATIONS'
    )
    $phonePerms = @('android.permission.READ_PHONE_STATE', 'android.permission.READ_PHONE_NUMBERS')
    $smsPerms = @('android.permission.READ_SMS', 'android.permission.SEND_SMS', 'android.permission.RECEIVE_SMS')
    # Leftovers from Samsung's shared-UID layout; neither wearable nor accessory uses these.
    $unusedPerms = $smsPerms + @(
        'android.permission.RECEIVE_MMS',
        'android.permission.RECEIVE_WAP_PUSH',
        'android.permission.READ_CALL_LOG',
        'android.permission.WRITE_CALL_LOG',
        'android.permission.READ_CONTACTS',
        'android.permission.WRITE_CONTACTS',
        'android.permission.READ_CALENDAR',
        'android.permission.WRITE_CALENDAR',
        'android.permission.CALL_PHONE',
        'android.permission.USE_SIP'
    )

    # Soft-fail HostManagerInterface.getHostStatus SecurityException (phone number lookup on home cards)
    $hmi = Join-Path $plug 'smali_classes2\com\samsung\android\gearoplugin\HostManagerInterface.smali'
    if (Test-Path $hmi) {
        $ht = [System.IO.File]::ReadAllText($hmi)
        if ($ht -match 'getHostStatus soft-fail \(missing phone permission\)') {
            Write-PermNote 'HostManagerInterface.getHostStatus SecurityException soft-fail present'
        } elseif ($ht -match '(?s)(\.method public getHostStatus\(\)Lcom/samsung/android/hostmanager/aidl/DeviceInfo;.*?\.catch Landroid/os/RemoteException; \{:try_start_0 \.\. :try_end_0\} :catch_1\r?\n    \.catch Ljava/lang/NullPointerException; \{:try_start_0 \.\. :try_end_0\} :catch_0)') {
            $ht2 = $ht -replace '(?s)(\.method public getHostStatus\(\)Lcom/samsung/android/hostmanager/aidl/DeviceInfo;.*?\.catch Landroid/os/RemoteException; \{:try_start_0 \.\. :try_end_0\} :catch_1\r?\n    \.catch Ljava/lang/NullPointerException; \{:try_start_0 \.\. :try_end_0\} :catch_0)', {
                param($m)
                $m.Groups[1].Value + "`r`n    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2"
            }
            # Insert catch_2 handler before :goto_0 if not already present after catch_1 body
            if ($ht2 -notmatch ':catch_2') {
                $ht2 = $ht2 -replace '(:catch_1\r?\n    move-exception v0\r?\n\r?\n    \.line 1609\r?\n    invoke-virtual \{v0\}, Landroid/os/RemoteException;->printStackTrace\(\)V\r?\n\r?\n    ):goto_0', @'
$1goto :goto_0

    :catch_2
    move-exception v0

    sget-object v1, Lcom/samsung/android/gearoplugin/HostManagerInterface;->TAG:Ljava/lang/String;

    const-string v0, "getHostStatus soft-fail (missing phone permission) legacy dual-stack"

    invoke-static {v1, v0}, Lcom/samsung/android/gearoplugin/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
'@
            }
            if ($ht2 -ne $ht -and $ht2 -match 'getHostStatus soft-fail') {
                [System.IO.File]::WriteAllText($hmi, $ht2, [System.Text.UTF8Encoding]::new($false))
                Write-PermNote 'HostManagerInterface.getHostStatus + SecurityException soft-fail'
            } else {
                Write-PermNote 'WARN: could not auto-patch getHostStatus SecurityException catch'
            }
        } else {
            Write-PermNote 'WARN: getHostStatus pattern not matched for SecurityException soft-fail'
        }
    }

    # gearoplugin (main process — Setup can launch without ACCESS_UNIFIED_HOST_MANAGER)
    Install-PermHelperInto $plug 'smali_classes4'
    Ensure-UsesPermission (Join-Path $plug 'AndroidManifest.xml') ($criticalPerms + $phonePerms + $smsPerms)
    Ensure-PermActivity (Join-Path $plug 'AndroidManifest.xml') $null

    # watchmanager + accessory get the same gate for Setup's permission chain
    Install-PermHelperInto $wear 'smali'
    Ensure-UsesPermission (Join-Path $wear 'AndroidManifest.xml') ($criticalPerms + $phonePerms)
    Remove-UsesPermission (Join-Path $wear 'AndroidManifest.xml') $unusedPerms
    Ensure-PermActivity (Join-Path $wear 'AndroidManifest.xml') $null
    Install-PermHelperInto $acc 'smali'
    Ensure-UsesPermission (Join-Path $acc 'AndroidManifest.xml') $criticalPerms
    Remove-UsesPermission (Join-Path $acc 'AndroidManifest.xml') ($unusedPerms + $phonePerms)
    Ensure-PermActivity (Join-Path $acc 'AndroidManifest.xml') $null

    # Wearable had ACCESS_FINE_LOCATION maxSdkVersion=32 — strip so API 33+ can grant it
    $wearManifest = Join-Path $wear 'AndroidManifest.xml'
    if (Test-Path $wearManifest) {
        $wm = [System.IO.File]::ReadAllText($wearManifest)
        $wm2 = [regex]::Replace($wm,
            '<uses-permission android:maxSdkVersion="32" android:name="android\.permission\.ACCESS_FINE_LOCATION"/>',
            '<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>')
        if ($wm2 -ne $wm) {
            [System.IO.File]::WriteAllText($wearManifest, $wm2, [System.Text.UTF8Encoding]::new($false))
            Write-PermNote 'wearable ACCESS_FINE_LOCATION: removed maxSdkVersion=32'
        }
    }

    # HMRootActivity: gate at top of onCreate. Abort path MUST invoke-super before finish
    # (SuperNotCalledException if return-void before super — 2026-12-12 device finding).
    $hm = Join-Path $plug 'smali_classes2\com\samsung\android\gearoplugin\activity\HMRootActivity.smali'
    if (Test-Path $hm) {
        $h = [System.IO.File]::ReadAllText($hm)
        $gateOk = ($h -match 'LwRuntimePerms;->hasCritical') -and
                  ($h -match 'Must call super before finish') -and
                  ($h -match 'lw_next_activity')
        if ($gateOk) {
            Write-PermNote 'HMRootActivity perm gate present (super + re-entry)'
        } else {
            # Strip any older gate block between prologue and original TAG load
            if ($h -match 'LwRuntimePerms;->hasCritical') {
                $h = [regex]::Replace($h,
                    '(?s)(# Legacy first-run:.*?\:cond_lw_perms_ok\r?\n)',
                    '',
                    1)
                Write-PermNote 'stripped stale HMRoot perm gate for re-apply'
            }
            $needle = ".method protected onCreate(Landroid/os/Bundle;)V`r`n    .locals 9`r`n`r`n    .line 266"
            $idx = $h.IndexOf($needle)
            if ($idx -lt 0) {
                $needle = ".method protected onCreate(Landroid/os/Bundle;)V`n    .locals 9`n`n    .line 266"
                $idx = $h.IndexOf($needle)
            }
            if ($idx -lt 0) { throw "HMRoot onCreate prologue not found" }
            $insertAt = $idx + $needle.Length
            $gate = @"


    # Legacy first-run: request runtime perms before BT getName paths
    invoke-static {p0}, Lcom/legacywearable/perm/LwRuntimePerms;->hasCritical(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_lw_perms_ok

    # Must call super before finish — otherwise SuperNotCalledException
    invoke-super {p0, p1}, Lcom/samsung/android/gearoplugin/activity/HMKillableActivity;->onCreate(Landroid/os/Bundle;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/legacywearable/perm/LwPermsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "lw_open_watchmanager"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "lw_next_package"

    const-string v2, "com.legacywearable.gearoplugin"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "lw_next_activity"

    const-string v2, "com.samsung.android.gearoplugin.activity.HMRootActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/samsung/android/gearoplugin/activity/HMRootActivity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/activity/HMRootActivity;->finish()V

    return-void

    :cond_lw_perms_ok
"@
            $h2 = $h.Insert($insertAt, $gate)
            [System.IO.File]::WriteAllText($hm, $h2, [System.Text.UTF8Encoding]::new($false))
            Write-PermNote 'HMRootActivity → LwPermsActivity gate (super + re-entry)'
        }
    }

    # Soft-fail FGS start from Application.onCreate (Android 12+ background ban)
    $svc = Join-Path $plug 'smali_classes3\com\samsung\android\hostmanager\service\ServiceHelper.smali'
    if (Test-Path $svc) {
        $st = [System.IO.File]::ReadAllText($svc)
        if ($st -match 'showNotification FGS soft-fail') {
            Write-PermNote 'ServiceHelper.showNotification FGS soft-fail present'
        } elseif ($st -match 'invoke-virtual \{p0, v0\}, Landroid/content/Context;->startForegroundService\(Landroid/content/Intent;\)Landroid/content/ComponentName;') {
            $st2 = $st.Replace(
                @'
    .line 152
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0
'@.TrimEnd(),
                @'
    .line 152
    :try_start_fgs
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_fgs
    .catch Ljava/lang/Exception; {:try_start_fgs .. :try_end_fgs} :catch_fgs

    goto :goto_0

    :catch_fgs
    move-exception v0

    sget-object v1, Lcom/samsung/android/hostmanager/service/ServiceHelper;->TAG:Ljava/lang/String;

    const-string v0, "showNotification FGS soft-fail (legacy dual-stack)"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
'@.TrimEnd())
            if ($st2 -ne $st -and $st2 -match 'FGS soft-fail') {
                [System.IO.File]::WriteAllText($svc, $st2, [System.Text.UTF8Encoding]::new($false))
                Write-PermNote 'ServiceHelper.showNotification FGS soft-fail'
            } else {
                Write-PermNote 'WARN: could not patch ServiceHelper FGS soft-fail'
            }
        }
    }

    # HMRoot onDestroy: null-check mMainMenuDrawer (early perm-gate finish never inits drawer)
    if (Test-Path $hm) {
        $hd = [System.IO.File]::ReadAllText($hm)
        if ($hd -match 'cond_lw_drawer_ok') {
            Write-PermNote 'HMRoot onDestroy MainMenuDrawer null-check present'
        } elseif ($hd -match '(?s)(iget-object v0, p0, Lcom/samsung/android/gearoplugin/activity/HMRootActivity;->mMainMenuDrawer:Lcom/samsung/android/gearoplugin/activity/MainMenuDrawer;\r?\n\r?\n    invoke-virtual \{v0\}, Lcom/samsung/android/gearoplugin/activity/MainMenuDrawer;->destroy\(\)V\r?\n\r?\n    return-void\r?\n\.end method\r?\n\r?\n\.method protected onNewIntent)') {
            $hd2 = [regex]::Replace($hd,
                '(iget-object v0, p0, Lcom/samsung/android/gearoplugin/activity/HMRootActivity;->mMainMenuDrawer:Lcom/samsung/android/gearoplugin/activity/MainMenuDrawer;\r?\n\r?\n    )invoke-virtual \{v0\}, Lcom/samsung/android/gearoplugin/activity/MainMenuDrawer;->destroy\(\)V(\r?\n\r?\n    return-void\r?\n\.end method\r?\n\r?\n\.method protected onNewIntent)',
                "`$1if-eqz v0, :cond_lw_drawer_ok`r`n`r`n    invoke-virtual {v0}, Lcom/samsung/android/gearoplugin/activity/MainMenuDrawer;->destroy()V`r`n`r`n    :cond_lw_drawer_ok`$2",
                1)
            if ($hd2 -ne $hd) {
                [System.IO.File]::WriteAllText($hm, $hd2, [System.Text.UTF8Encoding]::new($false))
                Write-PermNote 'HMRoot onDestroy MainMenuDrawer null-check'
            }
        }
    }

    # HMLaunchActivity: STEALTH / Finishing pairing must not dial SAP without suite BT.
    # WM PermissionFragment only grants watchmanager — plugin+accessory can still be false.
    $hla = Join-Path $plug 'smali_classes2\com\samsung\android\gearoplugin\activity\HMLaunchActivity.smali'
    if (Test-Path $hla) {
        $hl = [System.IO.File]::ReadAllText($hla)
        if ($hl -match 'HMLaunch blocked: missing critical BT perms') {
            Write-PermNote 'HMLaunchActivity suite-perm gate present'
        } else {
            $hlNeedle = ".method protected onCreate(Landroid/os/Bundle;)V`r`n    .locals 4`r`n`r`n    .line 103"
            $hlIdx = $hl.IndexOf($hlNeedle)
            if ($hlIdx -lt 0) {
                $hlNeedle = ".method protected onCreate(Landroid/os/Bundle;)V`n    .locals 4`n`n    .line 103"
                $hlIdx = $hl.IndexOf($hlNeedle)
            }
            if ($hlIdx -lt 0) {
                Write-PermNote 'WARN: HMLaunch onCreate prologue not found for perm gate'
            } else {
                $hl = $hl.Replace($hlNeedle, ".method protected onCreate(Landroid/os/Bundle;)V`r`n    .locals 6`r`n`r`n    .line 103")
                # Insert after invoke-super so Activity contract is satisfied
                $superNeedle = "invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V"
                $superIdx = $hl.IndexOf($superNeedle)
                if ($superIdx -lt 0) {
                    Write-PermNote 'WARN: HMLaunch invoke-super not found for perm gate'
                } else {
                    $insertAt = $superIdx + $superNeedle.Length
                    $hlGate = @"


    # Legacy dual-stack: block Finishing pairing until gearoplugin + accessory critical BT
    invoke-static {p0}, Lcom/legacywearable/perm/LwRuntimePerms;->hasCritical(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_lw_hmlaunch_self_ok

    goto :cond_lw_hmlaunch_need_perms

    :cond_lw_hmlaunch_self_ok
    const-string v0, "com.legacywearable.accessory"

    invoke-static {p0, v0}, Lcom/legacywearable/perm/LwRuntimePerms;->packageHasCritical(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_lw_hmlaunch_perms_ok

    :cond_lw_hmlaunch_need_perms
    sget-object v0, Lcom/samsung/android/gearoplugin/activity/HMLaunchActivity;->TAG:Ljava/lang/String;

    const-string v1, "HMLaunch blocked: missing critical BT perms — LwPerms chain (no Finishing pairing)"

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.legacywearable.accessory"

    const-string v2, "com.legacywearable.perm.LwPermsActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "lw_open_watchmanager"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "lw_next_package"

    const-string v2, "com.legacywearable.gearoplugin"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "lw_next_activity"

    const-string v2, "com.legacywearable.perm.LwPermsActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "lw_chain_package"

    const-string v2, "com.legacywearable.gearoplugin"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "lw_chain_activity"

    const-string v2, "com.samsung.android.gearoplugin.activity.HMLaunchActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :try_start_lw_hmlaunch
    invoke-virtual {p0, v0}, Lcom/samsung/android/gearoplugin/activity/HMLaunchActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_lw_hmlaunch
    .catch Ljava/lang/Exception; {:try_start_lw_hmlaunch .. :try_end_lw_hmlaunch} :catch_lw_hmlaunch

    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/activity/HMLaunchActivity;->finish()V

    return-void

    :catch_lw_hmlaunch
    move-exception v0

    sget-object v1, Lcom/samsung/android/gearoplugin/activity/HMLaunchActivity;->TAG:Ljava/lang/String;

    const-string v2, "HMLaunch LwPerms redirect failed"

    invoke-static {v1, v2}, Lcom/samsung/android/gearoplugin/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/activity/HMLaunchActivity;->finish()V

    return-void

    :cond_lw_hmlaunch_perms_ok
"@
                    $hl2 = $hl.Insert($insertAt, $hlGate)
                    [System.IO.File]::WriteAllText($hla, $hl2, [System.Text.UTF8Encoding]::new($false))
                    Write-PermNote 'HMLaunchActivity → LwPerms gate before Finishing pairing'
                }
            }
        }
    }

    # SetupWizardConnectFragment: never manageConnectionInfo without critical BT (belt)
    $swc = Join-Path $plug 'smali_classes2\com\samsung\android\gearoplugin\activity\setupwizard\fragment\SetupWizardConnectFragment.smali'
    if (Test-Path $swc) {
        $swt = [System.IO.File]::ReadAllText($swc)
        if ($swt -match 'startConnection blocked: missing critical BT perms') {
            Write-PermNote 'SetupWizardConnectFragment startConnection gate present'
        } else {
            . (Join-Path $PSScriptRoot '_session-stubs.ps1')
            $swBody = @'
.method private startConnection()V
    .locals 4

    .line 790
    # Legacy dual-stack: do not dial HostManager while suite BT is missing
    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/activity/setupwizard/fragment/SetupWizardConnectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_sw_ctx

    return-void

    :cond_sw_ctx
    invoke-static {v0}, Lcom/legacywearable/perm/LwRuntimePerms;->hasCritical(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_sw_self_ok

    goto :cond_sw_need

    :cond_sw_self_ok
    const-string v1, "com.legacywearable.accessory"

    invoke-static {v0, v1}, Lcom/legacywearable/perm/LwRuntimePerms;->packageHasCritical(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_sw_ok

    :cond_sw_need
    sget-object v1, Lcom/samsung/android/gearoplugin/activity/setupwizard/fragment/SetupWizardConnectFragment;->TAG:Ljava/lang/String;

    const-string v2, "startConnection blocked: missing critical BT perms — LwPerms (no stuck Finishing pairing)"

    invoke-static {v1, v2}, Lcom/samsung/android/gearoplugin/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "com.legacywearable.accessory"

    const-string v3, "com.legacywearable.perm.LwPermsActivity"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v2, "lw_open_watchmanager"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v2, "lw_next_package"

    const-string v3, "com.legacywearable.gearoplugin"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "lw_next_activity"

    const-string v3, "com.legacywearable.perm.LwPermsActivity"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "lw_chain_package"

    const-string v3, "com.legacywearable.gearoplugin"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "lw_chain_activity"

    const-string v3, "com.samsung.android.gearoplugin.activity.HMLaunchActivity"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :try_start_sw
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_sw
    .catch Ljava/lang/Exception; {:try_start_sw .. :try_end_sw} :catch_sw

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void

    :catch_sw
    move-exception v1

    return-void

    :cond_sw_ok
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x17

    if-lt v0, v2, :cond_0

    invoke-direct {p0}, Lcom/samsung/android/gearoplugin/activity/setupwizard/fragment/SetupWizardConnectFragment;->checkSettingsDBIsRestored()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/samsung/android/gearoplugin/provider/SettingsDBRestoreUtil;->updateGearPluginSettingsDB()V

    invoke-static {}, Lcom/samsung/android/gearoplugin/HostManagerApplication;->getAppContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "isDBRestored"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/hostmanager/provider/Settings$System;->putInt(Landroid/content/Context;Ljava/lang/String;I)Z

    :cond_0
    invoke-direct {p0}, Lcom/samsung/android/gearoplugin/activity/setupwizard/fragment/SetupWizardConnectFragment;->checkSettingsDBIsRestoredUnderMOS()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/samsung/android/gearoplugin/provider/SettingsDBRestoreUtil;->updateGearPluginSettingsDBUnderMOS()V

    invoke-static {}, Lcom/samsung/android/gearoplugin/HostManagerApplication;->getAppContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "isDBRestoredUnderMOS"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/hostmanager/provider/Settings$System;->putInt(Landroid/content/Context;Ljava/lang/String;I)Z

    :cond_1
    iget-object v0, p0, Lcom/samsung/android/gearoplugin/activity/setupwizard/fragment/SetupWizardConnectFragment;->mHostManagerInterface:Lcom/samsung/android/gearoplugin/HostManagerInterface;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/samsung/android/gearoplugin/activity/setupwizard/fragment/SetupWizardConnectFragment;->mDeviceId:Ljava/lang/String;

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/gearoplugin/HostManagerInterface;->manageConnectionInfo(Ljava/lang/String;I)I

    :cond_2
    return-void
.end method
'@
            if (Set-SmaliMethodBody -Path $swc -MethodSig '.method private startConnection()V' -NewBody $swBody) {
                Write-PermNote 'SetupWizardConnectFragment.startConnection suite-perm gate'
            } else {
                Write-PermNote 'WARN: could not patch SetupWizardConnectFragment.startConnection'
            }
        }
    }

    # Soft-fail manufacturer-data read — SecurityException killed CM mid Finishing pairing
    $bdu = Join-Path $plug 'smali_classes3\com\samsung\android\hostmanager\connectionmanager\util\BluetoothDeviceUtil.smali'
    if (Test-Path $bdu) {
        $bd = [System.IO.File]::ReadAllText($bdu)
        if ($bd -match 'getManufacturerData soft-fail \(no BLUETOOTH_CONNECT\)') {
            Write-PermNote 'BluetoothDeviceUtil manufacturerData soft-fail present'
        } else {
            . (Join-Path $PSScriptRoot '_session-stubs.ps1')
            $bduBody = @'
.method private static isNeedToPutManufacturerData(Landroid/bluetooth/BluetoothDevice;)Z
    .locals 3

    const-string v0, "BluetoothDeviceUtil"

    const-string v1, "isNeedToPutManufacturerData"

    invoke-static {v0, v1}, Lcom/samsung/android/hostmanager/connectionmanager/util/DLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Lcom/samsung/android/app/watchmanager/plugin/libfactory/bluetooth/BluetoothDeviceFactory;->get()Lcom/samsung/android/app/watchmanager/plugin/libinterface/bluetooth/BluetoothDeviceInterface;

    move-result-object v2

    invoke-interface {v2, p0}, Lcom/samsung/android/app/watchmanager/plugin/libinterface/bluetooth/BluetoothDeviceInterface;->getManufacturerData(Landroid/bluetooth/BluetoothDevice;)[B

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, "getManufacturerData is null. so need to set"

    invoke-static {v0, p0}, Lcom/samsung/android/hostmanager/connectionmanager/util/DLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const-string p0, "getManufacturerData is not null."

    invoke-static {v0, p0}, Lcom/samsung/android/hostmanager/connectionmanager/util/DLog;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    return v1

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    return v1

    :catch_1
    move-exception p0

    const-string p0, "getManufacturerData soft-fail (no BLUETOOTH_CONNECT) legacy dual-stack"

    invoke-static {v0, p0}, Lcom/samsung/android/hostmanager/connectionmanager/util/DLog;->w(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method
'@
            if (Set-SmaliMethodBody -Path $bdu -MethodSig '.method private static isNeedToPutManufacturerData(Landroid/bluetooth/BluetoothDevice;)Z' -NewBody $bduBody) {
                Write-PermNote 'BluetoothDeviceUtil.getManufacturerData SecurityException soft-fail'
            } else {
                Write-PermNote 'WARN: could not patch BluetoothDeviceUtil manufacturerData'
            }
        }
    }

    . (Join-Path $PSScriptRoot '_session-stubs.ps1')

    # PermissionHelper: soft-skip post-pair gauntlet (Manager one-bite; defer BG location; SMS soft)
    $ph = Join-Path $plug 'smali_classes3\com\samsung\android\gearoplugin\util\PermissionHelper.smali'
    if (Test-Path $ph) {
        $pt = [System.IO.File]::ReadAllText($ph)
        if ($pt -match 'checkForPermissionNeedToGuide soft-skip') {
            Write-PermNote 'PermissionHelper.checkForPermissionNeedToGuide soft-skip present'
        } else {
            $guideBody = @'
.method public checkForPermissionNeedToGuide(Z)V
    .locals 2

    sget-object v0, Lcom/samsung/android/gearoplugin/util/PermissionHelper;->TAG:Ljava/lang/String;

    const-string v1, "checkForPermissionNeedToGuide soft-skip (Manager one-bite; defer BG location) legacy dual-stack"

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
'@
            if (Set-SmaliMethodBody -Path $ph -MethodSig '.method public checkForPermissionNeedToGuide(Z)V' -NewBody $guideBody) {
                Write-PermNote 'PermissionHelper.checkForPermissionNeedToGuide soft-skip'
            } else {
                Write-PermNote 'WARN: could not patch checkForPermissionNeedToGuide'
            }
        }

        $pt = [System.IO.File]::ReadAllText($ph)
        if ($pt -match 'showPermissionDialogBox soft-skip') {
            Write-PermNote 'PermissionHelper.showPermissionDialogBox soft-skip present'
        } else {
            $boxBody = @'
.method public showPermissionDialogBox(Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    # Soft-skip: Manager one-bite already asked; do not bark SMS / Settings deny sheets
    sget-object v0, Lcom/samsung/android/gearoplugin/util/PermissionHelper;->TAG:Ljava/lang/String;

    const-string v1, "showPermissionDialogBox soft-skip (Manager one-bite; SMS soft) legacy dual-stack"

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/samsung/android/gearoplugin/util/PermissionHelper;->changeState(I)V

    return-void
.end method
'@
            if (Set-SmaliMethodBody -Path $ph -MethodSig '.method public showPermissionDialogBox(Ljava/util/ArrayList;)V' -NewBody $boxBody) {
                Write-PermNote 'PermissionHelper.showPermissionDialogBox soft-skip'
            } else {
                Write-PermNote 'WARN: could not patch showPermissionDialogBox'
            }
        }
    }

    # PermissionsUtil: never use MANAGE_APP_PERMISSION (needs GRANT_RUNTIME_PERMISSIONS)
    $pu = Join-Path $plug 'smali_classes3\com\samsung\android\gearoplugin\util\PermissionsUtil.smali'
    if (Test-Path $pu) {
        $put = [System.IO.File]::ReadAllText($pu)
        if ($put -match 'APPLICATION_DETAILS_SETTINGS \(no GRANT_RUNTIME\)') {
            Write-PermNote 'PermissionsUtil location Settings → App info present'
        } else {
            $locBody = @'
.method public static getIntentForStartLocationPermissionPage(Landroid/content/Context;)Landroid/content/Intent;
    .locals 3

    sget-object v0, Lcom/samsung/android/gearoplugin/util/PermissionsUtil;->TAG:Ljava/lang/String;

    const-string v1, "getIntentForStartLocationPermissionPage → APPLICATION_DETAILS_SETTINGS (no GRANT_RUNTIME) legacy dual-stack"

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_pkg

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    goto :goto_pkg

    :cond_pkg
    const-string p0, "com.legacywearable.gearoplugin"

    :goto_pkg
    const-string v1, "package"

    const/4 v2, 0x0

    invoke-static {v1, p0, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 p0, 0x10000000

    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    return-object v0
.end method
'@
            if (Set-SmaliMethodBody -Path $pu -MethodSig '.method public static getIntentForStartLocationPermissionPage(Landroid/content/Context;)Landroid/content/Intent;' -NewBody $locBody) {
                Write-PermNote 'PermissionsUtil location Settings → App info'
            } else {
                Write-PermNote 'WARN: could not patch getIntentForStartLocationPermissionPage'
            }
        }
    }

    # HMRootActivity: skip stock “Updates to Legacy Wearable policies” TOS gate
    $hm = Join-Path $plug 'smali_classes2\com\samsung\android\gearoplugin\activity\HMRootActivity.smali'
    if (Test-Path $hm) {
        $ht = [System.IO.File]::ReadAllText($hm)
        if ($ht -match 'checkShowAgreementPopup soft-skip') {
            Write-PermNote 'HMRootActivity.checkShowAgreementPopup soft-skip present'
        } else {
            $agrBody = @'
.method private checkShowAgreementPopup()V
    .locals 2

    sget-object v0, Lcom/samsung/android/gearoplugin/activity/HMRootActivity;->TAG:Ljava/lang/String;

    const-string v1, "checkShowAgreementPopup soft-skip (no Legacy policies dialog) legacy dual-stack"

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
'@
            if (Set-SmaliMethodBody -Path $hm -MethodSig '.method private checkShowAgreementPopup()V' -NewBody $agrBody) {
                Write-PermNote 'HMRootActivity.checkShowAgreementPopup soft-skip'
            } else {
                Write-PermNote 'WARN: could not patch checkShowAgreementPopup'
            }
        }
    }

    Write-Host '=== LW runtime perms apply complete ==='
}

if ($MyInvocation.InvocationName -ne '.' -and $MyInvocation.Line -notmatch '^\s*\.') {
    Apply-LwRuntimePerms
}
