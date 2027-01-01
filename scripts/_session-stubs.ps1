# Idempotent session stubs + product polish applied after 02 package rewrite.
# Dot-sourced from 02-decompile-and-patch.ps1, or run:
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\_session-stubs.ps1
# Requires $Script:AndroidRoot (from _common.ps1).

$ErrorActionPreference = 'Stop'

# TABLED 2026-11-25: Samsung Pay companion path is encoded below for resume but
# default-off so Fold rebuilds do not apply Pay pipeline deltas. Flip to $true
# only when un-tabling docs/rfe-samsung-pay.md (see docs/rfe-checklist.md).
$script:ApplySamsungPayStubs = $false

function Write-StubNote([string]$Msg) { Write-Host "  stub: $Msg" }

function Set-SmaliMethodBody {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [Parameter(Mandatory = $true)][string]$MethodSig, # e.g. '.method public static isEOSPackage(Ljava/lang/String;)Z'
        [Parameter(Mandatory = $true)][string]$NewBody     # full method including .method / .end method
    )
    if (-not (Test-Path -LiteralPath $Path)) {
        Write-StubNote "skip missing $Path"
        return $false
    }
    $text = [System.IO.File]::ReadAllText($Path)
    $escaped = [regex]::Escape($MethodSig)
    $pattern = "(?ms)$escaped.*?^\.end method"
    if ($text -notmatch $pattern) {
        Write-StubNote "method not found: $MethodSig in $Path"
        return $false
    }
    $updated = [regex]::Replace($text, $pattern, {
            param($m)
            $NewBody.TrimEnd() + "`r`n"
        }, 1)
    if ($updated -eq $text) { return $false }
    [System.IO.File]::WriteAllText($Path, $updated, [System.Text.UTF8Encoding]::new($false))
    return $true
}

function Repair-LeftoverPackageIdFields {
    param([string]$RootDir)
    $files = Get-ChildItem -LiteralPath $RootDir -Recurse -Filter *.smali -File
    $changedFiles = 0
    $changedLines = 0
    foreach ($f in $files) {
        $text = [System.IO.File]::ReadAllText($f.FullName)
        $lines = $text -split "`n", -1
        $changed = $false
        for ($i = 0; $i -lt $lines.Count; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*\.field .*=\s*"com\.samsung\.(android\.app\.watchmanager|android\.gearoplugin|accessory)') {
                $newLine = $line.
                    Replace('com.samsung.android.app.watchmanager', 'com.legacywearable.watchmanager').
                    Replace('com.samsung.android.gearoplugin', 'com.legacywearable.gearoplugin').
                    Replace('com.samsung.accessory', 'com.legacywearable.accessory')
                # Restore longer accessory Java FQCNs that must stay on Old package
                # Keep in sync with Protect-LongerAccessoryPackages in 02-decompile-and-patch.ps1.
                # Longer / more specific prefixes first where order matters.
                $newLine = $newLine.
                    Replace('com.legacywearable.accessory.sawebproxy.service', 'com.samsung.accessory.sawebproxy.service').
                    Replace('com.legacywearable.accessory.goproviders', 'com.samsung.accessory.goproviders').
                    Replace('com.legacywearable.accessory.saproviders', 'com.samsung.accessory.saproviders').
                    Replace('com.legacywearable.accessory.safiletransfer', 'com.samsung.accessory.safiletransfer').
                    Replace('com.legacywearable.accessory.sawebproxy', 'com.samsung.accessory.sawebproxy').
                    Replace('com.legacywearable.accessory.wmanager', 'com.samsung.accessory.wmanager').
                    Replace('com.legacywearable.accessory.fridaymgr', 'com.samsung.accessory.fridaymgr').
                    Replace('com.legacywearable.accessory.atticmgr', 'com.samsung.accessory.atticmgr').
                    Replace('com.legacywearable.accessory.berrymgr', 'com.samsung.accessory.berrymgr').
                    Replace('com.legacywearable.accessory.popcornmgr', 'com.samsung.accessory.popcornmgr').
                    Replace('com.legacywearable.accessory.neobeanmgr', 'com.samsung.accessory.neobeanmgr').
                    Replace('com.legacywearable.accessory.triathlonmgr', 'com.samsung.accessory.triathlonmgr').
                    Replace('com.legacywearable.accessory.beansmgr', 'com.samsung.accessory.beansmgr').
                    Replace('com.legacywearable.accessory.pearlmgr', 'com.samsung.accessory.pearlmgr').
                    Replace('com.legacywearable.accessory.zenithmgr', 'com.samsung.accessory.zenithmgr').
                    Replace('com.legacywearable.accessory.services', 'com.samsung.accessory.services').
                    Replace('com.legacywearable.accessory.platform', 'com.samsung.accessory.platform').
                    Replace('com.legacywearable.accessory.server', 'com.samsung.accessory.server').
                    Replace('com.legacywearable.accessory.session', 'com.samsung.accessory.session').
                    Replace('com.legacywearable.accessory.discovery', 'com.samsung.accessory.discovery').
                    Replace('com.legacywearable.accessory.receivers', 'com.samsung.accessory.receivers').
                    Replace('com.legacywearable.accessory.utils', 'com.samsung.accessory.utils').
                    Replace('com.legacywearable.accessory.api', 'com.samsung.accessory.api').
                    Replace('com.legacywearable.accessory.samlugin', 'com.samsung.accessory.samlugin')
                if ($newLine -ne $line) {
                    $lines[$i] = $newLine
                    $changed = $true
                    $changedLines++
                }
            }
        }
        if ($changed) {
            [System.IO.File]::WriteAllText($f.FullName, ($lines -join "`n"), [System.Text.UTF8Encoding]::new($false))
            $changedFiles++
        }
    }
    Write-StubNote "repaired $changedLines leftover package-id .field lines in $changedFiles files under $(Split-Path $RootDir -Leaf)"
}

function Apply-WearableStubs {
    $root = Join-Path $Script:AndroidRoot 'decompiled\wearable'

    # EOS bypass
    $pu = Join-Path $root 'smali\com\samsung\android\app\twatchmanager\util\PlatformUtils.smali'
    if (Set-SmaliMethodBody -Path $pu -MethodSig '.method public static isEOSPackage(Ljava/lang/String;)Z' -NewBody @'
.method public static isEOSPackage(Ljava/lang/String;)Z
    .locals 1

    # Legacy dual-stack: never treat Gear plugin as EOS on post-2024 phones
    # (Fold 7 SDK >= Gear S3 eosStartSdkVersion 34 would otherwise exitActivity + drop bond)
    const/4 p0, 0x0

    return p0
.end method
'@) { Write-StubNote 'isEOSPackage -> false' }

    # Custom binary gate
    $text = [System.IO.File]::ReadAllText($pu)
    if ($text -match 'isSamsungDeviceWithCustomBinary' -and $text -notmatch 'patched always false') {
        # leave existing body if already patched elsewhere; force via marker search
    }
    if ($text -match '(?ms)\.method public static isSamsungDeviceWithCustomBinary\(\)Z.*?^\.end method') {
        $new = @'
.method public static isSamsungDeviceWithCustomBinary()Z
    .locals 3

    # Legacy dual-stack: re-signed APKs lack privileged install permission on stock Samsung.
    const-string v0, "tUHM:PlatformUtils"

    const-string v2, "isSamsungDeviceWithCustomBinary, patched always false"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0
.end method
'@
        if (Set-SmaliMethodBody -Path $pu -MethodSig '.method public static isSamsungDeviceWithCustomBinary()Z' -NewBody $new) {
            Write-StubNote 'isSamsungDeviceWithCustomBinary -> false'
        }
    }

    # RemoveTaskChecker: finish shell AFTER plugin is up (clears black orphan in Recents).
    # startCheck restored; stop() uses finishAndRemoveTask.
    $rtc = Join-Path $root 'smali\com\samsung\android\app\watchmanager\setupwizard\utils\RemoveTaskChecker.smali'
    $rtcText = [System.IO.File]::ReadAllText($rtc)
    if ($rtcText -match 'startCheck_DISABLED') {
        # Point startCheck at the preserved original implementation
        $startStub = @'
.method public final startCheck(Landroid/app/Activity;)V
    .locals 1

    # Legacy dual-stack: finish watchmanager shell once plugin task is alive (clears black orphan).
    # Original body preserved as startCheck_DISABLED.
    invoke-virtual {p0, p1}, Lcom/samsung/android/app/watchmanager/setupwizard/utils/RemoveTaskChecker;->startCheck_DISABLED(Landroid/app/Activity;)V

    return-void
.end method
'@
        if (Set-SmaliMethodBody -Path $rtc -MethodSig '.method public final startCheck(Landroid/app/Activity;)V' -NewBody $startStub) {
            Write-StubNote 'RemoveTaskChecker.startCheck restored via DISABLED'
        }
    }
    $stopBody = @'
.method private final stop(Landroid/app/Activity;)V
    .locals 1

    # Legacy dual-stack: remove blank watchmanager task from Recents after plugin takes over.
    if-eqz p1, :cond_done

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_done

    invoke-virtual {p1}, Landroid/app/Activity;->finishAndRemoveTask()V

    :cond_done
    return-void
.end method
'@
    if (Set-SmaliMethodBody -Path $rtc -MethodSig '.method private final stop(Landroid/app/Activity;)V' -NewBody $stopBody) {
        Write-StubNote 'RemoveTaskChecker.stop -> finishAndRemoveTask'
    }

    # Samsung Pay companion bind (TABLED - gated). See $script:ApplySamsungPayStubs.
    if ($script:ApplySamsungPayStubs) {
        # Companion binds PLUGIN_INFO_SERVICE via convertImplicitToExplicitIntent
        # (first ResolveInfo). Dual-stack puts legacy watchmanager first, but companion only
        # holds stock ACCESS_UNIFIED_HOST_MANAGER → SecurityException / "bind error".
        # Keep declaring the *legacy* permission (avoid DUPLICATE_PERMISSION vs stock), but
        # require the *stock* permission on PluginInfoProvideService so the Samsung-signed
        # companion can bind without re-signing.
        $wmManifest = Join-Path $root 'AndroidManifest.xml'
        if (Test-Path -LiteralPath $wmManifest) {
            $m = [System.IO.File]::ReadAllText($wmManifest)
            $stockHm = 'com.samsung.android.hostmanager.permission.ACCESS_UNIFIED_HOST_MANAGER'
            $legacyHm = 'com.legacywearable.android.hostmanager.permission.ACCESS_UNIFIED_HOST_MANAGER'
            $svcPattern = 'android:name="com\.samsung\.android\.app\.twatchmanager\.plugininfoservice\.PluginInfoProvideService"[^>]*android:permission="[^"]*"'
            if ($m -match $svcPattern) {
                $m2 = [regex]::Replace($m,
                    '(android:name="com\.samsung\.android\.app\.twatchmanager\.plugininfoservice\.PluginInfoProvideService"[^>]*android:permission=")[^"]*(")',
                    "`${1}$stockHm`${2}", 1)
                if ($m2 -ne $m) {
                    [System.IO.File]::WriteAllText($wmManifest, $m2, [System.Text.UTF8Encoding]::new($false))
                    Write-StubNote 'PluginInfoProvideService permission -> stock ACCESS_UNIFIED_HOST_MANAGER (Pay companion bind)'
                } elseif ($m -match [regex]::Escape("PluginInfoProvideService") -and $m -match [regex]::Escape("android:permission=`"$stockHm`"")) {
                    Write-StubNote 'PluginInfoProvideService already requires stock ACCESS_UNIFIED_HOST_MANAGER'
                }
            } else {
                Write-StubNote 'WARNING: PluginInfoProvideService permission attr not found'
            }
            # Do not rewrite the <permission android:name=...> declaration to stock (DUPLICATE_PERMISSION).
            if ($m -notmatch [regex]::Escape("permission android:name=`"$legacyHm`"")) {
                Write-StubNote 'WARNING: legacy ACCESS_UNIFIED_HOST_MANAGER declaration missing (expected for dual-stack)'
            }
        }
    }

    Repair-LeftoverPackageIdFields $root
}

function Apply-WatchFacePreviewSeedFix {
    # Stock copyFolder only recopied DownLoad=false faces when the PNG already existed,
    # so missing previews after re-pair never healed from APK assets.
    $path = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes3\com\samsung\android\hostmanager\utils\ClockUtils.smali'
    if (Test-Path $path) {
        $t = [System.IO.File]::ReadAllText($path)
        if ($t -match 'always seed missing preview PNGs') {
            Write-StubNote 'WatchFace preview seed fix present (copyFolder)'
        } else {
            $old = @'
    invoke-static {v0, v3}, Lcom/samsung/android/hostmanager/utils/ClockUtils;->isRequiredToCopyAssetImage(Ljava/util/ArrayList;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_2

    .line 967
    :cond_1
'@
            $new = @'
    # Legacy dual-stack: always seed missing preview PNGs from APK assets.
    # Stock logic only recopied DownLoad=false faces when the file already existed,
    # so blanks after re-pair never healed.
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 967
    :cond_1
'@
            if ($t.Contains($old)) {
                [System.IO.File]::WriteAllText($path, $t.Replace($old, $new))
                Write-StubNote 'WatchFace preview seed fix applied (copyFolder)'
            } else {
                Write-StubNote 'WatchFace preview seed fix: expected smali block not found'
            }
        }
    }

    foreach ($rel in @(
        'assets\Category_watchface_s3\CategoryListVersion.txt',
        'assets\Category_watchface_sport\CategoryListVersion.txt'
    )) {
        $vf = Join-Path $Script:AndroidRoot ("decompiled\gearoplugin\$rel")
        if (Test-Path $vf) {
            $cur = ([System.IO.File]::ReadAllText($vf)).Trim()
            if ($cur -match '^\d+$' -and [int]$cur -lt 6) {
                [System.IO.File]::WriteAllText($vf, "06`n")
                Write-StubNote ("bumped {0} to 06 for asset re-seed" -f $rel)
            }
        }
    }

    $mwf = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\android\gearoplugin\activity\clocks\watchfacecategory\MyWatchFaceListFragment.smali'
    if (Test-Path $mwf) {
        $mt = [System.IO.File]::ReadAllText($mwf)
        if ($mt -match 'seeded Category_watchface assets for missing previews') {
            Write-StubNote 'MyWatchFaceListFragment preview seed present'
        } else {
            Write-StubNote 'MyWatchFaceListFragment preview seed MISSING from tree - restore before ship'
        }
    }

    # Per-item seed + Android 15 SIGBUS-safe Glide path (must stay in durable tree).
    $cu = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\android\gearoplugin\activity\clocks\watchfacecategory\CategoryUtils.smali'
    if (Test-Path $cu) {
        $cut = [System.IO.File]::ReadAllText($cu)
        if ($cut -match 'ensureWatchfacePreviewFromAssets' -and $cut -match 'Already on disk => skip') {
            Write-StubNote 'CategoryUtils.ensureWatchfacePreviewFromAssets present (exists-check correct)'
        } elseif ($cut -match 'ensureWatchfacePreviewFromAssets') {
            # Fix inverted exists early-exit if a fresh decompile reintroduced it.
            $bad = "invoke-virtual {v0}, Ljava/io/File;->exists()Z`r`n`r`n    move-result v1`r`n`r`n    if-eqz v1, :cond_done"
            $good = "invoke-virtual {v0}, Ljava/io/File;->exists()Z`r`n`r`n    move-result v1`r`n`r`n    # Already on disk => skip. Missing => seed from APK assets.`r`n    if-nez v1, :cond_done"
            $bad2 = $bad -replace "`r`n", "`n"
            $good2 = $good -replace "`r`n", "`n"
            $norm = $cut -replace "`r`n", "`n"
            if ($norm.Contains($bad2)) {
                [System.IO.File]::WriteAllText($cu, ($norm.Replace($bad2, $good2) -replace "`n", "`r`n"))
                Write-StubNote 'CategoryUtils ensure exists-check corrected (if-nez)'
            } else {
                Write-StubNote 'CategoryUtils.ensureWatchfacePreviewFromAssets present (verify exists-check manually)'
            }
        } else {
            Write-StubNote 'CategoryUtils.ensureWatchfacePreviewFromAssets MISSING from tree - restore before ship'
        }
    }

    $cca = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\android\gearoplugin\activity\clocks\watchfacecategory\CategoryContentsAdapter.smali'
    if (Test-Path $cca) {
        $ccat = [System.IO.File]::ReadAllText($cca)
        if ($ccat -match 'BitmapFactory;->decodeFile' -and $ccat -match 'Avoid Glide load\(File\)/ByteBuffer mmap') {
            Write-StubNote 'CategoryContentsAdapter BitmapFactory preview path present'
        } else {
            Write-StubNote 'CategoryContentsAdapter SIGBUS-safe preview path MISSING - restore before ship'
        }
    }

    # Fresh Manager install: Watch Faces can call copyFolder before :plugin HMApplication is ready.
    # getOSVersion → getAppContext() NPE aborted category seed → empty store + all-null thumbs.
    $cuClock = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes3\com\samsung\android\hostmanager\utils\ClockUtils.smali'
    if (Test-Path $cuClock) {
        $ct = [System.IO.File]::ReadAllText($cuClock)
        if ($ct -match 'getOSVersion soft-default 4\.0 \(HMApplication context null\)') {
            Write-StubNote 'ClockUtils.getOSVersion null-HM soft-default present'
        } else {
            $osBody = @'
.method public static getOSVersion(Ljava/lang/String;)F
    .locals 4

    :try_start_0
    invoke-static {}, Lcom/samsung/android/hostmanager/manager/WearableDeviceFactory;->getInstance()Lcom/samsung/android/hostmanager/manager/WearableDeviceFactory;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/samsung/android/hostmanager/manager/WearableDeviceFactory;->getDeviceManager(Ljava/lang/String;)Lcom/samsung/android/hostmanager/manager/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/hostmanager/manager/DeviceManager;->getStatusManager()Lcom/samsung/android/hostmanager/manager/IStatusManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/samsung/android/hostmanager/manager/IStatusManager;->getWearableStatus()Lcom/samsung/android/hostmanager/aidl/DeviceInfo;

    move-result-object v0
    :try_end_0
    .catch Lcom/samsung/android/hostmanager/exception/DeviceNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lcom/samsung/android/hostmanager/exception/DeviceNotSupportedException;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/android/hostmanager/aidl/DeviceInfo;->getDevicePlatformVersion()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/samsung/android/hostmanager/utils/ClockUtils;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DeviceInfo for device ( "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " ) is null."

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/samsung/android/hostmanager/HMApplication;->getAppContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_prefs

    sget-object p0, Lcom/samsung/android/hostmanager/utils/ClockUtils;->TAG:Ljava/lang/String;

    const-string v0, "getOSVersion soft-default 4.0 (HMApplication context null) legacy dual-stack"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 p0, 0x40800000    # 4.0f

    return p0

    :cond_prefs
    const-string v0, "bnr_wearableinfoforsamsungapps"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "gearOSVersion"

    const-string v2, ""

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x3

    if-lt v0, v2, :cond_1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    goto :goto_2

    :cond_1
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    :goto_2
    sget-object v1, Lcom/samsung/android/hostmanager/utils/ClockUtils;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "gearPlatformVersion(): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "  fOSVersion = "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method
'@
            if (Set-SmaliMethodBody -Path $cuClock -MethodSig '.method public static getOSVersion(Ljava/lang/String;)F' -NewBody $osBody) {
                Write-StubNote 'ClockUtils.getOSVersion null-HM soft-default 4.0'
            } else {
                Write-StubNote 'WARN: could not patch ClockUtils.getOSVersion'
            }
        }
    }

    # Before decoding My watch faces thumbs, seed missing PNG from APK Category_watchface_* assets.
    if (Test-Path $mwf) {
        $mt = [System.IO.File]::ReadAllText($mwf)
        if ($mt -match 'fillBitmaps ensureWatchfacePreviewFromAssets') {
            Write-StubNote 'MyWatchFaceListFragment fillBitmaps asset-seed present'
        } else {
            $oldFill = @'
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 551
    invoke-static {v3, v0, v0}, Lcom/samsung/android/gearoplugin/activity/clocks/ClockUtils;->decodeSampledBitmapFromFile(Ljava/lang/String;II)Landroid/graphics/Bitmap;
'@
            $newFill = @'
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    # Legacy dual-stack: fillBitmaps ensureWatchfacePreviewFromAssets before decode
    iget-object v4, p0, Lcom/samsung/android/gearoplugin/activity/clocks/watchfacecategory/MyWatchFaceListFragment;->mContext:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/samsung/android/gearoplugin/activity/clocks/watchfacecategory/CategoryUtils;->ensureWatchfacePreviewFromAssets(Landroid/content/Context;Ljava/lang/String;)V

    .line 551
    invoke-static {v3, v0, v0}, Lcom/samsung/android/gearoplugin/activity/clocks/ClockUtils;->decodeSampledBitmapFromFile(Ljava/lang/String;II)Landroid/graphics/Bitmap;
'@
            if ($mt.Contains($oldFill)) {
                [System.IO.File]::WriteAllText($mwf, $mt.Replace($oldFill, $newFill), [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'MyWatchFaceListFragment fillBitmaps asset-seed before decode'
            } else {
                Write-StubNote 'WARN: MyWatchFaceListFragment fillBitmaps seed pattern not found'
            }
        }
    }

    # Home status circle: same missing-PNG heal before decode.
    $cp = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\android\gearoplugin\activity\ConnectionPresenter.smali'
    if (Test-Path $cp) {
        $cpt = [System.IO.File]::ReadAllText($cp)
        if ($cpt -match 'getCurrentWatchfaceNow ensureWatchfacePreviewFromAssets') {
            Write-StubNote 'ConnectionPresenter home preview asset-seed present'
        } else {
            $oldHome = @'
    invoke-static {v0, v3}, Lcom/samsung/android/gearoplugin/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 477
    iget-object v3, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mView:Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;

    invoke-virtual {v3}, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->getViewContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070131

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    float-to-int v3, v3

    .line 478
    invoke-static {v2, v3, v3}, Lcom/samsung/android/gearoplugin/activity/clocks/ClockUtils;->decodeSampledBitmapFromFile(Ljava/lang/String;II)Landroid/graphics/Bitmap;
'@
            $newHome = @'
    invoke-static {v0, v3}, Lcom/samsung/android/gearoplugin/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 477
    iget-object v3, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mView:Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;

    invoke-virtual {v3}, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->getViewContext()Landroid/content/Context;

    move-result-object v3

    # Legacy dual-stack: getCurrentWatchfaceNow ensureWatchfacePreviewFromAssets before decode
    invoke-static {v3, v2}, Lcom/samsung/android/gearoplugin/activity/clocks/watchfacecategory/CategoryUtils;->ensureWatchfacePreviewFromAssets(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f070131

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    float-to-int v3, v3

    .line 478
    invoke-static {v2, v3, v3}, Lcom/samsung/android/gearoplugin/activity/clocks/ClockUtils;->decodeSampledBitmapFromFile(Ljava/lang/String;II)Landroid/graphics/Bitmap;
'@
            if ($cpt.Contains($oldHome)) {
                [System.IO.File]::WriteAllText($cp, $cpt.Replace($oldHome, $newHome), [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'ConnectionPresenter home preview asset-seed before decode'
            } else {
                Write-StubNote 'WARN: ConnectionPresenter home preview seed pattern not found'
            }
        }
    }
}

function Apply-StatusExchangeResetSkip {
    param([string]$Root)
    $path = Join-Path $Root 'smali_classes3\com\samsung\android\hostmanager\jsoncontroller\commands\connectionexchange\StatusExchangeDone.smali'
    if (-not (Test-Path -LiteralPath $path)) {
        Write-StubNote 'skip missing StatusExchangeDone.smali'
        return
    }
    $text = [System.IO.File]::ReadAllText($path)
    if ($text -match 'RESET GEAR skipped \(legacy dual-stack\)') {
        Write-StubNote 'StatusExchangeDone RESET skip present'
        return
    }
    # Replace RESET GEAR early-return branch with fall-through to restore/Ready-for-Restore (:cond_c).
    $pattern = '(?ms)(    if-nez v9, :cond_c\r?\n\r?\n)    const-string v0, "CM::handleStatusExchangeDone\(\) sendBroadcast to RESET GEAR".*?:goto_4\r?\n    return v6\r?\n\r?\n(    \.line 199\r?\n    :cond_c)'
    $replacement = @'
$1    # Dual-stack: never RESET GEAR / cancel Ready-for-Restore on reconnect when phone data
    # files are missing or isGearInitialed is false - that left LW spinning while BT was up.
    const-string v0, "CM::handleStatusExchangeDone() RESET GEAR skipped (legacy dual-stack) -> restore path"

    invoke-static {v5, v0}, Lcom/samsung/android/hostmanager/log/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :cond_c

$2
'@
    $updated = [regex]::Replace($text, $pattern, $replacement, 1)
    if ($updated -eq $text) {
        Write-StubNote 'StatusExchangeDone RESET skip: pattern not found'
        return
    }
    [System.IO.File]::WriteAllText($path, $updated, [System.Text.UTF8Encoding]::new($false))
    Write-StubNote 'StatusExchangeDone RESET GEAR -> restore path'
}

function Apply-SetConnectedToGearTileNotify {
    param([string]$Root)
    $path = Join-Path $Root 'smali_classes2\com\samsung\android\gearoplugin\activity\ConnectionPresenter.smali'
    $body = @'
.method private setConnectedToGear(Z)V
    .locals 5

    .line 354
    invoke-static {}, Lcom/samsung/android/gearoplugin/HostManagerInterface;->getInstance()Lcom/samsung/android/gearoplugin/HostManagerInterface;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CM::setConnectedToGear ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/gearoplugin/HostManagerInterface;->logging(Ljava/lang/String;Ljava/lang/String;)V

    .line 355
    iput-boolean p1, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->isConnected:Z

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 357
    iput-boolean v0, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->batteryDataReqInProgress:Z

    .line 360
    :cond_0
    iget-object v2, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mView:Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;

    if-eqz v2, :cond_2

    .line 361
    invoke-virtual {v2}, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->getViewContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/android/gearoplugin/util/HostManagerUtils;->getUPSMode(Landroid/content/Context;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mUPSMode:Z

    if-eqz p1, :cond_1

    const-string/jumbo p1, "setConnectedToGear: connected"

    .line 363
    invoke-static {v1, p1}, Lcom/samsung/android/gearoplugin/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    iget-object p1, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mView:Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;

    invoke-virtual {p1}, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->showConnectedStatus()V

    .line 365
    iput-boolean v0, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->isConnecting:Z

    # Dual-stack: header can show connected while SettingsCard tiles stay grey until
    # ConnectionManager.notifyConnected. Broadcast SAPCONNECT once if CM not yet marked up.
    invoke-static {}, Lcom/samsung/android/gearoplugin/ConnectionManager;->getInstance()Lcom/samsung/android/gearoplugin/ConnectionManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/android/gearoplugin/ConnectionManager;->getConnectionStatus()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mView:Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;

    invoke-virtual {p1}, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->getViewContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_2

    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.legacywearable.watchmanager.widget.SAPCONNECT"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mDeviceId:Ljava/lang/String;

    const-string v4, "deviceId"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    const-string/jumbo p1, "setConnectedToGear: SAPCONNECT broadcast (legacy dual-stack tiles)"

    invoke-static {v1, p1}, Lcom/samsung/android/gearoplugin/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    const-string/jumbo p1, "setConnectedToGear: disconnected"

    .line 367
    invoke-static {v1, p1}, Lcom/samsung/android/gearoplugin/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    iget-object p1, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mView:Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;

    invoke-virtual {p1}, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->showDisconnectedStatus()V

    .line 369
    iget-object p1, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mHMConnectSwitchManager:Lcom/samsung/android/gearoplugin/activity/setting/HMConnectSwitchManager;

    if-eqz p1, :cond_2

    .line 370
    invoke-virtual {p1}, Lcom/samsung/android/gearoplugin/activity/setting/HMConnectSwitchManager;->dismissDisconnectDialog()V

    :cond_2
    :goto_0
    return-void
.end method
'@
    if (Set-SmaliMethodBody -Path $path -MethodSig '.method private setConnectedToGear(Z)V' -NewBody $body) {
        Write-StubNote 'setConnectedToGear -> SAPCONNECT tile notify'
    }
}

function Apply-LwBnrUiStubs {
    param([string]$Root)

    # Settings card: open HMBackupRestoreActivity directly (skip Account intermediate)
    $card8 = Join-Path $Root 'smali_classes2\com\samsung\android\gearoplugin\cards\setting\SettingsCard8.smali'
    if (Test-Path -LiteralPath $card8) {
        $c = [System.IO.File]::ReadAllText($card8)
        $c2 = $c.Replace(
            'Lcom/samsung/android/gearoplugin/activity/setting/HMAccountAndBackupFragment;',
            'Lcom/samsung/android/gearoplugin/activity/backuprestore/HMBackupRestoreActivity;')
        if ($c2 -ne $c) {
            [System.IO.File]::WriteAllText($card8, $c2, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'SettingsCard8 -> HMBackupRestoreActivity direct'
        } else {
            Write-StubNote 'SettingsCard8 already opens HMBackupRestoreActivity'
        }
    }

    # BnR onResume: bind LW archive list
    $bnrAct = Join-Path $Root 'smali_classes2\com\samsung\android\gearoplugin\activity\backuprestore\HMBackupRestoreActivity.smali'
    if (Test-Path -LiteralPath $bnrAct) {
        $b = [System.IO.File]::ReadAllText($bnrAct)
        if ($b -notmatch 'LwArchiveListHelper') {
            $inject = @'

    # M2 UI: populate LW archive list under Back up / Restore
    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/activity/backuprestore/HMBackupRestoreActivity;->getView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/gearoplugin/activity/backuprestore/HMBackupRestoreActivity;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->bind(Landroid/content/Context;Landroid/view/View;)V
'@
            $b2 = [regex]::Replace(
                $b,
                '(?ms)(\.method public onResume\(\)V.*?invoke-super \{p0\}, Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;->onResume\(\)V\r?\n)(\r?\n\s+return-void\r?\n\.end method)',
                "`$1$inject`$2",
                1)
            if ($b2 -ne $b) {
                [System.IO.File]::WriteAllText($bnrAct, $b2, [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'HMBackupRestoreActivity.onResume binds LwArchiveListHelper'
            } else {
                Write-StubNote 'HMBackupRestoreActivity.onResume inject failed (pattern miss)'
            }
        } else {
            Write-StubNote 'HMBackupRestoreActivity already binds LwArchiveListHelper'
        }

        # LW-only click handlers (no stock thin-backup UI path)
        $backupClick = @'
.method public onClickBackupResoreBackupNow(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/activity/backuprestore/HMBackupRestoreActivity;->getView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/gearoplugin/activity/backuprestore/HMBackupRestoreActivity;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->onBackupClicked(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method
'@
        $restoreClick = @'
.method public onClickBackupResoreRestoreNow(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/activity/backuprestore/HMBackupRestoreActivity;->getView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/gearoplugin/activity/backuprestore/HMBackupRestoreActivity;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/legacywearable/bnr/LwArchiveListHelper;->onRestoreClicked(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method
'@
        if (Set-SmaliMethodBody -Path $bnrAct -MethodSig '.method public onClickBackupResoreBackupNow(Landroid/view/View;)V' -NewBody $backupClick) {
            Write-StubNote 'onClickBackup -> LwArchiveListHelper'
        }
        if (Set-SmaliMethodBody -Path $bnrAct -MethodSig '.method public onClickBackupResoreRestoreNow(Landroid/view/View;)V' -NewBody $restoreClick) {
            Write-StubNote 'onClickRestore -> LwArchiveListHelper'
        }
    }

    # Resource ids for archive list
    $ids = Join-Path $Root 'res\values\ids.xml'
    if (Test-Path -LiteralPath $ids) {
        $i = [System.IO.File]::ReadAllText($ids)
        if ($i -notmatch 'lw_archive_list') {
            $i2 = $i.Replace(
                "    <item type=`"id`" name=`"lv`" />`r`n",
                "    <item type=`"id`" name=`"lv`" />`r`n    <item type=`"id`" name=`"lw_archive_empty`" />`r`n    <item type=`"id`" name=`"lw_archive_list`" />`r`n")
            if ($i2 -eq $i) {
                $i2 = $i.Replace(
                    "    <item type=`"id`" name=`"lv`" />`n",
                    "    <item type=`"id`" name=`"lv`" />`n    <item type=`"id`" name=`"lw_archive_empty`" />`n    <item type=`"id`" name=`"lw_archive_list`" />`n")
            }
            if ($i2 -ne $i) {
                [System.IO.File]::WriteAllText($ids, $i2, [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'ids.xml + lw_archive_*'
            }
        }
    }
    $pub = Join-Path $Root 'res\values\public.xml'
    if (Test-Path -LiteralPath $pub) {
        $p = [System.IO.File]::ReadAllText($pub)
        if ($p -notmatch 'lw_archive_list') {
            $p2 = $p.Replace(
                '    <public type="id" name="lv" id="0x7f0905be" />',
                "    <public type=`"id`" name=`"lv`" id=`"0x7f0905be`" />`r`n    <public type=`"id`" name=`"lw_archive_empty`" id=`"0x7f090b65`" />`r`n    <public type=`"id`" name=`"lw_archive_list`" id=`"0x7f090b66`" />")
            if ($p2 -eq $p) {
                $p2 = $p.Replace(
                    '    <public type="id" name="lv" id="0x7f0905be" />',
                    "    <public type=`"id`" name=`"lv`" id=`"0x7f0905be`" />`n    <public type=`"id`" name=`"lw_archive_empty`" id=`"0x7f090b65`" />`n    <public type=`"id`" name=`"lw_archive_list`" id=`"0x7f090b66`" />")
            }
            if ($p2 -ne $p) {
                [System.IO.File]::WriteAllText($pub, $p2, [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'public.xml + lw_archive_*'
            }
        }
    }

    # BnR layout: Back up / Restore + archive list (stock description ids kept gone for updateText)
    $layoutPath = Join-Path $Root 'res\layout\activity_hostmanager_backup_restore_activity.xml'
    $layout = @'
<?xml version="1.0" encoding="utf-8"?>
<androidx.core.widget.NestedScrollView android:scrollbarThumbVertical="@drawable/manager_scrollbar" android:id="@id/scrollView" android:layout_width="fill_parent" android:layout_height="fill_parent" android:fillViewport="true"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:custom="http://schemas.android.com/apk/res-auto">
    <LinearLayout android:orientation="vertical" android:layout_width="fill_parent" android:layout_height="wrap_content" android:splitMotionEvents="false">
        <include layout="@layout/settings_main_actionbar_divider" />
        <RelativeLayout android:gravity="center_vertical" android:id="@id/BackupRestoreBackupNowLayout" android:background="@xml/xml_listitem_selector" android:layout_width="fill_parent" android:layout_height="wrap_content" android:minHeight="@dimen/manager_winset_2_line_list_item_height" android:paddingStart="16.0dip" android:paddingEnd="16.0dip">
            <TextView android:textSize="18.0sp" android:textColor="@color/normal_text_color" android:id="@id/tv_backup" android:layout_width="wrap_content" android:layout_height="wrap_content" android:text="@string/backup_data_menu" android:fontFamily="secrobotolight-regular" />
            <TextView android:textSize="14.0sp" android:textColor="@color/secondline_text_color_list" android:id="@id/tv_backup_time" android:layout_width="wrap_content" android:layout_height="wrap_content" android:text="Never backed up" android:layout_below="@id/tv_backup" android:fontFamily="secrobotolight-regular" />
        </RelativeLayout>
        <include layout="@layout/settings_items_simple_divider" />
        <RelativeLayout android:gravity="center_vertical" android:id="@id/BackupRestoreRestoreNowLayout" android:background="@xml/xml_listitem_selector" android:layout_width="fill_parent" android:layout_height="wrap_content" android:minHeight="@dimen/manager_winset_2_line_list_item_height" android:paddingStart="16.0dip" android:paddingEnd="16.0dip">
            <TextView android:textSize="18.0sp" android:textColor="@color/normal_text_color" android:id="@id/tv_restore" android:layout_width="wrap_content" android:layout_height="wrap_content" android:text="@string/button_restore" android:fontFamily="secrobotolight-regular" />
            <TextView android:textSize="14.0sp" android:textColor="@color/secondline_text_color_list" android:id="@id/tv_restore_time" android:layout_width="wrap_content" android:layout_height="wrap_content" android:text="Never restored" android:layout_below="@id/tv_restore" android:fontFamily="secrobotolight-regular" />
        </RelativeLayout>
        <include layout="@layout/settings_items_simple_divider" />
        <TextView android:textSize="14.0sp" android:textColor="#ff979797" android:layout_width="fill_parent" android:layout_height="wrap_content" android:layout_marginTop="16.0dip" android:layout_marginBottom="4.0dip" android:text="Archives on this phone" android:textAllCaps="true" android:fontFamily="secrobotolight-regular" android:paddingStart="16.0dip" android:paddingEnd="16.0dip" />
        <TextView android:textSize="14.0sp" android:textColor="#ff979797" android:id="@id/lw_archive_empty" android:layout_width="fill_parent" android:layout_height="wrap_content" android:layout_marginTop="8.0dip" android:layout_marginBottom="8.0dip" android:text="No backups on this phone yet. Tap Back up to this phone to create one." android:lineSpacingExtra="4.0sp" android:fontFamily="secrobotolight-regular" android:paddingStart="16.0dip" android:paddingEnd="16.0dip" />
        <TextView android:textSize="13.0sp" android:textColor="#ff979797" android:layout_width="fill_parent" android:layout_height="wrap_content" android:layout_marginBottom="4.0dip" android:text="Select a backup to restore, share, or delete. Select more than one to share or delete." android:fontFamily="secrobotolight-regular" android:paddingStart="16.0dip" android:paddingEnd="16.0dip" />
        <LinearLayout android:orientation="vertical" android:id="@id/lw_archive_list" android:layout_width="fill_parent" android:layout_height="wrap_content" />
        <TextView android:id="@id/BackupRestoreDescription" android:visibility="gone" android:layout_width="0.0dip" android:layout_height="0.0dip" />
        <TextView android:id="@id/BackupRestoreRestoreData_watchscreen" android:visibility="gone" android:layout_width="0.0dip" android:layout_height="0.0dip" />
        <TextView android:id="@id/BackupRestoreRestoreData_notifications" android:visibility="gone" android:layout_width="0.0dip" android:layout_height="0.0dip" />
        <TextView android:id="@id/BackupRestoreRestoreData_downladedapps" android:visibility="gone" android:layout_width="0.0dip" android:layout_height="0.0dip" />
        <TextView android:id="@id/BackupRestoreDescriptionExceptions" android:visibility="gone" android:layout_width="0.0dip" android:layout_height="0.0dip" />
        <TextView android:id="@id/BackupRestoreDescriptionBottomString1" android:visibility="gone" android:layout_width="0.0dip" android:layout_height="0.0dip" />
        <TextView android:id="@id/BackupRestoreDescriptionBottomString2" android:visibility="gone" android:layout_width="0.0dip" android:layout_height="0.0dip" />
    </LinearLayout>
</androidx.core.widget.NestedScrollView>
'@
    if (Test-Path -LiteralPath $layoutPath) {
        [System.IO.File]::WriteAllText($layoutPath, $layout.TrimStart(), [System.Text.UTF8Encoding]::new($false))
        Write-StubNote 'BnR layout written (LW-only Back up / Restore + archives)'
    }

    # Install compiled helper smali into smali_classes4 (includes packer + UI)
    $helperSrc = Join-Path $Script:AndroidRoot 'tools\lw-bnr-helper\smali-out\com\legacywearable\bnr'
    $helperDst = Join-Path $Root 'smali_classes4\com\legacywearable\bnr'
    if (Test-Path -LiteralPath $helperSrc) {
        New-Item -ItemType Directory -Force -Path $helperDst | Out-Null
        Get-ChildItem -LiteralPath $helperDst -Recurse -Filter '*.smali' -EA SilentlyContinue | Remove-Item -Force
        Copy-Item -Force -Recurse (Join-Path $helperSrc '*') $helperDst
        Write-StubNote 'Lw BnR helper smali installed'
    } elseif (Test-Path -LiteralPath (Join-Path $helperDst 'LwArchiveListHelper.smali')) {
        Write-StubNote 'Lw BnR helper already in smali_classes4'
    } else {
        Write-StubNote 'WARN: Lw BnR helper smali missing - compile tools/lw-bnr-helper first'
    }

    # Remove the old adb-only install receiver if a tree still has it.
    $manifest = Join-Path $Root 'AndroidManifest.xml'
    if (Test-Path -LiteralPath $manifest) {
        $m = [System.IO.File]::ReadAllText($manifest)
        if ($m -match 'LwInstallReceiver') {
            $m2 = [regex]::Replace($m, '(?s)[ \t]*<receiver[^>]*LwInstallReceiver.*?</receiver>\r?\n?', '')
            if ($m2 -match 'LwInstallReceiver') { throw 'Could not remove LwInstallReceiver from manifest' }
            [System.IO.File]::WriteAllText($manifest, $m2, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'AndroidManifest - removed LwInstallReceiver'
        }
    }

    # Phone-call (HFP) status line on home strip after setBatteryData
    $connTab = Join-Path $Root 'smali_classes2\com\samsung\android\gearoplugin\activity\HMConnectionStatusTab.smali'
    if (Test-Path -LiteralPath $connTab) {
        $ct = [System.IO.File]::ReadAllText($connTab)
        if ($ct -notmatch 'LwPhoneCallStatusHelper') {
            $oldSetBattery = @'
    iget-object v0, p0, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->deviceStatusText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setDeviceStatusIcon(Landroid/graphics/Bitmap;)V
'@
            $newSetBattery = @'
    iget-object v0, p0, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->deviceStatusText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    # LW: append Phone calls on/off + enable tap
    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/legacywearable/bnr/LwPhoneCallStatusHelper;->decorate(Landroid/content/Context;Landroid/widget/TextView;)V

    return-void
.end method

.method public setDeviceStatusIcon(Landroid/graphics/Bitmap;)V
'@
            if ($ct.Contains($oldSetBattery)) {
                $ct2 = $ct.Replace($oldSetBattery, $newSetBattery)
                [System.IO.File]::WriteAllText($connTab, $ct2, [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'HMConnectionStatusTab.setBatteryData -> LwPhoneCallStatusHelper'
            } else {
                Write-StubNote 'WARN: setBatteryData inject pattern miss'
            }
        } else {
            Write-StubNote 'LwPhoneCallStatusHelper already hooked in setBatteryData'
        }
    }
}

function Apply-LwLibraryUiStubs {
    param([string]$Root)
    # Library catalog UI: local_store + Path A actions + Apps/Watch Faces entry rows
    $libSrc = Join-Path $Script:AndroidRoot 'tools\lw-library-helper\smali-out'
    if (-not (Test-Path -LiteralPath $libSrc)) {
        Write-StubNote 'WARN: Lw Library helper smali missing - compile tools/lw-library-helper first'
        return
    }

    $libDst = Join-Path $Root 'smali_classes4\com\legacywearable\library'
    $storeDst = Join-Path $Root 'smali_classes4\com\samsung\android\gearoplugin\localstore'
    New-Item -ItemType Directory -Force -Path $libDst, $storeDst | Out-Null
    Get-ChildItem -LiteralPath $libDst -Recurse -Filter '*.smali' -EA SilentlyContinue | Remove-Item -Force
    Get-ChildItem -LiteralPath $storeDst -Recurse -Filter '*.smali' -EA SilentlyContinue | Remove-Item -Force
    $libSrcLib = Join-Path $libSrc 'com\legacywearable\library'
    $libSrcStore = Join-Path $libSrc 'com\samsung\android\gearoplugin\localstore'
    if (Test-Path -LiteralPath $libSrcLib) {
        Copy-Item -Force -Recurse (Join-Path $libSrcLib '*') $libDst
    }
    if (Test-Path -LiteralPath $libSrcStore) {
        Copy-Item -Force -Recurse (Join-Path $libSrcStore '*') $storeDst
    }
    # Ensure hand-written fragment shell is present
    $handFrag = Join-Path $Script:AndroidRoot 'tools\lw-library-helper\smali-hand\LwLibraryFragment.smali'
    if (Test-Path -LiteralPath $handFrag) {
        Copy-Item -Force $handFrag (Join-Path $libDst 'LwLibraryFragment.smali')
    }
    Write-StubNote 'Lw Library helper + localstore smali installed'

    # Apps home: Library row near Reorder (HMWatchAppsFragment.initView)
    $appsFrag = Join-Path $Root 'smali_classes2\com\samsung\android\gearoplugin\activity\watchapps\HMWatchAppsFragment.smali'
    if (Test-Path -LiteralPath $appsFrag) {
        $a = [System.IO.File]::ReadAllText($appsFrag)
        if ($a -notmatch 'LwLibraryEntry;->attachAppsRow') {
            $oldApps = @'
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09000a

    .line 173
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
'@
            $newApps = @'
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    # LW: Library entry row (Apps filter) near Reorder
    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/activity/watchapps/HMWatchAppsFragment;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, p1}, Lcom/legacywearable/library/LwLibraryEntry;->attachAppsRow(Landroid/content/Context;Landroid/view/View;)V

    const v0, 0x7f09000a

    .line 173
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
'@
            if ($a.Contains($oldApps)) {
                [System.IO.File]::WriteAllText($appsFrag, $a.Replace($oldApps, $newApps), [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'HMWatchAppsFragment.initView -> Library row'
            } else {
                Write-StubNote 'WARN: HMWatchAppsFragment Library inject pattern miss'
            }
        } else {
            Write-StubNote 'HMWatchAppsFragment already has Library row'
        }
    }

    # Watch Faces: NO Library row (2026-12-01 decision) - keep stock. Revert the older inject if the tree still has it.
    $facesFrag = Join-Path $Root 'smali_classes2\com\samsung\android\gearoplugin\activity\clocks\watchfacecategory\MyWatchFaceListFragment.smali'
    if (Test-Path -LiteralPath $facesFrag) {
        $f = [System.IO.File]::ReadAllText($facesFrag)
        if ($f -match 'LwLibraryEntry;->attachFacesRow') {
            $injected = @'

    # LW: Library entry row (Faces filter)
    iget-object p2, p0, Lcom/samsung/android/gearoplugin/activity/clocks/watchfacecategory/MyWatchFaceListFragment;->mContext:Landroid/content/Context;

    invoke-static {p2, p1}, Lcom/legacywearable/library/LwLibraryEntry;->attachFacesRow(Landroid/content/Context;Landroid/view/View;)V
'@
            if ($f.Contains($injected)) {
                [System.IO.File]::WriteAllText($facesFrag, $f.Replace($injected, ''), [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'MyWatchFaceListFragment: removed Library row (stock Watch Faces)'
            } else {
                Write-StubNote 'WARN: MyWatchFaceListFragment still references attachFacesRow; revert pattern miss'
            }
        } else {
            Write-StubNote 'MyWatchFaceListFragment stock (no Library row)'
        }
    }

    # String for consistency (optional label resource unused by programmatic row)
    $strings = Join-Path $Root 'res\values\strings.xml'
    if (Test-Path -LiteralPath $strings) {
        $s = [System.IO.File]::ReadAllText($strings)
        if ($s -notmatch 'name="lw_library_title"') {
            $s2 = $s.Replace('</resources>', "    <string name=`"lw_library_title`">Library</string>`r`n</resources>")
            if ($s2 -ne $s) {
                [System.IO.File]::WriteAllText($strings, $s2, [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'strings.xml + lw_library_title'
            }
        }
    }

    # HMSecondFragmentActivity: stock only forwards onActivityResult for req 0x2328
    # to ManageWatchfaces. Library SAF uses 0x4c57 - widen the gate + forward.
    $second = Join-Path $Root 'smali_classes2\com\samsung\android\gearoplugin\activity\HMSecondFragmentActivity.smali'
    if (Test-Path -LiteralPath $second) {
        $sec = [System.IO.File]::ReadAllText($second)
        if ($sec -match 'cond_lw_enter') {
            Write-StubNote 'HMSecondFragmentActivity already forwards Library results'
        } else {
            $oldGate = @'
    :cond_1
    const/16 v0, 0x2328

    if-ne p1, v0, :cond_2

    .line 323
    iget-object v0, p0, Lcom/samsung/android/gearoplugin/activity/HMSecondFragmentActivity;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "onActivityResult()"

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    iget-object v0, p0, Lcom/samsung/android/gearoplugin/activity/HMSecondFragmentActivity;->fragment:Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;

    instance-of v1, v0, Lcom/samsung/android/gearoplugin/activity/clocks/ManageWatchfacesFragment;

    if-eqz v1, :cond_2

    .line 325
    invoke-virtual {v0, p1, p2, p3}, Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;->onActivityResult(IILandroid/content/Intent;)V

    :cond_2
'@
            $newGate = @'
    :cond_1
    # LW: enter for Library SAF import (0x4c57) or stock ManageWatchfaces (0x2328)
    const/16 v0, 0x4c57

    if-eq p1, v0, :cond_lw_enter

    const/16 v0, 0x2328

    if-ne p1, v0, :cond_2

    :cond_lw_enter
    .line 323
    iget-object v0, p0, Lcom/samsung/android/gearoplugin/activity/HMSecondFragmentActivity;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "onActivityResult()"

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    iget-object v0, p0, Lcom/samsung/android/gearoplugin/activity/HMSecondFragmentActivity;->fragment:Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;

    if-nez v0, :cond_2

    instance-of v1, v0, Lcom/samsung/android/gearoplugin/activity/clocks/ManageWatchfacesFragment;

    if-nez v1, :cond_lw_fwd

    instance-of v1, v0, Lcom/legacywearable/library/LwLibraryFragment;

    if-nez v1, :cond_lw_fwd

    const/16 v1, 0x4c57

    if-eq p1, v1, :cond_2

    :cond_lw_fwd
    invoke-virtual {v0, p1, p2, p3}, Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;->onActivityResult(IILandroid/content/Intent;)V

    :cond_2
'@
            if ($sec.Contains($oldGate)) {
                [System.IO.File]::WriteAllText($second, $sec.Replace($oldGate, $newGate), [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'HMSecondFragmentActivity.onActivityResult -> Library'
            } else {
                Write-StubNote 'WARN: HMSecondFragmentActivity Library result inject miss (tree may already be patched)'
            }
        }
    }
}

function Apply-PairHandoffSoftRetry {
    # Mid-WATING ACL blip (reason 19) used to dump to Select-a-device via
    # startTUHMWelcomeActivity. Soft-retry startConnection up to 3 times.
    $path = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\android\gearoplugin\activity\setupwizard\fragment\SetupWizardConnectFragment.smali'
    if (-not (Test-Path $path)) { return }
    $t = [System.IO.File]::ReadAllText($path)
    if ($t -match 'handleDisconnect soft-retry startConnection') {
        Write-StubNote 'Pair handoff soft-retry present (SetupWizardConnectFragment)'
    } else {
        Write-StubNote 'Pair handoff soft-retry MISSING from tree - restore before ship'
    }
}

function Apply-WatchFacesLoadingSoftReady {
    # Fresh-pair: SAP writes clocklist.xml minutes before FT creates clock_preview/.
    # Hard gate + spinner sync = clocklist.xml only (no rsc / FileLoaded / verify).
    $mwf = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\android\gearoplugin\activity\clocks\watchfacecategory\MyWatchFaceListFragment.smali'
    $clf = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\android\gearoplugin\activity\clocks\ClockListFragment.smali'
    foreach ($pair in @(
        @{ Path = $mwf; Name = 'MyWatchFaceListFragment' },
        @{ Path = $clf; Name = 'ClockListFragment' }
    )) {
        if (-not (Test-Path $pair.Path)) { continue }
        $t = [System.IO.File]::ReadAllText($pair.Path)
        if ($t -match 'clock_preview/FileLoaded optional') {
            Write-StubNote ("Watch Faces soft-ready present ({0}; clocklist-only)" -f $pair.Name)
        } elseif ($t -match 'soft-ready \(clocklist ok; FileLoadedStatus pending\)') {
            Write-StubNote ("Watch Faces soft-ready STALE ({0}; still requires clock_preview) - patch tree before ship" -f $pair.Name)
        } elseif ($t -match 'checkWatchfaceResourceLoaded soft-ready') {
            Write-StubNote ("Watch Faces soft-ready present ({0})" -f $pair.Name)
        } else {
            Write-StubNote ("Watch Faces soft-ready MISSING ({0})" -f $pair.Name)
        }
        if ($t -match 'catalog ready = clocklist\.xml only' -or $t -match 'catalog ready = clocklist only') {
            Write-StubNote ("isClockRscAndImagesAreSynced soft ({0}; clocklist-only)" -f $pair.Name)
        } elseif ($t -match 'catalog ready' -or $t -match 'skip verifyClocksData so') {
            Write-StubNote ("isClockRscAndImagesAreSynced soft ({0}; may still require rsc)" -f $pair.Name)
        }
    }
}

function Apply-HidePayBixbyUi {
    # UI-only: hide dead Pay/Bixby home row and tips. Do not flip ApplySamsungPayStubs.
    $card6 = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\android\gearoplugin\cards\setting\SettingsCard6.smali'
    if (Test-Path $card6) {
        $body = @'
.method protected getCardCurrentVisibility()I
    .locals 1

    # Legacy dual-stack: hide Pay/Bixby settings card
    const/16 v0, 0x8

    return v0
.end method
'@
        $t = [System.IO.File]::ReadAllText($card6)
        if ($t -match 'hide Pay/Bixby settings card') {
            Write-StubNote 'SettingsCard6 Pay/Bixby card already GONE'
        } elseif (Set-SmaliMethodBody -Path $card6 -MethodSig '.method protected getCardCurrentVisibility()I' -NewBody $body) {
            Write-StubNote 'SettingsCard6 Pay/Bixby card -> GONE'
        } else {
            Write-StubNote 'WARN: SettingsCard6.getCardCurrentVisibility not patched'
        }
    }

    $payTip = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\android\gearoplugin\activity\tips\ui\SamsungPayTip.smali'
    if (Test-Path $payTip) {
        $payBody = @'
.method protected canShow()Z
    .locals 1

    # Legacy dual-stack: hide Samsung Pay tip
    const/4 v0, 0x0

    return v0
.end method
'@
        $t = [System.IO.File]::ReadAllText($payTip)
        if ($t -match 'hide Samsung Pay tip') {
            Write-StubNote 'SamsungPayTip.canShow already false'
        } elseif (Set-SmaliMethodBody -Path $payTip -MethodSig '.method protected canShow()Z' -NewBody $payBody) {
            Write-StubNote 'SamsungPayTip.canShow -> false'
        } else {
            Write-StubNote 'WARN: SamsungPayTip.canShow not patched'
        }
    }

    $bixbyTip = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\android\gearoplugin\activity\tips\ui\BixbyTip.smali'
    if (Test-Path $bixbyTip) {
        $bixbyBody = @'
.method protected canShow()Z
    .locals 1

    # Legacy dual-stack: hide Bixby tip
    const/4 v0, 0x0

    return v0
.end method
'@
        $t = [System.IO.File]::ReadAllText($bixbyTip)
        if ($t -match 'hide Bixby tip') {
            Write-StubNote 'BixbyTip.canShow already false'
        } elseif (Set-SmaliMethodBody -Path $bixbyTip -MethodSig '.method protected canShow()Z' -NewBody $bixbyBody) {
            Write-StubNote 'BixbyTip.canShow -> false'
        } else {
            Write-StubNote 'WARN: BixbyTip.canShow not patched'
        }
    }
}

function Apply-WatchFacePreviewFallbacks {
    # After existing asset seed: copy an already-on-phone PNG into ImageFileName if missing.
    # Does not rewrite PMResultSender names (safest sequence).
    $mwf = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\android\gearoplugin\activity\clocks\watchfacecategory\MyWatchFaceListFragment.smali'
    if (-not (Test-Path $mwf)) { return }
    $mt = [System.IO.File]::ReadAllText($mwf)

    if ($mt -match 'fillBitmaps healPrimaryPath') {
        Write-StubNote 'MyWatchFaceListFragment fillBitmaps fallback heal present'
    } else {
        $oldFill = @'
    invoke-static {v4, v3}, Lcom/samsung/android/gearoplugin/activity/clocks/watchfacecategory/CategoryUtils;->ensureWatchfacePreviewFromAssets(Landroid/content/Context;Ljava/lang/String;)V

    .line 551
    invoke-static {v3, v0, v0}, Lcom/samsung/android/gearoplugin/activity/clocks/ClockUtils;->decodeSampledBitmapFromFile(Ljava/lang/String;II)Landroid/graphics/Bitmap;
'@
        $newFill = @'
    invoke-static {v4, v3}, Lcom/samsung/android/gearoplugin/activity/clocks/watchfacecategory/CategoryUtils;->ensureWatchfacePreviewFromAssets(Landroid/content/Context;Ljava/lang/String;)V

    # Legacy dual-stack: fillBitmaps healPrimaryPath after asset seed
    iget-object v4, p0, Lcom/samsung/android/gearoplugin/activity/clocks/watchfacecategory/MyWatchFaceListFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/samsung/android/hostmanager/aidl/ClocksSetup;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v3, v5}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->healPrimaryPath(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 551
    invoke-static {v3, v0, v0}, Lcom/samsung/android/gearoplugin/activity/clocks/ClockUtils;->decodeSampledBitmapFromFile(Ljava/lang/String;II)Landroid/graphics/Bitmap;
'@
        if ($mt.Contains($oldFill)) {
            $mt = $mt.Replace($oldFill, $newFill)
            if ($mt -match '(?m)^\.method private fillBitmaps\(Lcom/samsung/android/gearoplugin/util/ClockArrayList;\)Ljava/util/ArrayList;\r?\n    \.locals 6') {
                $mt = [regex]::Replace($mt, '(?m)^(\.method private fillBitmaps\(Lcom/samsung/android/gearoplugin/util/ClockArrayList;\)Ljava/util/ArrayList;\r?\n    \.locals )6', '${1}7', 1)
            }
            [System.IO.File]::WriteAllText($mwf, $mt, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'MyWatchFaceListFragment fillBitmaps fallback heal after asset seed'
            $mt = [System.IO.File]::ReadAllText($mwf)
        } else {
            Write-StubNote 'WARN: MyWatchFaceListFragment fillBitmaps fallback pattern not found'
        }
    }

    if ($mt -match 'onResumeContents healClockList') {
        Write-StubNote 'MyWatchFaceListFragment onResumeContents fallback heal present'
    } else {
        $oldResume = @'
    const-string v1, "onResumeContents seeded Category_watchface assets for missing previews"

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/activity/clocks/WFLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_seed_done
    const/4 v1, 0x0
'@
        $newResume = @'
    const-string v1, "onResumeContents seeded Category_watchface assets for missing previews"

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/activity/clocks/WFLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_seed_done
    # Legacy dual-stack: onResumeContents healClockList for missing 3rd-party PNGs
    iget-object v1, p0, Lcom/samsung/android/gearoplugin/activity/clocks/watchfacecategory/MyWatchFaceListFragment;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/samsung/android/gearoplugin/activity/clocks/watchfacecategory/MyWatchFaceListFragment;->mClocksSetupList:Lcom/samsung/android/gearoplugin/util/ClockArrayList;

    invoke-static {v1, v2}, Lcom/legacywearable/library/LwWatchFacePreviewHelper;->healClockList(Landroid/content/Context;Ljava/util/ArrayList;)V

    const/4 v1, 0x0
'@
        if ($mt.Contains($oldResume)) {
            [System.IO.File]::WriteAllText($mwf, $mt.Replace($oldResume, $newResume), [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'MyWatchFaceListFragment onResumeContents fallback heal'
        } else {
            Write-StubNote 'WARN: MyWatchFaceListFragment onResumeContents fallback pattern not found'
        }
    }
}

function Apply-IdlePreviewEnsure {
    $path = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes3\com\samsung\android\hostmanager\jsoncontroller\ClockSettingsJSONReceiver.smali'
    if (-not (Test-Path $path)) { return }
    $t = [System.IO.File]::ReadAllText($path)
    if ($t -match 'handleClockSetIdleRes ensureWatchfacePreviewFromAssets') {
        Write-StubNote 'Idle preview ensure after set-idle present'
    } else {
        Write-StubNote 'Idle preview ensure MISSING from tree - restore before ship'
    }
    $cu = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\android\gearoplugin\activity\clocks\watchfacecategory\CategoryUtils.smali'
    if (Test-Path $cu) {
        $cut = [System.IO.File]::ReadAllText($cu)
        if ($cut -match 'prefer watch FT clock_preview sibling') {
            Write-StubNote 'CategoryUtils clock_preview sibling seed present'
        } else {
            Write-StubNote 'CategoryUtils clock_preview sibling MISSING - restore before ship'
        }
    }
}

function Apply-PseudoStoreWarmSeed {
    # Warm process: ConnectionManager onConnected does not re-fire → empty pseudo-store.
    # ClockCategoryFragment.onResume must call updateCategory() (→ categoryDataInit).
    $path = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\android\gearoplugin\activity\clocks\watchfacecategory\ClockCategoryFragment.smali'
    if (-not (Test-Path $path)) { return }
    $t = [System.IO.File]::ReadAllText($path)
    if ($t -match 'onResume ensure updateCategory \(warm-connect store seed\)') {
        Write-StubNote 'ClockCategoryFragment onResume updateCategory present (warm store seed)'
    } else {
        Write-StubNote 'ClockCategoryFragment onResume updateCategory MISSING - patch tree before ship'
    }
}

function Apply-MessagesResetSafety {
    # Guard sendMesssageAfterReset against wiping GearO message DBs before checking
    # isSecDevice() and hasSMSReadPermissionCheck().
    $sap = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\accessory\saproviders\samessage\sync\SASapServiceManager.smali'
    if (Test-Path $sap) {
        $t = [System.IO.File]::ReadAllText($sap)
        if ($t -match 'sendMesssageAfterReset return before wipe \(legacy dual-stack\)') {
            Write-StubNote 'Messages sendMesssageAfterReset checks isSecDevice + SMS perm before wipe'
        } else {
            Write-StubNote 'Messages sendMesssageAfterReset pre-wipe guard MISSING - patch tree before ship'
        }
    }
}

function Apply-SaReminderConnectionStub {
    # SAReminderConnectionReceiver calls ReminderProvider via ContentResolver; unsigned LW
    # gets SecurityException and crashes HostManager in :gearoplugin on connect (Fold7 alpha).
    $path = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes2\com\samsung\accessory\saproviders\sareminder\SAReminderConnectionReceiver.smali'
    if (-not (Test-Path $path)) {
        Write-StubNote 'SAReminderConnectionReceiver.smali missing - skip'
        return
    }
    $marker = 'onReceive skipped (legacy dual-stack): no Samsung Reminder provider access'
    $t = [System.IO.File]::ReadAllText($path)
    if ($t -match [regex]::Escape($marker)) {
        Write-StubNote 'SAReminderConnectionReceiver onReceive noop already applied'
        return
    }
    $onReceive = @"
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    const-string v0, "SAReminderConn"

    const-string v1, "$marker"

    invoke-static {v0, v1}, Lcom/samsung/accessory/saproviders/sareminder/utils/SALog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
"@
    if (Set-SmaliMethodBody -Path $path -MethodSig '.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V' -NewBody $onReceive) {
        Write-StubNote 'SAReminderConnectionReceiver onReceive noop (Reminder provider SecurityException)'
    }
}

function Apply-GearopluginStubs {
    $root = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin'
    Apply-WatchFacePreviewSeedFix
    Apply-HidePayBixbyUi
    Apply-PairHandoffSoftRetry
    Apply-WatchFacesLoadingSoftReady
    Apply-IdlePreviewEnsure
    Apply-PseudoStoreWarmSeed
    Apply-MessagesResetSafety
    Apply-SaReminderConnectionStub

    # RFE-2 V1: force phone-local BnR (skip SA/cloud rail) + hide SA / Remote connection rows
    $bnrFrag = Join-Path $root 'smali_classes2\com\samsung\android\gearoplugin\activity\setting\HMAccountAndBackupFragment.smali'
    $handleBnR = @'
.method private handleBnRClick()V
    .locals 4

    sget-object v0, Lcom/samsung/android/gearoplugin/activity/setting/HMAccountAndBackupFragment;->TAG:Ljava/lang/String;

    # RFE-2 V1: always open phone-local BnR (ignore support.scloudbackup / bnrPhase).
    const-string v1, "handleBnRClick() force phone-local BnR (legacy dual-stack)"

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "239"

    const-wide/16 v1, 0x8a1

    const-string v3, "Back up and restore"

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/android/gearoplugin/util/SALogUtil;->insertSALog(Ljava/lang/String;JLjava/lang/String;)V

    new-instance v0, Lcom/samsung/android/gearoplugin/util/LoggerUtil$Builder;

    iget-object v1, p0, Lcom/samsung/android/gearoplugin/activity/setting/HMAccountAndBackupFragment;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, v3}, Lcom/samsung/android/gearoplugin/util/LoggerUtil$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/samsung/android/gearoplugin/util/LoggerUtil$Builder;->buildAndSend()V

    iget-object v0, p0, Lcom/samsung/android/gearoplugin/activity/setting/HMAccountAndBackupFragment;->mContext:Landroid/content/Context;

    const-class v1, Lcom/samsung/android/gearoplugin/activity/backuprestore/HMBackupRestoreActivity;

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/activity/Navigator;->startSecondLvlFragment(Landroid/content/Context;Ljava/lang/Class;)V

    return-void
.end method
'@
    if (Set-SmaliMethodBody -Path $bnrFrag -MethodSig '.method private handleBnRClick()V' -NewBody $handleBnR) {
        Write-StubNote 'handleBnRClick force phone-local BnR'
    }

    $onViewCreated = @'
.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1, p2}, Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x7f090045

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/gearoplugin/activity/setting/items/SettingDoubleTextItem;

    iput-object p1, p0, Lcom/samsung/android/gearoplugin/activity/setting/HMAccountAndBackupFragment;->mAccountlayout:Lcom/samsung/android/gearoplugin/activity/setting/items/SettingDoubleTextItem;

    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/activity/setting/HMAccountAndBackupFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const p2, 0x7f090b1e

    invoke-virtual {p1, p2}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/gearoplugin/activity/setting/items/SettingSingleTextItem;

    iput-object p1, p0, Lcom/samsung/android/gearoplugin/activity/setting/HMAccountAndBackupFragment;->mBackupAndRestore:Lcom/samsung/android/gearoplugin/activity/setting/items/SettingSingleTextItem;

    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/activity/setting/HMAccountAndBackupFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const p2, 0x7f09003b

    invoke-virtual {p1, p2}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/gearoplugin/activity/setting/items/SettingDoubleTextWithSwitchItem;

    iput-object p1, p0, Lcom/samsung/android/gearoplugin/activity/setting/HMAccountAndBackupFragment;->mRemoteConnLayout:Lcom/samsung/android/gearoplugin/activity/setting/items/SettingDoubleTextWithSwitchItem;

    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/activity/setting/HMAccountAndBackupFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const p2, 0x7f09049e

    invoke-virtual {p1, p2}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/gearoplugin/activity/setting/items/HintView;

    iput-object p1, p0, Lcom/samsung/android/gearoplugin/activity/setting/HMAccountAndBackupFragment;->mHintView:Lcom/samsung/android/gearoplugin/activity/setting/items/HintView;

    # RFE-2 V1: hide Samsung Account + Remote connection (SCS); keep Backup & restore row.
    const/16 p1, 0x8

    iget-object p2, p0, Lcom/samsung/android/gearoplugin/activity/setting/HMAccountAndBackupFragment;->mAccountlayout:Lcom/samsung/android/gearoplugin/activity/setting/items/SettingDoubleTextItem;

    if-eqz p2, :cond_hide_remote

    invoke-virtual {p2, p1}, Lcom/samsung/android/gearoplugin/activity/setting/items/SettingDoubleTextItem;->setVisibility(I)V

    :cond_hide_remote
    iget-object p2, p0, Lcom/samsung/android/gearoplugin/activity/setting/HMAccountAndBackupFragment;->mRemoteConnLayout:Lcom/samsung/android/gearoplugin/activity/setting/items/SettingDoubleTextWithSwitchItem;

    if-eqz p2, :cond_hide_done

    invoke-virtual {p2, p1}, Lcom/samsung/android/gearoplugin/activity/setting/items/SettingDoubleTextWithSwitchItem;->setVisibility(I)V

    :cond_hide_done
    sget-object p1, Lcom/samsung/android/gearoplugin/activity/setting/HMAccountAndBackupFragment;->TAG:Ljava/lang/String;

    const-string p2, "onViewCreated() hide SA + Remote connection (phone-local BnR)"

    invoke-static {p1, p2}, Lcom/samsung/android/gearoplugin/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
'@
    if (Set-SmaliMethodBody -Path $bnrFrag -MethodSig '.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V' -NewBody $onViewCreated) {
        Write-StubNote 'HMAccountAndBackupFragment hide SA + Remote connection'
    }

    # doReset stub
    $tnc = Join-Path $root 'smali_classes2\com\samsung\android\gearoplugin\activity\setupwizard\tnc\TncEndManager.smali'
    $doReset = @'
.method private final doReset()V
    .locals 2

    .line 188
    sget-object v0, Lcom/samsung/android/gearoplugin/activity/setupwizard/tnc/TncEndManager;->TAG:Ljava/lang/String;

    # Dual-stack: never factory-reset the watch from OOBE (was wiping Gear S3 mid-setup).
    const-string v1, "doReset() stubbed - skip startReset"

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
'@
    if (Set-SmaliMethodBody -Path $tnc -MethodSig '.method private final doReset()V' -NewBody $doReset) {
        Write-StubNote 'TncEndManager.doReset stubbed'
    }

    # SCloud wait skip: force flags false near finishTncProcess marker if not already
    if (Test-Path $tnc) {
        $t = [System.IO.File]::ReadAllText($tnc)
        if ($t -notmatch 'skip SCloud wait') {
            Write-StubNote 'SCloud wait skip already expected in finishTncProcess (manual marker missing - check tree)'
        } else {
            Write-StubNote 'SCloud wait skip present'
        }
    }

    # cancelResetGear stub
    $cp = Join-Path $root 'smali_classes2\com\samsung\android\gearoplugin\activity\ConnectionPresenter.smali'
    $cancel = @'
.method public cancelResetGear()V
    .locals 3

    .line 178
    sget-object v0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->TAG:Ljava/lang/String;

    # Dual-stack: manageConnectionInfo hits mdecservice GmContentProvider → SecurityException.
    const-string v1, "RESET::cancelResetGear stubbed - clear flag only"

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/samsung/android/gearoplugin/HostManagerInterface;->getInstance()Lcom/samsung/android/gearoplugin/HostManagerInterface;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/samsung/android/gearoplugin/HostManagerInterface;->setIsGearResetNeeded(Z)V

    return-void
.end method
'@
    if (Set-SmaliMethodBody -Path $cp -MethodSig '.method public cancelResetGear()V' -NewBody $cancel) {
        Write-StubNote 'cancelResetGear stubbed'
    }

    # Connect gate: accessory must have critical runtime BT before SAP dial (else a0000007 spin)
    if (Test-Path $cp) {
        $cpt = [System.IO.File]::ReadAllText($cp)
        if ($cpt -match 'connect\(\) blocked: accessory missing BLUETOOTH_CONNECT') {
            Write-StubNote 'ConnectionPresenter.connect accessory BT gate present'
        } else {
            $connectBody = @'
.method public connect(I)V
    .locals 5

    .line 119
    # Legacy dual-stack: SAP RFCOMM is in accessory - need its BLUETOOTH_CONNECT
    # or Connect spins → a0000007. Inline PackageManager check (no helper method).
    iget-object v0, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mView:Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;

    if-eqz v0, :cond_acc_ok

    invoke-virtual {v0}, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->getViewContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_acc_ok

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v1, "android.permission.BLUETOOTH_CONNECT"

    const-string v3, "com.legacywearable.accessory"

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_acc_ok

    sget-object v2, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->TAG:Ljava/lang/String;

    const-string v1, "connect() blocked: accessory missing BLUETOOTH_CONNECT - launching LwPerms"

    invoke-static {v2, v1}, Lcom/samsung/android/gearoplugin/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.legacywearable.perm.LwPermsActivity"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :try_start_acc
    invoke-virtual {v0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_acc
    .catch Ljava/lang/Exception; {:try_start_acc .. :try_end_acc} :catch_acc

    return-void

    :catch_acc
    move-exception v0

    sget-object v1, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->TAG:Ljava/lang/String;

    const-string v2, "connect() accessory LwPerms launch failed"

    invoke-static {v1, v2}, Lcom/samsung/android/gearoplugin/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_acc_ok
    invoke-static {}, Lcom/samsung/android/gearoplugin/HostManagerInterface;->getInstance()Lcom/samsung/android/gearoplugin/HostManagerInterface;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "connect() starts... id : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mDeviceId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/gearoplugin/HostManagerInterface;->logging(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mHMConnectSwitchManager:Lcom/samsung/android/gearoplugin/activity/setting/HMConnectSwitchManager;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/android/gearoplugin/activity/setting/HMConnectSwitchManager;

    iget-object v1, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mView:Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;

    invoke-virtual {v1}, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->getViewContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mDeviceId:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/samsung/android/gearoplugin/activity/setting/HMConnectSwitchManager;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mHMConnectSwitchManager:Lcom/samsung/android/gearoplugin/activity/setting/HMConnectSwitchManager;

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mDeviceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/samsung/android/gearoplugin/activity/setting/HMConnectSwitchManager;->setDeviceId(Ljava/lang/String;)V

    :goto_0
    iget-object v0, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->mHMConnectSwitchManager:Lcom/samsung/android/gearoplugin/activity/setting/HMConnectSwitchManager;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/samsung/android/gearoplugin/activity/setting/HMConnectSwitchManager;->onClickConnection(IZ)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/samsung/android/gearoplugin/activity/ConnectionPresenter;->isConnecting:Z

    return-void
.end method
'@
            if (Set-SmaliMethodBody -Path $cp -MethodSig '.method public connect(I)V' -NewBody $connectBody) {
                Write-StubNote 'ConnectionPresenter.connect accessory BT gate applied'
            } else {
                Write-StubNote 'WARNING: ConnectionPresenter.connect accessory gate failed'
            }
        }
    }

    # reset popup suppress + recover Connected UI / tiles (RESET branch otherwise dead-ends spinner)
    $tab = Join-Path $root 'smali_classes2\com\samsung\android\gearoplugin\activity\HMConnectionStatusTab.smali'
    $popup = @'
.method public showGearResetPopup()V
    .locals 5

    .line 271
    # Dual-stack: suppress "Reset your watch, then try again" - Cancel crashes via mdecservice.
    # Also promote Connected UI + SAPCONNECT so tiles leave grey / spinner clears.
    invoke-static {}, Lcom/samsung/android/gearoplugin/HostManagerInterface;->getInstance()Lcom/samsung/android/gearoplugin/HostManagerInterface;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "showGearResetPopup() skipped (legacy dual-stack)"

    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/gearoplugin/HostManagerInterface;->logging(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/samsung/android/gearoplugin/HostManagerInterface;->setIsGearResetNeeded(Z)V

    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->showConnectedStatus()V

    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->getViewContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_popup_done

    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.legacywearable.watchmanager.widget.SAPCONNECT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    sget-object v0, Lcom/samsung/android/gearoplugin/activity/HMConnectionStatusTab;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "showGearResetPopup: SAPCONNECT broadcast (legacy dual-stack recover)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_popup_done
    return-void
.end method
'@
    if (Set-SmaliMethodBody -Path $tab -MethodSig '.method public showGearResetPopup()V' -NewBody $popup) {
        Write-StubNote 'showGearResetPopup suppressed + SAPCONNECT recover'
    }

    Apply-StatusExchangeResetSkip $root
    Apply-SetConnectedToGearTileNotify $root

    # isGearResetNeeded forced false
    $ihm = Join-Path $root 'smali_classes3\com\samsung\android\hostmanager\service\IUHostManager.smali'
    $igrn = @'
.method public getIsGearResetNeeded()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1685
    # Dual-stack: leftover isGearResetNeeded from OOBE doReset blocks UI + Cancel crashes on mdecservice.
    invoke-static {}, Lcom/samsung/android/hostmanager/HMApplication;->getAppContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "HOSTMANAGER_GLOBAL_PREFERENCE"

    const-string v2, "isGearResetNeeded"

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/android/hostmanager/utils/PrefUtils;->updatePreferenceBoolean(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object v0, Lcom/samsung/android/hostmanager/service/IUHostManager;->TAG:Ljava/lang/String;

    const-string v1, "CM::RESET::getIsGearResetNeeded() forced false (legacy dual-stack)"

    invoke-static {v0, v1}, Lcom/samsung/android/hostmanager/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v3
.end method
'@
    if (Set-SmaliMethodBody -Path $ihm -MethodSig '.method public getIsGearResetNeeded()Z' -NewBody $igrn) {
        Write-StubNote 'getIsGearResetNeeded -> false'
    }

    # EOS dialog skip on HMRootActivity
    $hmr = Join-Path $root 'smali_classes2\com\samsung\android\gearoplugin\activity\HMRootActivity.smali'
    $eos = @'
.method private showEOSDialog()V
    .locals 2

    # Legacy dual-stack: never show post-2024 EOS notice (Gear S3 remains usable)
    sget-object v0, Lcom/samsung/android/gearoplugin/activity/HMRootActivity;->TAG:Ljava/lang/String;

    const-string v1, "showEOSDialog skipped (legacy dual-stack)"

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
'@
    if (Set-SmaliMethodBody -Path $hmr -MethodSig '.method private showEOSDialog()V' -NewBody $eos) {
        Write-StubNote 'showEOSDialog skipped'
    }

    # Relabel plugin as Legacy Wearable (one-app UX) + M2 BnR titles (all locales)
    $resRoot = Join-Path $root 'res'
    $titleMap = @{
        'appmanager_plugin_name' = 'Legacy Plugin'
        'gearmanager_app_name' = 'Legacy Wearable'
        'sap_app_name' = 'Legacy Accessory'
        'setting_account_and_backup' = 'Backup and Restore'
        'setting_account_and_backup_subtext' = 'Back up and restore watch data on this phone'
        'setting_account_and_backup_subtext_jpn' = 'Back up and restore watch data on this phone'
        'sa_backup_and_restore' = 'Backup and Restore'
        'setting_backup_restore2' = 'Backup and Restore'
        'backup_settings' = 'Back up to this phone'
        'backup_data_menu' = 'Back up to this phone'
        'button_restore' = 'Restore from this phone'
    }
    $localeHits = 0
    Get-ChildItem -LiteralPath $resRoot -Directory -Filter 'values*' | ForEach-Object {
        $strings = Join-Path $_.FullName 'strings.xml'
        if (-not (Test-Path -LiteralPath $strings)) { return }
        $s = [System.IO.File]::ReadAllText($strings)
        $s2 = $s
        foreach ($k in $titleMap.Keys) {
            $s2 = [regex]::Replace($s2, "(<string name=`"$k`">)[^<]*(</string>)", "`${1}$($titleMap[$k])`${2}")
        }
        if ($s2 -ne $s) {
            [System.IO.File]::WriteAllText($strings, $s2, [System.Text.UTF8Encoding]::new($false))
            $localeHits++
        }
    }
    if ($localeHits -gt 0) {
        Write-StubNote ("plugin labels + BnR titles retitled ($localeHits locale files)")
    } else {
        Write-StubNote 'plugin labels + BnR titles already set'
    }

    # M2 UI: Settings → Backup and Restore (direct) + archive list on BnR screen
    Apply-LwBnrUiStubs $root

    # Library catalog (local_store + Path A + Apps/Watch Faces entry rows)
    Apply-LwLibraryUiStubs $root

    # About → Export logs (support zip)
    & (Join-Path $PSScriptRoot 'Apply-LwLogExport.ps1')

    # About: no stock Galaxy Store / runtime update UI (Manager owns suite updates)
    & (Join-Path $PSScriptRoot 'Apply-LwAboutSanitize.ps1')

    # After library helper is on disk: 3rd-party preview fallbacks (keep asset seed first)
    Apply-WatchFacePreviewFallbacks

    # HMRootActivity: keep in recents but branded; mark secondary dialogs excludeFromRecents already present
    $manifest = Join-Path $root 'AndroidManifest.xml'
    if (Test-Path $manifest) {
        $m = [System.IO.File]::ReadAllText($manifest)
        $m2 = $m
        # System label "Legacy Plugin" is set by Apply-LegacyComponentLabels.
        # HMLaunchActivity already uses HIDDEN_LAUNCHER only - good
        if ($m2 -ne $m) {
            [System.IO.File]::WriteAllText($manifest, $m2, [System.Text.UTF8Encoding]::new($false))
        }
        Write-StubNote 'plugin has no MAIN/LAUNCHER (HIDDEN_LAUNCHER only)'
    }

    Repair-LeftoverPackageIdFields $root

    # Soft-fail Notification settings: wrap common SecurityException paths is already partially done;
    # ensure NL component field consistency (after field repair).
    $nu = Join-Path $root 'smali_classes2\com\samsung\android\gearoplugin\activity\notification\util\NotificationUtil.smali'
    if (Test-Path $nu) {
        $n = [System.IO.File]::ReadAllText($nu)
        if ($n -match 'com\.samsung\.android\.gearoplugin/com\.samsung\.accessory\.goproviders') {
            $n2 = $n.Replace(
                'com.samsung.android.gearoplugin/com.samsung.accessory.goproviders.sanotificationservice.eventhandler.NotificationListener',
                'com.legacywearable.gearoplugin/com.samsung.accessory.goproviders.sanotificationservice.eventhandler.NotificationListener')
            [System.IO.File]::WriteAllText($nu, $n2, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'NotificationUtil NL component -> legacy'
        } else {
            Write-StubNote 'NotificationUtil NL component already legacy'
        }
    }

    # Weather: if location request fails, surface actionable fallback in WeatherLocationHelper
    Apply-WeatherLocationFallback $root

    # SMS reply: prefer template / non-STT path when voice network fails
    Apply-SmsReplyFallback $root

    # CMC / default-SMS consent loop (watch + Messages "Text on Galaxy devices")
    Apply-CmcConsentSync $root

    # Timezone/clock: push phone TZ+time on SAP connect / INITIAL_DONE (Gear S3 factory KST)
    Apply-TimeSyncOnConnect $root

    # BH-019 / Email + notification package visibility (Fold 2026-11-23)
    Apply-EmailSettingsAndNotifVisibility $root

    # Samsung Pay Watch Plug-in AIDL (TABLED - gated). See $script:ApplySamsungPayStubs.
    if ($script:ApplySamsungPayStubs) {
        Apply-PayEnablingAidlDescriptors $root
    } else {
        Write-StubNote 'Samsung Pay stubs skipped (ApplySamsungPayStubs=false; RFE tabled)'
    }
}

function Apply-PayEnablingAidlDescriptors {
    param([string]$Root)

    # Companion (com.samsung.android.samsungpay.gear) binds ENABLING_SERVICE and expects
    # stock AIDL names. Pipeline package-rename rewrote DESCRIPTOR strings to legacywearable.*
    # which breaks Binder interface negotiation. Keep Java package paths; restore DESCRIPTORs only.
    $pairs = @(
        @{ Old = 'com.legacywearable.gearoplugin.service.IPayEnablingService'; New = 'com.samsung.android.gearoplugin.service.IPayEnablingService' },
        @{ Old = 'com.legacywearable.gearoplugin.service.IResultListener'; New = 'com.samsung.android.gearoplugin.service.IResultListener' },
        @{ Old = 'com.legacywearable.gearoplugin.service.IBundleResultListener'; New = 'com.samsung.android.gearoplugin.service.IBundleResultListener' }
    )
    $dir = Join-Path $Root 'smali_classes3\com\samsung\android\gearoplugin\service'
    if (-not (Test-Path -LiteralPath $dir)) {
        Write-StubNote 'PayEnabling AIDL: service dir missing'
        return
    }
    $files = Get-ChildItem -LiteralPath $dir -Filter 'I*.smali' -File -ErrorAction SilentlyContinue
    $changed = 0
    foreach ($f in $files) {
        $t = [System.IO.File]::ReadAllText($f.FullName)
        $orig = $t
        foreach ($p in $pairs) {
            if ($t.Contains($p.Old)) { $t = $t.Replace($p.Old, $p.New) }
        }
        if ($t -ne $orig) {
            [System.IO.File]::WriteAllText($f.FullName, $t, [System.Text.UTF8Encoding]::new($false))
            $changed++
        }
    }
    if ($changed -gt 0) {
        Write-StubNote ("PayEnabling AIDL descriptors restored to stock names ({0} files)" -f $changed)
    } else {
        # Presence check: already stock, or unexpected
        $sample = Join-Path $dir 'IPayEnablingService.smali'
        if ((Test-Path $sample) -and (Select-String -Path $sample -Pattern 'com.samsung.android.gearoplugin.service.IPayEnablingService' -Quiet)) {
            Write-StubNote 'PayEnabling AIDL descriptors already stock'
        } else {
            Write-StubNote 'PayEnabling AIDL: no legacy descriptors found to restore'
        }
    }
}

function Apply-EmailSettingsAndNotifVisibility {
    param([string]$Root)

    # Hide Settings → Email (Samsung Email-only Gear mail; useless without that app)
    $sc8 = Join-Path $Root 'smali_classes2\com\samsung\android\gearoplugin\cards\setting\SettingsCard8.smali'
    $hideEmail = @'
.method private enableEmail()V
    .locals 2

    # Legacy dual-stack: hide Email (Samsung Email-only Gear mail). No longer useful on modern phones.
    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/cards/setting/SettingsCard8;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/android/gearoplugin/cards/setting/SettingsCard8;->mEmailMenuDivider:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/android/gearoplugin/cards/setting/SettingsCard8;->mEmailMenu:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/android/gearoplugin/cards/setting/SettingsCard8;->notifyCardVisibilityIfChanged()V

    return-void
.end method
'@
    if (Set-SmaliMethodBody -Path $sc8 -MethodSig '.method private enableEmail()V' -NewBody $hideEmail) {
        Write-StubNote 'SettingsCard8.enableEmail -> keep GONE'
    }

    # Align Email settings intent with manifest filter (Protect left smali rewritten)
    if (Test-Path $sc8) {
        $sc8t = [System.IO.File]::ReadAllText($sc8)
        $wrong = 'com.legacywearable.accessory.saproviders.saemail.saemailsettings'
        $right = 'com.samsung.accessory.saproviders.saemail.saemailsettings'
        if ($sc8t.Contains($wrong)) {
            $sc8t = $sc8t.Replace($wrong, $right)
            [System.IO.File]::WriteAllText($sc8, $sc8t, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'SettingsCard8 saemailsettings action -> samsung FQCN'
        } elseif ($sc8t.Contains($right)) {
            Write-StubNote 'SettingsCard8 saemailsettings action already aligned'
        }
    }

    # Quick Responses: launch Navigator fragment host directly (broadcast path unreliable)
    $emailDir = Join-Path $Root 'smali_classes2\com\samsung\accessory\saproviders\saemail\setting\activity'
    $frag3 = Join-Path $emailDir 'SAEmailSettingFragment$3.smali'
    $frag31 = Join-Path $emailDir 'SAEmailSettingFragment$3$1.smali'
    if (Test-Path $frag3) {
        $f3 = [System.IO.File]::ReadAllText($frag3)
        if ($f3 -notmatch 'Navigator;->startSecondLvlFragment') {
            $frag3Body = @'
.class Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$3;
.super Ljava/lang/Object;
.source "SAEmailSettingFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment;


# direct methods
.method constructor <init>(Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment;)V
    .locals 0

    .line 194
    iput-object p1, p0, Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$3;->this$0:Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 196
    # Legacy dual-stack: bypass ACTION_LAUNCH_QUICK_RESPONSE broadcast; open in-app fragment host.
    iget-object v0, p0, Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$3;->this$0:Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment;

    invoke-static {v0}, Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment;->access$500(Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/samsung/android/gearoplugin/activity/setting/textinput/SAQuickMessageListActivity;

    new-instance v2, Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$3$1;

    invoke-direct {v2, p0}, Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$3$1;-><init>(Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$3;)V

    invoke-static {v0, v1, v2}, Lcom/samsung/android/gearoplugin/activity/Navigator;->startSecondLvlFragment(Landroid/content/Context;Ljava/lang/Class;Lcom/samsung/android/gearoplugin/activity/Navigator$IntentHandler;)V

    return-void
.end method
'@
            $frag31Body = @'
.class Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$3$1;
.super Ljava/lang/Object;
.source "SAEmailSettingFragment.java"

# interfaces
.implements Lcom/samsung/android/gearoplugin/activity/Navigator$IntentHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$3;


# direct methods
.method constructor <init>(Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$3;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$3$1;->this$1:Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addDataToIntent(Landroid/content/Intent;)V
    .locals 2

    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string/jumbo v0, "quickMessageType"

    const-string/jumbo v1, "text_template"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-void
.end method
'@
            [System.IO.File]::WriteAllText($frag3, $frag3Body, [System.Text.UTF8Encoding]::new($false))
            [System.IO.File]::WriteAllText($frag31, $frag31Body, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'SAEmailSettingFragment$3 Quick Responses -> Navigator direct'
        } else {
            Write-StubNote 'SAEmailSettingFragment$3 Navigator path present'
        }
    }

    # Toast when Samsung Email CREATE_ACCOUNT missing (silent ANFE was a no-op)
    $addBtn = Join-Path $emailDir 'SAEmailSettingFragment$LoadAccountListTask$AccountListAdapter$1.smali'
    if (Test-Path $addBtn) {
        $ab = [System.IO.File]::ReadAllText($addBtn)
        if ($ab -notmatch "Samsung Email isn\\'t installed") {
            $oldCatch = @'
    :catch_0
    move-exception p1

    .line 615
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LIST_VIEW_TYPE_ADD_BUTTON, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/ActivityNotFoundException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SAEmailSettingFragment"

    invoke-static {v0, p1}, Lcom/samsung/accessory/saproviders/saemail/backend/SAEmailNotiLogs;->LogE(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    return-void
.end method
'@
            $newCatch = @'
    :catch_0
    move-exception p1

    .line 615
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LIST_VIEW_TYPE_ADD_BUTTON, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/ActivityNotFoundException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SAEmailSettingFragment"

    invoke-static {v0, p1}, Lcom/samsung/accessory/saproviders/saemail/backend/SAEmailNotiLogs;->LogE(Ljava/lang/String;Ljava/lang/String;)V

    .line 616
    # Legacy dual-stack: Fold has no Samsung Email CREATE_ACCOUNT target - tell the user instead of silent no-op
    iget-object p1, p0, Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$LoadAccountListTask$AccountListAdapter$1;->this$2:Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$LoadAccountListTask$AccountListAdapter;

    iget-object p1, p1, Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$LoadAccountListTask$AccountListAdapter;->this$1:Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$LoadAccountListTask;

    iget-object p1, p1, Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment$LoadAccountListTask;->this$0:Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment;

    invoke-static {p1}, Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment;->access$500(Lcom/samsung/accessory/saproviders/saemail/setting/activity/SAEmailSettingFragment;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "Samsung Email isn\'t installed on this phone."

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_2
    return-void
.end method
'@
            if ($ab.Contains($oldCatch)) {
                $ab = $ab.Replace($oldCatch, $newCatch)
                [System.IO.File]::WriteAllText($addBtn, $ab, [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'Email Add-account ANFE -> Toast'
            } else {
                Write-StubNote 'Email Add-account toast: stock catch block not found (check tree)'
            }
        } else {
            Write-StubNote 'Email Add-account Toast present'
        }
    }

    # Package visibility + SettingLauncherReceiver action alignment (API 30+)
    $man = Join-Path $Root 'AndroidManifest.xml'
    if (Test-Path $man) {
        $mt = [System.IO.File]::ReadAllText($man)
        $changed = $false
        if ($mt -notmatch 'android\.permission\.QUERY_ALL_PACKAGES') {
            $mt = $mt.Replace(
                '<queries>',
                "<uses-permission android:name=`"android.permission.QUERY_ALL_PACKAGES`"/>`r`n    <queries>")
            $changed = $true
        }
        if ($mt -notmatch 'android\.intent\.category\.LAUNCHER') {
            $mt = $mt.Replace(
                '</queries>',
                "    <intent>`r`n            <action android:name=`"android.intent.action.MAIN`"/>`r`n            <category android:name=`"android.intent.category.LAUNCHER`"/>`r`n        </intent>`r`n    </queries>")
            $changed = $true
        }
        # Smali SettingLauncherReceiver compares legacywearable.gearoplugin.ACTION_LAUNCH_*; filters must match
        $launcherActions = @(
            'ACTION_LAUNCH_TTS',
            'ACTION_LAUNCH_SOS',
            'ACTION_LAUNCH_SETTINGS_SUB_MENU',
            'ACTION_LAUNCH_NOTIFICATION',
            'ACTION_LAUNCH_QUICK_RESPONSE'
        )
        foreach ($a in $launcherActions) {
            $from = "com.samsung.android.gearoplugin.$a"
            $to = "com.legacywearable.gearoplugin.$a"
            if ($mt.Contains("android:name=`"$from`"")) {
                $mt = $mt.Replace("android:name=`"$from`"", "android:name=`"$to`"")
                $changed = $true
            }
        }
        if ($changed) {
            [System.IO.File]::WriteAllText($man, $mt, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'gearoplugin QUERY_ALL / LAUNCHER queries / SettingLauncherReceiver actions'
        } else {
            Write-StubNote 'gearoplugin package-visibility + launcher actions already present'
        }
    }
}

function Apply-TimeSyncOnConnect {
    param([string]$Root)
    $tj = Join-Path $Root 'smali_classes3\com\samsung\android\hostmanager\jsoncontroller\TimeJSONReceiver.smali'
    if (-not (Test-Path $tj)) {
        Write-StubNote 'TimeJSONReceiver.smali missing - skip time sync stub'
        return
    }
    $t = [System.IO.File]::ReadAllText($tj)
    if ($t -notmatch 'onWearableConnected\(\) push TZ\+time deviceId=') {
        $connected = @'
.method public onWearableConnected(Ljava/lang/String;)V
    .locals 3

    # Legacy dual-stack: stock left this empty, so Gear S3 kept factory Asia/Seoul
    # across reconnect/repair. Push phone TZ + wall clock on every SAP connect.
    sget-object v0, Lcom/samsung/android/hostmanager/jsoncontroller/TimeJSONReceiver;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onWearableConnected() push TZ+time deviceId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/hostmanager/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/hostmanager/jsoncontroller/TimeJSONReceiver;->mTimezone:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/samsung/android/hostmanager/jsoncontroller/TimeJSONReceiver;->sendTimeZone(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/samsung/android/hostmanager/jsoncontroller/TimeJSONReceiver;->onlySendDateTime(Ljava/lang/String;)V

    return-void
.end method
'@
        if (Set-SmaliMethodBody -Path $tj -MethodSig '.method public onWearableConnected(Ljava/lang/String;)V' -NewBody $connected) {
            Write-StubNote 'TimeJSONReceiver.onWearableConnected -> push TZ+time'
            $t = [System.IO.File]::ReadAllText($tj)
        }
    } else {
        Write-StubNote 'TimeJSONReceiver.onWearableConnected push present'
    }

    if ($t -notmatch 'Legacy dual-stack: also push TZ\+time \(stock only cached mTimezone\)') {
        $old = @'
    :cond_3
    sget-object p1, Lcom/samsung/android/hostmanager/jsonmodel/JSONUtil$HMMessage;->MSG_INITIAL_DONE:Lcom/samsung/android/hostmanager/jsonmodel/JSONUtil$HMMessage;
'@
        $new = @'
    :cond_3
    # Keep deviceId (p1) - stock overwrote it with the enum and never pushed TZ.
    move-object v7, p1

    sget-object p1, Lcom/samsung/android/hostmanager/jsonmodel/JSONUtil$HMMessage;->MSG_INITIAL_DONE:Lcom/samsung/android/hostmanager/jsonmodel/JSONUtil$HMMessage;
'@
        if ($t.Contains($old.Trim())) {
            # Normalize line endings for replace
            $t2 = $t.Replace($old, $new)
            if ($t2 -eq $t) {
                $t2 = $t.Replace(($old -replace "`r`n", "`n"), ($new -replace "`r`n", "`n"))
            }
            # Insert send after MSG_INITIAL_DONE timezone log if not present
            $anchor = 'invoke-static {p3, p1}, Lcom/samsung/android/hostmanager/log/Log;->d(Ljava/lang/String;Ljava/lang/String;)V'
            $insert = @"
$anchor

    # Legacy dual-stack: also push TZ+time (stock only cached mTimezone).
    invoke-virtual {p0, v7}, Lcom/samsung/android/hostmanager/jsoncontroller/TimeJSONReceiver;->sendTimeZone(Ljava/lang/String;)V

    invoke-virtual {p0, v7}, Lcom/samsung/android/hostmanager/jsoncontroller/TimeJSONReceiver;->onlySendDateTime(Ljava/lang/String;)V
"@
            # Only within MSG_INITIAL_DONE: replace the log.d that follows "MSG_INITIAL_DONE timezone"
            $marker = 'onDataAvailable() MSG_INITIAL_DONE timezone'
            $idx = $t2.IndexOf($marker)
            if ($idx -ge 0) {
                $after = $t2.IndexOf($anchor, $idx)
                if ($after -ge 0 -and $t2.IndexOf('also push TZ+time', $idx) -lt 0) {
                    $t2 = $t2.Remove($after, $anchor.Length).Insert($after, $insert)
                    [System.IO.File]::WriteAllText($tj, $t2, [System.Text.UTF8Encoding]::new($false))
                    Write-StubNote 'TimeJSONReceiver.MSG_INITIAL_DONE -> push TZ+time'
                } else {
                    Write-StubNote 'TimeJSONReceiver.MSG_INITIAL_DONE push already present or anchor missing'
                }
            } else {
                # Still write deviceId preserve if that part applied
                if ($t2 -ne $t) {
                    [System.IO.File]::WriteAllText($tj, $t2, [System.Text.UTF8Encoding]::new($false))
                    Write-StubNote 'TimeJSONReceiver.MSG_INITIAL_DONE deviceId preserve applied (send insert skipped)'
                } else {
                    Write-StubNote 'TimeJSONReceiver.MSG_INITIAL_DONE pattern not found'
                }
            }
        } else {
            Write-StubNote 'TimeJSONReceiver.MSG_INITIAL_DONE cond_3 pattern not found'
        }
    } else {
        Write-StubNote 'TimeJSONReceiver.MSG_INITIAL_DONE push present'
    }
}

function Apply-WeatherDualIntentActions {
    param([string]$Root)
    # Watch-synced *_settings.xml still names MotherPackageIntentAction as stock
    # com.samsung.accessory.saweather.* while package rewrite only kept legacywearable actions.
    # Dual-register so Apps → Weather gear opens WeatherSettingsActivity.
    $manifest = Join-Path $Root 'AndroidManifest.xml'
    if (-not (Test-Path $manifest)) { return }
    $m = [System.IO.File]::ReadAllText($manifest)
    $orig = $m
    if ($m -notmatch 'com\.samsung\.accessory\.saweather\.settings') {
        $m = $m -replace '(<action android:name="com\.legacywearable\.accessory\.saweather\.settings"/>)',
            "`$1`r`n                <action android:name=`"com.samsung.accessory.saweather.settings`"/>"
    }
    if ($m -notmatch 'com\.samsung\.accessory\.saweather\.citylist') {
        $m = $m -replace '(<action android:name="com\.legacywearable\.accessory\.saweather\.citylist"/>)',
            "`$1`r`n                <action android:name=`"com.samsung.accessory.saweather.citylist`"/>"
    }
    if ($m -notmatch 'com\.samsung\.accessory\.saweather\.launch\.weathersetting') {
        $m = $m -replace '(<action android:name="com\.legacywearable\.accessory\.saweather\.launch\.weathersetting"/>)',
            "`$1`r`n                <action android:name=`"com.samsung.accessory.saweather.launch.weathersetting`"/>"
    }
    if ($m -notmatch 'com\.samsung\.android\.weather\.intent\.action\.SEARCH') {
        $m = $m -replace '(<activity[^>]*WeatherSearchActivity[^>]*>\s*<meta-data[^>]*/>\s*<intent-filter>\s*)',
            "`$1<action android:name=`"com.samsung.android.weather.intent.action.SEARCH`"/>`r`n                <category android:name=`"android.intent.category.DEFAULT`"/>`r`n                "
    }
    if ($m -notmatch 'com\.samsung\.android\.weather\.intent\.action\.CITYLIST') {
        $m = $m -replace '(<action android:name="com\.samsung\.accessory\.saweather\.citylist"/>)',
            "`$1`r`n                <action android:name=`"com.samsung.android.weather.intent.action.CITYLIST`"/>"
    }
    if ($m -ne $orig) {
        [System.IO.File]::WriteAllText($manifest, $m, [System.Text.UTF8Encoding]::new($false))
        Write-StubNote 'Weather dual intent actions (stock + legacy) for watch settings XML'
    } else {
        Write-StubNote 'Weather dual intent actions already present'
    }

    # Force full WeatherSettingsFragment (avoids SimpleSettings → daemonapp toast)
    $wsa = Join-Path $Root 'smali_classes2\com\samsung\accessory\saweather\ui\setting\WeatherSettingsActivity.smali'
    if (Test-Path $wsa) {
        $wt = [System.IO.File]::ReadAllText($wsa)
        if ($wt -match 'Always use in-plugin WeatherSettingsFragment') {
            Write-StubNote 'WeatherSettingsActivity full-settings force present'
        } elseif ($wt -match 'onCreate : gearMode') {
            $wt2 = $wt -replace '(invoke-static \{p1, v1\}, Lcom/samsung/android/weather/common/base/utils/SLog;->d\(Ljava/lang/String;Ljava/lang/String;\)V\s+const/4 v1, 0x0\s+const/4 v2, 0x1\s+)',
                "`$1`r`n    # Legacy dual-stack: Always use in-plugin WeatherSettingsFragment`r`n    goto :cond_0`r`n`r`n    "
            if ($wt2 -ne $wt) {
                [System.IO.File]::WriteAllText($wsa, $wt2, [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'WeatherSettingsActivity forced full settings (no daemonapp toast)'
            }
        }
    }
}

function Apply-WeatherInitSoftFail {
    param([string]$Root)
    $app = Join-Path $Root 'smali_classes2\com\samsung\accessory\saweather\SAWeatherApp.smali'
    if (-not (Test-Path $app)) { return }
    $t = [System.IO.File]::ReadAllText($app)
    if ($t -match 'setSettingInfo Empty values soft-fail') {
        Write-StubNote 'SAWeatherApp.setSettingInfo Empty values soft-fail present'
    } else {
        $pat = '(?ms)(\.line 87\s+:cond_8\s+)(invoke-virtual \{p0, v0\}, Lcom/samsung/android/weather/common/weatherdb/retriever/DBRetriever;->setSettingInfo\(Lcom/samsung/android/weather/common/base/info/SettingInfo;\)I\s+)(:cond_9\s+return-void\s+\.end method)'
        if ($t -match $pat) {
            $repl = @'
.line 87
    :cond_8
    :try_start_legacy_set_setting
    invoke-virtual {p0, v0}, Lcom/samsung/android/weather/common/weatherdb/retriever/DBRetriever;->setSettingInfo(Lcom/samsung/android/weather/common/base/info/SettingInfo;)I
    :try_end_legacy_set_setting
    .catch Ljava/lang/IllegalArgumentException; {:try_start_legacy_set_setting .. :try_end_legacy_set_setting} :catch_legacy_empty_values

    goto :cond_9

    :catch_legacy_empty_values
    move-exception p0

    const-string p0, "SAWeatherApp"

    const-string v0, "setSettingInfo Empty values soft-fail (legacy dual-stack)"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method
'@
            $t = [regex]::Replace($t, $pat, { param($m) $repl }, 1)
            [System.IO.File]::WriteAllText($app, $t, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'SAWeatherApp.setSettingInfo Empty values soft-fail'
        } else {
            Write-StubNote 'SAWeatherApp.setSettingInfo pattern not found'
        }
    }
}

function Apply-WeatherInternalDb {
    param([string]$Root)
    # Productized: Gear weather must use plugin-local SQLite (INTERNAL), never phone
    # Weather ContentResolver (signature-locked / AccuWeather authority missing for dual-stack).
    $app = Join-Path $Root 'smali_classes2\com\samsung\accessory\saweather\SAWeatherApp.smali'
    if (Test-Path $app) {
        $t = [System.IO.File]::ReadAllText($app)
        $changed = $false
        if ($t -notmatch 'isStandAlone forced true \(legacy dual-stack internal weather DB\)') {
            $standalone = @'
.method private static isStandAlone(Landroid/content/Context;)Z
    .locals 2

    # Legacy dual-stack: never use phone Weather ContentResolver
    # (com.sec.android.daemonapp.ap.accuweather.provider is signature-locked / schema-moved).
    # Force INTERNAL SQLite via WeatherContentQuery (DBAccessType 0).
    const-string v0, "SAWeatherApp"

    const-string v1, "isStandAlone forced true (legacy dual-stack internal weather DB)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    return v0
.end method
'@
            if (Set-SmaliMethodBody -Path $app -MethodSig '.method private static isStandAlone(Landroid/content/Context;)Z' -NewBody $standalone) {
                Write-StubNote 'SAWeatherApp.isStandAlone -> true (internal weather DB)'
                $changed = $true
                $t = [System.IO.File]::ReadAllText($app)
            }
        } else {
            Write-StubNote 'SAWeatherApp.isStandAlone internal-DB force present'
        }
        # Fold stock Weather meta gearmode=3 routes watch Update to ExternalNetworkRetriever /
        # daemonapp; force 0 so InternalNetworkRetriever + plugin-local DB completes the spin.
        if ($t -notmatch 'getWeatherWidgetGearMode forced 0 \(legacy dual-stack internal refresh\)') {
            $gearmode = @'
.method public static getWeatherWidgetGearMode(Landroid/content/Context;)I
    .locals 2

    # Legacy dual-stack: Fold stock Weather reports gearmode=3, which routes
    # watch Update/refresh to ExternalNetworkRetriever / daemonapp and the
    # spinner never completes. Force 0 so InternalNetworkRetriever + plugin DB.
    const-string v0, "SAWeatherApp"

    const-string v1, "getWeatherWidgetGearMode forced 0 (legacy dual-stack internal refresh)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0
.end method
'@
            if (Set-SmaliMethodBody -Path $app -MethodSig '.method public static getWeatherWidgetGearMode(Landroid/content/Context;)I' -NewBody $gearmode) {
                Write-StubNote 'SAWeatherApp.getWeatherWidgetGearMode -> 0 (internal refresh)'
                $changed = $true
                $t = [System.IO.File]::ReadAllText($app)
            }
        } else {
            Write-StubNote 'SAWeatherApp.getWeatherWidgetGearMode force-0 present'
        }
        if ($t -notmatch 'Do not retarget com\.sec\.android\.daemonapp') {
            $t2 = $t -replace '(invoke-static \{p0\}, Lcom/samsung/accessory/saweather/SAWeatherApp;->getWeatherWidgetGearMode\(Landroid/content/Context;\)I\s+move-result v5\s+const/4 v6, 0x1\s+)',
                "`$1`r`n    # Legacy dual-stack: keep service package = plugin package (v2).`r`n    # Do not retarget com.sec.android.daemonapp`r`n    goto :cond_4`r`n`r`n    "
            if ($t2 -ne $t) {
                [System.IO.File]::WriteAllText($app, $t2, [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'SAWeatherApp.init skips daemonapp service-package retarget'
                $changed = $true
            }
        } else {
            Write-StubNote 'SAWeatherApp.init daemonapp skip present'
        }
    }

    $ru = Join-Path $Root 'smali_classes3\com\samsung\android\weather\service\provider\util\RetrieverUtil.smali'
    if (Test-Path $ru) {
        $rt = [System.IO.File]::ReadAllText($ru)
        if ($rt -match 'getDaemonDivision soft-null') {
            Write-StubNote 'RetrieverUtil.getDaemonDivision soft-null present'
        } elseif ($rt -match '\.method public static getDaemonDivision\(Landroid/content/Context;\)Ljava/lang/String;') {
            $body = @'
.method public static getDaemonDivision(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    # Legacy dual-stack: skip querying phone Weather provider (signature / missing authority noise).
    const-string v0, "RetrieverUtil"

    const-string v1, "getDaemonDivision soft-null (legacy dual-stack; no daemonapp provider poke)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0
.end method
'@
            if (Set-SmaliMethodBody -Path $ru -MethodSig '.method public static getDaemonDivision(Landroid/content/Context;)Ljava/lang/String;' -NewBody $body) {
                Write-StubNote 'RetrieverUtil.getDaemonDivision soft-null (no provider poke)'
            }
        }
    }

    # Locations row in SimpleSettings must not setPackage(daemonapp)
    $loc = Join-Path $Root 'smali_classes2\com\samsung\accessory\saweather\ui\setting\WeatherSimpleSettingsFragment$1$1.smali'
    if (Test-Path $loc) {
        $lt = [System.IO.File]::ReadAllText($loc)
        if ($lt -match 'do not target phone Weather') {
            Write-StubNote 'SimpleSettings Locations package=self present'
        } elseif ($lt -match 'const-string v1, "com\.sec\.android\.daemonapp"') {
            $lt2 = $lt.Replace(
                "const-string v1, `"com.sec.android.daemonapp`"`r`n`r`n    .line 84`r`n    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;",
                @"
# Legacy dual-stack: do not target phone Weather (com.sec.android.daemonapp).
    iget-object v1, p0, Lcom/samsung/accessory/saweather/ui/setting/WeatherSimpleSettingsFragment`$1`$1;->this`$1:Lcom/samsung/accessory/saweather/ui/setting/WeatherSimpleSettingsFragment`$1;

    iget-object v1, v1, Lcom/samsung/accessory/saweather/ui/setting/WeatherSimpleSettingsFragment`$1;->this`$0:Lcom/samsung/accessory/saweather/ui/setting/WeatherSimpleSettingsFragment;

    invoke-virtual {v1}, Lcom/samsung/accessory/saweather/ui/setting/WeatherSimpleSettingsFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 84
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;
"@)
            if ($lt2 -eq $lt) {
                $lt2 = $lt -replace 'const-string v1, "com\.sec\.android\.daemonapp"', 'const-string v1, "com.legacywearable.gearoplugin"'
            }
            if ($lt2 -ne $lt) {
                [System.IO.File]::WriteAllText($loc, $lt2, [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'SimpleSettings Locations setPackage -> plugin (not daemonapp)'
            }
        }
    }
}

function Apply-WeatherLocationFallback {
    param([string]$Root)
    Apply-WeatherDualIntentActions -Root $Root
    Apply-WeatherInternalDb -Root $Root
    Apply-WeatherInitSoftFail -Root $Root
    $helper = Join-Path $Root 'smali_classes3\com\samsung\android\weather\service\provider\WeatherLocationHelper.smali'
    if (-not (Test-Path $helper)) {
        Write-StubNote 'WeatherLocationHelper missing'
        return
    }
    $t = [System.IO.File]::ReadAllText($helper)
    if ($t -match 'checkNetworkState forced true \(legacy dual-stack') {
        Write-StubNote 'weather location handoff already present'
        return
    }
    # checkNetworkState often blocks current-location on dual-stack; allow GPS handoff to proceed.
    # requestLocationUpdate already falls through to getCurrentLocation / city-add when GPS fails.
    if ($t -match '\.method (public|protected) checkNetworkState\(Landroid/content/Context;\)Z') {
        $cns = @'
.method protected checkNetworkState(Landroid/content/Context;)Z
    .locals 2

    # Legacy dual-stack: do not block current-location solely on connectivity edge cases.
    # Return true so requestLocationUpdate proceeds to GPS / last-known; failures still fall through to city add.
    const-string v0, "WeatherLocationHelper"

    const-string v1, "checkNetworkState forced true (legacy dual-stack location handoff)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    return v0
.end method
'@
        if (Set-SmaliMethodBody -Path $helper -MethodSig '.method protected checkNetworkState(Landroid/content/Context;)Z' -NewBody $cns) {
            Write-StubNote 'WeatherLocationHelper.checkNetworkState -> true (location handoff)'
        }
    }
}

function Apply-CmcConsentSync {
    param([string]$Root)
    # Stop endless watch "set default Messages" + phone "Text on Galaxy devices" loop:
    # local setting_allow_text_on_galaxy_devices stays false while Messages CMC UI is already ON.
    $checker = Join-Path $Root 'smali_classes2\com\samsung\accessory\saproviders\samessage\utils\SAMessageDefaultChecker.smali'
    if (Test-Path $checker) {
        $t = [System.IO.File]::ReadAllText($checker)
        if ($t -match 'seeded AllowTextOnGalaxyDevices=true \(legacy CMC sync\)') {
            Write-StubNote 'SAMessageDefaultChecker CMC consent seed already applied'
        } elseif ($t -match '\.method private isPreloadAndroidMessageDefault\(Ljava/lang/String;Z\)Z') {
            $body = @'
.method private isPreloadAndroidMessageDefault(Ljava/lang/String;Z)Z
    .locals 3

    invoke-static {}, Lcom/samsung/accessory/saproviders/samessage/utils/SAPackageInfo;->isAmPreloaded()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "com.google.android.apps.messaging"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    if-eqz p2, :cond_2

    invoke-static {}, Lcom/samsung/accessory/saproviders/samessage/setting/SAAndroidMessageSetting;->getUserConsentSetting()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    :cond_0
    iget-object p1, p0, Lcom/samsung/accessory/saproviders/samessage/utils/SAMessageDefaultChecker;->mContext:Landroid/content/Context;

    if-nez p1, :cond_1

    invoke-static {}, Lcom/samsung/accessory/saproviders/SAProvidersApp;->getContext()Landroid/content/Context;

    move-result-object p1

    :cond_1
    if-eqz p1, :cond_3

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/samsung/accessory/saproviders/samessage/utils/SAAmMessagePreference;->setSettingAllowTextOnGalaxyDevices(Landroid/content/Context;Z)V

    const-string p1, "GM/TelephonyPermission"

    const-string v0, "isPreloadAndroidMessageDefault: seeded AllowTextOnGalaxyDevices=true (legacy CMC sync)"

    invoke-static {p1, v0}, Lcom/samsung/accessory/saproviders/samessage/debug/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    const/4 p1, 0x1

    goto :goto_2

    :cond_3
    const/4 p1, 0x0

    :goto_2
    return p1
.end method
'@
            if (Set-SmaliMethodBody -Path $checker -MethodSig '.method private isPreloadAndroidMessageDefault(Ljava/lang/String;Z)Z' -NewBody $body) {
                Write-StubNote 'SAMessageDefaultChecker seeds CMC consent when Messages is default'
            }
        }
    }
    $relay = Join-Path $Root 'smali_classes2\com\samsung\accessory\saproviders\samessage\SAWatchRelay.smali'
    if (Test-Path $relay) {
        $t = [System.IO.File]::ReadAllText($relay)
        if ($t -match 'skip CMC reopen') {
            Write-StubNote 'SAWatchRelay.requestChangeDefaultAM already skips CMC reopen'
        } elseif ($t -match '\.method private static requestChangeDefaultAM\(Landroid/content/Context;\)V') {
            $body = @'
.method private static requestChangeDefaultAM(Landroid/content/Context;)V
    .locals 3

    invoke-static {p0}, Lcom/samsung/accessory/saproviders/samessage/utils/SAMessageDefaultChecker;->getInstance(Landroid/content/Context;)Lcom/samsung/accessory/saproviders/samessage/utils/SAMessageDefaultChecker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/accessory/saproviders/samessage/utils/SAMessageDefaultChecker;->isPreloadAndroidMessageDefault()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/samsung/accessory/saproviders/samessage/utils/SAAmMessagePreference;->setSettingAllowTextOnGalaxyDevices(Landroid/content/Context;Z)V

    const-string v1, "GM/WatchRelay"

    const-string v2, "requestChangeDefaultAM: Messages default; seeded consent + sendDefaultSmsApplication (skip CMC reopen)"

    invoke-static {v1, v2}, Lcom/samsung/accessory/saproviders/samessage/debug/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/samsung/accessory/saproviders/samessage/utils/SAMessageDefaultChecker;->sendDefaultSmsApplication()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.google.android.apps.messaging"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
'@
            if (Set-SmaliMethodBody -Path $relay -MethodSig '.method private static requestChangeDefaultAM(Landroid/content/Context;)V' -NewBody $body) {
                Write-StubNote 'SAWatchRelay.requestChangeDefaultAM seeds consent + skips CMC reopen'
            }
        }
    }
    # Inbound: when Google Messages is phone default, enable DATA_CHANGED sync into
    # stock watch Messages (com.samsung.message) - MDE often never reaches legacy package.
    if (Test-Path $checker) {
        $t = [System.IO.File]::ReadAllText($checker)
        if ($t -match 'enable data-change sync \(legacy MDE fallback\)') {
            Write-StubNote 'isSupportedDataChangeSync Google Messages fallback already applied'
        }
    }
    $nls = Join-Path $Root 'smali_classes2\com\samsung\accessory\goproviders\sanotificationservice\eventhandler\NotificationListener.smali'
    if (Test-Path $nls) {
        $t = [System.IO.File]::ReadAllText($nls)
        if ($t -match 'force-send Messages notification after history') {
            Write-StubNote 'NotificationListener Messages virtual-pkg force-forward already applied'
        }
    }
}

function Apply-SmsReplyFallback {
    param([string]$Root)
    # v1 reliable path: notification RemoteInput + SASmsMessageBgSender / SACallSmsManager (typed or template).
    # Voice STT on watch often hits signature-locked Samsung voice services → "network unavailable".
    $strings = Join-Path $Root 'res\values\strings.xml'
    if (Test-Path $strings) {
        $s = [System.IO.File]::ReadAllText($strings)
        $s2 = $s
        if ($s2 -match 'name="message_network_unavailable"') {
            $s2 = [regex]::Replace($s2,
                '(<string name="message_network_unavailable">)[^<]*(</string>)',
                '${1}Voice reply unavailable. Use a quick reply or type on the watch.${2}')
        }
        if ($s2 -match 'name="cmc_network_unavailable_toast_message"') {
            $s2 = [regex]::Replace($s2,
                '(<string name="cmc_network_unavailable_toast_message">)[^<]*(</string>)',
                '${1}Mobile data needed for some replies. Try a quick-reply template.${2}')
        }
        if ($s2 -ne $s) {
            [System.IO.File]::WriteAllText($strings, $s2, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'SMS reply strings clarify template/typed fallback'
        }
    }
    $exec = Join-Path $Root 'smali_classes2\com\samsung\accessory\goproviders\sanotificationservice\others\WearableActionExecutor.smali'
    if (Test-Path $exec) {
        $t = [System.IO.File]::ReadAllText($exec)
        if ($t -match 'catch Landroid/app/PendingIntent\$CanceledException') {
            Write-StubNote 'WearableActionExecutor RemoteInput reply path soft-fails CanceledException (typed/template OK)'
        }
    }
    $smsBg = Join-Path $Root 'smali_classes2\com\samsung\accessory\saproviders\samessage\transaction\SASmsMessageBgSender.smali'
    if (Test-Path $smsBg) {
        Write-StubNote 'SASmsMessageBgSender present (phone SMS send for watch compose/reply)'
    }
    $hm = Join-Path $Root 'smali_classes3\com\samsung\android\hostmanager\service\HostManager.smali'
    if (Test-Path $hm) {
        Write-StubNote 'HostManager text templates available for non-STT SMS reply'
    }
}

function Apply-AccessoryStubs {
    $root = Join-Path $Script:AndroidRoot 'decompiled\accessory'

    # Package rewrite must NOT turn Java FQCNs into com.legacywearable.accessory.* -
    # classes still live under com.samsung.accessory.*; wrong FQCN => WPROXY SAP handle 0.
    $defaultSvc = Join-Path $root 'smali\com\samsung\android\sdk\accessory\SADefaultServices.smali'
    if (Test-Path $defaultSvc) {
        $t = [System.IO.File]::ReadAllText($defaultSvc)
        $t2 = $t.
            Replace('com.legacywearable.accessory.safiletransfer.FTConsumerImpl', 'com.samsung.accessory.safiletransfer.FTConsumerImpl').
            Replace('com.legacywearable.accessory.safiletransfer.FTProviderImpl', 'com.samsung.accessory.safiletransfer.FTProviderImpl').
            Replace('com.legacywearable.accessory.sawebproxy.service.SAWebProxyProvider', 'com.samsung.accessory.sawebproxy.service.SAWebProxyProvider')
        if ($t2 -ne $t) {
            [System.IO.File]::WriteAllText($defaultSvc, $t2, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'SADefaultServices Java FQCNs restored (FT + WebProxy)'
        } else {
            Write-StubNote 'SADefaultServices Java FQCNs already correct'
        }
    }

    $fw = Join-Path $root 'smali\com\samsung\accessory\services\SAFrameworkService.smali'
    if (Test-Path $fw) {
        $t = [System.IO.File]::ReadAllText($fw)
        if ($t -match 'ensureWebProxyStarted: requested SAWebProxyProvider') {
            Write-StubNote 'SAFrameworkService ensureWebProxyStarted present'
        } else {
            Write-StubNote 'WARNING: SAFrameworkService missing ensureWebProxyStarted (patch tree)'
        }
    }

    # Ensure SAFTService calls ensureAgentsStarted (already patched in tree; re-assert)
    $svc = Join-Path $root 'smali\com\samsung\accessory\safiletransfer\core\SAFTService.smali'
    if (Test-Path $svc) {
        $t = [System.IO.File]::ReadAllText($svc)
        if ($t -match 'ensureAgentsStarted') {
            Write-StubNote 'SAFTService ensureAgentsStarted hook present'
        } else {
            Write-StubNote 'WARNING: SAFTService missing ensureAgentsStarted hook'
        }
    }
    $mgr = Join-Path $root 'smali\com\samsung\accessory\safiletransfer\core\SAFTManager.smali'
    if (Test-Path $mgr) {
        $t = [System.IO.File]::ReadAllText($mgr)
        if ($t -match '\.method public ensureAgentsStarted\(\)V') {
            Write-StubNote 'SAFTManager.ensureAgentsStarted present'
        } else {
            Write-StubNote 'WARNING: SAFTManager.ensureAgentsStarted missing'
        }
        # Fix PACKAGE_GEARPLUGIN field to legacy
        if ($t -match 'PACKAGE_GEARPLUGIN:Ljava/lang/String; = "com\.samsung\.android\.gearoplugin"') {
            $t2 = $t.Replace(
                '.field private static final PACKAGE_GEARPLUGIN:Ljava/lang/String; = "com.samsung.android.gearoplugin"',
                '.field private static final PACKAGE_GEARPLUGIN:Ljava/lang/String; = "com.legacywearable.gearoplugin"')
            [System.IO.File]::WriteAllText($mgr, $t2, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'SAFTManager.PACKAGE_GEARPLUGIN -> legacy'
        }
    }

    # Rename colliding ACCESS_WEARABLE_STATE declaration is already legacy in manifest;
    # ensure GlobalConstants / uses-permission don't reintroduce stock declare
    $manifest = Join-Path $root 'AndroidManifest.xml'
    if (Test-Path $manifest) {
        $m = [System.IO.File]::ReadAllText($manifest)
        # SAFTService ISAFTManager intent filter.
        # Fold baseline (Pay tabled): export legacy + stock dual so LW SAft resolves.
        # Pay path (gated): legacy-only - companion SAft requires size==1 on stock action.
        if ($script:ApplySamsungPayStubs) {
            if ($m -match 'safiletransfer\.core\.SAFTService') {
                $m2 = $m
                if ($m2 -notmatch 'com\.legacywearable\.accessory\.ISAFTManager') {
                    $m2 = $m2 -replace '(<service[^>]*safiletransfer\.core\.SAFTService[^>]*>\s*<intent-filter>\s*)',
                        "`$1<action android:name=`"com.legacywearable.accessory.ISAFTManager`"/>`r`n                "
                }
                if ($m2 -match 'safiletransfer\.core\.SAFTService[\s\S]*?com\.samsung\.accessory\.ISAFTManager') {
                    $m2 = [regex]::Replace($m2,
                        '(<service[^>]*safiletransfer\.core\.SAFTService[^>]*>\s*<intent-filter>[\s\S]*?)<action android:name="com\.samsung\.accessory\.ISAFTManager"\s*/>\s*',
                        '$1', 1)
                }
                if ($m2 -ne $m) {
                    [System.IO.File]::WriteAllText($manifest, $m2, [System.Text.UTF8Encoding]::new($false))
                    Write-StubNote 'SAFTService ISAFTManager -> legacy-only (Pay companion size==1)'
                    $m = $m2
                } else {
                    Write-StubNote 'SAFTService ISAFTManager already legacy-only'
                }
            }
        } elseif ($m -match 'safiletransfer\.core\.SAFTService' -and $m -notmatch 'com\.legacywearable\.accessory\.ISAFTManager') {
            $m = $m -replace '(<service[^>]*safiletransfer\.core\.SAFTService[^>]*>\s*<intent-filter>\s*)<action android:name="com\.samsung\.accessory\.ISAFTManager"/>',
                "`$1<action android:name=`"com.legacywearable.accessory.ISAFTManager`"/>`r`n                <action android:name=`"com.samsung.accessory.ISAFTManager`"/>"
            [System.IO.File]::WriteAllText($manifest, $m, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'SAFTService ISAFTManager intent -> legacy (+ stock dual)'
            $m = [System.IO.File]::ReadAllText($manifest)
        } elseif ($m -match 'com\.legacywearable\.accessory\.ISAFTManager' -and $m -notmatch 'com\.samsung\.accessory\.ISAFTManager') {
            $m2 = $m -replace '(<action android:name="com\.legacywearable\.accessory\.ISAFTManager"\s*/>)',
                "`$1`r`n                <action android:name=`"com.samsung.accessory.ISAFTManager`"/>"
            if ($m2 -ne $m) {
                [System.IO.File]::WriteAllText($manifest, $m2, [System.Text.UTF8Encoding]::new($false))
                Write-StubNote 'SAFTService ISAFTManager restored stock action (dual-stack baseline)'
                $m = $m2
            }
        } elseif ($m -match 'com\.legacywearable\.accessory\.ISAFTManager') {
            Write-StubNote 'SAFTService ISAFTManager legacy + stock dual present'
        }
        # Never declare stock Samsung permission name (DUPLICATE_PERMISSION vs watchuniteplugin)
        if ($m -match 'permission android:name="com\.samsung\.android\.hostmanager\.permission\.ACCESS_WEARABLE_STATE"') {
            $m = $m.Replace(
                'permission android:name="com.samsung.android.hostmanager.permission.ACCESS_WEARABLE_STATE"',
                'permission android:name="com.legacywearable.android.hostmanager.permission.ACCESS_WEARABLE_STATE"')
            [System.IO.File]::WriteAllText($manifest, $m, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'ACCESS_WEARABLE_STATE declaration renamed to legacy'
        } else {
            Write-StubNote 'ACCESS_WEARABLE_STATE already legacy-named'
        }
    }

    Repair-LeftoverPackageIdFields $root

    # After RFCOMM connect succeeds, BluetoothDevice.getName() / Adapter.getAddress()
    # throw SecurityException (BLUETOOTH_PRIVILEGED) on API 31+ without system signing -
    # that aborted an otherwise-good socket and surfaced as SAP a0000007.
    $rf = Join-Path $root 'smali\com\samsung\accessory\connectivity\bt\SABtRfConnection.smali'
    if (Test-Path $rf) {
        $t = [System.IO.File]::ReadAllText($rf)
        if ($t -match 'getRemoteDeviceName soft-fail \(no BLUETOOTH_PRIVILEGED\)') {
            Write-StubNote 'SABtRfConnection.getRemoteDeviceName PRIVILEGED soft-fail present'
        } else {
            $nameBody = @'
.method protected getRemoteDeviceName()Ljava/lang/String;
    .locals 2

    .line 647
    :try_start_0
    iget-object v0, p0, Lcom/samsung/accessory/connectivity/bt/SABtRfConnection;->mBtSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->getRemoteDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    # Legacy dual-stack: getName can require BLUETOOTH_PRIVILEGED after RFCOMM connect
    sget-object v0, Lcom/samsung/accessory/connectivity/bt/SABtRfConnection;->TAG:Ljava/lang/String;

    const-string v1, "getRemoteDeviceName soft-fail (no BLUETOOTH_PRIVILEGED) legacy dual-stack"

    invoke-static {v0, v1}, Lcom/samsung/accessory/utils/logging/SALog;->w(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, ""

    return-object v0
.end method
'@
            if (Set-SmaliMethodBody -Path $rf -MethodSig '.method protected getRemoteDeviceName()Ljava/lang/String;' -NewBody $nameBody) {
                Write-StubNote 'SABtRfConnection.getRemoteDeviceName PRIVILEGED soft-fail applied'
            } else {
                Write-StubNote 'WARNING: SABtRfConnection.getRemoteDeviceName patch failed'
            }
        }
        $t = [System.IO.File]::ReadAllText($rf)
        if ($t -match '02:00:00:00:00:00' -and ($t -match 'catch Ljava/lang/SecurityException;.*\r?\n.*catch_0' -or $t.Contains('.method private static getAddress()Ljava/lang/String;'))) {
            # Re-check method has try/catch for SecurityException
            if ($t -match '(?s)\.method private static getAddress\(\)Ljava/lang/String;.*?\.catch Ljava/lang/SecurityException;') {
                Write-StubNote 'SABtRfConnection.getAddress PRIVILEGED soft-fail present'
            } else {
                $addrBody = @'
.method private static getAddress()Ljava/lang/String;
    .locals 1

    .line 153
    :try_start_0
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getAddress()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    nop
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const-string v0, "02:00:00:00:00:00"

    return-object v0
.end method
'@
                if (Set-SmaliMethodBody -Path $rf -MethodSig '.method private static getAddress()Ljava/lang/String;' -NewBody $addrBody) {
                    Write-StubNote 'SABtRfConnection.getAddress PRIVILEGED soft-fail applied'
                } else {
                    Write-StubNote 'WARNING: SABtRfConnection.getAddress patch failed'
                }
            }
        } else {
            $addrBody = @'
.method private static getAddress()Ljava/lang/String;
    .locals 1

    .line 153
    :try_start_0
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getAddress()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    nop
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const-string v0, "02:00:00:00:00:00"

    return-object v0
.end method
'@
            if (Set-SmaliMethodBody -Path $rf -MethodSig '.method private static getAddress()Ljava/lang/String;' -NewBody $addrBody) {
                Write-StubNote 'SABtRfConnection.getAddress PRIVILEGED soft-fail applied'
            } else {
                Write-StubNote 'WARNING: SABtRfConnection.getAddress patch failed'
            }
        }
    }
}

function Apply-WatchPluginPackageMatch {
    $files = @(
        (Join-Path $Script:AndroidRoot 'decompiled\accessory\smali\com\samsung\android\sdk\accessory\SANotificationUtil.smali'),
        (Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes3\com\samsung\android\sdk\accessory\SANotificationUtil.smali')
    )
    foreach ($path in $files) {
        if (-not (Test-Path $path)) { continue }
        $t = [System.IO.File]::ReadAllText($path)
        if ($t -match 'legacywearable\.gearoplugin') {
            Write-StubNote ("isWatchPluginPackage already accepts legacy ({0})" -f (Split-Path $path -Leaf))
            continue
        }
        $old = @'
    const-string v0, "com.samsung.android.gear"

    .line 86
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0
'@
        $new = @'
    const-string v0, "com.samsung.android.gear"

    .line 86
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    # Legacy dual-stack: renamed plugin id must still count as watch plugin for NL
    const-string v0, "legacywearable.gearoplugin"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0
'@
        if ($t.Contains($old)) {
            $t2 = $t.Replace($old, $new)
            [System.IO.File]::WriteAllText($path, $t2, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote ("isWatchPluginPackage accepts legacywearable.gearoplugin ({0})" -f (Split-Path (Split-Path $path) -Leaf))
        }
    }
}

function Apply-MdecSoftFail {
    $path = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\smali_classes3\com\samsung\android\uhm\framework\appregistry\GmContentProviderContract$Gears.smali'
    if (-not (Test-Path $path)) { return }
    $t = [System.IO.File]::ReadAllText($path)
    if ($t -match 'mdecservice absent \(legacy dual-stack soft-fail\)') {
        Write-StubNote 'GmContentProviderContract.queryAllData already soft-fails'
        return
    }
    Write-StubNote 'GmContentProviderContract.queryAllData soft-fail expected in tree (apply manually if missing)'
}

function Apply-NotificationSoftFails {
    Apply-WatchPluginPackageMatch
    Apply-MdecSoftFail
    $root = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin'
    # Soft-fail CMC already in HostManager.initCMCSettingListener
    $hm = Join-Path $root 'smali_classes3\com\samsung\android\hostmanager\service\HostManager.smali'
    if (Test-Path $hm) {
        $t = [System.IO.File]::ReadAllText($hm)
        if ($t -match 'initCMCSettingListener\(\) skipped') {
            Write-StubNote 'CMC listener soft-skip present'
        }
    }
    # Soft-fail NotificationPermission checks that throw when provider denied
    $np = Join-Path $root 'smali_classes3\com\samsung\android\gearoplugin\permission\NotificationPermission.smali'
    if (Test-Path $np) {
        $t = [System.IO.File]::ReadAllText($np)
        if ($t -match 'com\.legacywearable\.gearoplugin/com\.samsung\.accessory\.goproviders') {
            Write-StubNote 'NotificationPermission NL FQCN already legacy'
        } elseif ($t -match 'com\.samsung\.android\.gearoplugin/com\.samsung\.accessory\.goproviders') {
            $t2 = $t.Replace(
                'com.samsung.android.gearoplugin/com.samsung.accessory.goproviders',
                'com.legacywearable.gearoplugin/com.samsung.accessory.goproviders')
            [System.IO.File]::WriteAllText($np, $t2, [System.Text.UTF8Encoding]::new($false))
            Write-StubNote 'NotificationPermission NL FQCN repaired'
        }
    }
    # Soft-fail lock-screen check (ACCESS_KEYGUARD_SECURE_STORAGE) - crashes Notifications open
    $nu = Join-Path $root 'smali_classes2\com\samsung\android\gearoplugin\activity\notification\util\NotificationUtil.smali'
    if (Test-Path $nu) {
        $lockBody = @'
.method public static isLockScreenDisabled(Landroid/content/Context;)Z
    .locals 3

    # Legacy dual-stack: LockPatternUtils needs ACCESS_KEYGUARD_SECURE_STORAGE (signature).
    # Soft-fail: treat lock screen as enabled so Notifications UI can open.
    sget-object p0, Lcom/samsung/android/gearoplugin/activity/notification/util/NotificationUtil;->TAG:Ljava/lang/String;

    const-string v0, "isLockScreenDisabled soft-false (legacy dual-stack; no KEYGUARD_SECURE_STORAGE)"

    invoke-static {p0, v0}, Lcom/samsung/android/gearoplugin/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    sget-object v0, Lcom/samsung/android/gearoplugin/activity/notification/util/NotificationUtil;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isLockScreenDisabled : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/gearoplugin/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method
'@
        # Only replace if method exists; Set-SmaliMethodBody needs exact trailing from original - use marker check
        $t = [System.IO.File]::ReadAllText($nu)
        if ($t -match 'isLockScreenDisabled soft-false') {
            Write-StubNote 'NotificationUtil.isLockScreenDisabled already soft-failed'
        } elseif ($t -match '\.method public static isLockScreenDisabled\(Landroid/content/Context;\)Z') {
            if (Set-SmaliMethodBody -Path $nu -MethodSig '.method public static isLockScreenDisabled(Landroid/content/Context;)Z' -NewBody $lockBody) {
                Write-StubNote 'NotificationUtil.isLockScreenDisabled soft-false (Notifications crash fix)'
            }
        }
    }
}

function Apply-AllSessionStubs {
    Write-Host '=== Apply session stubs / product polish ==='
    Apply-WearableStubs
    Apply-GearopluginStubs
    Apply-AccessoryStubs
    Apply-NotificationSoftFails
    # Alpha brand overlays (P0 assets + P1 EN body copy). Re-runnable; locales later.
    . (Join-Path $PSScriptRoot 'Apply-LegacyBrandP0.ps1')
    Apply-LegacyBrandAll
    # First-run runtime permission gate (sideload PackageInstaller cannot pm-grant)
    . (Join-Path $PSScriptRoot 'Apply-LwRuntimePerms.ps1')
    Apply-LwRuntimePerms
    # Reconnect split internal identifiers, reject old contacts workarounds, fix weather location
    & (Join-Path $PSScriptRoot 'Repair-LwIdentifiers.ps1')
    Write-Host '=== session stubs complete ==='
}

# Allow direct invocation
if ($MyInvocation.InvocationName -ne '.' -and $MyInvocation.Line -notmatch '^\s*\.') {
    . (Join-Path $PSScriptRoot '_common.ps1')
    Apply-AllSessionStubs
}