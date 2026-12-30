# Dual-stack patch: keep Java/smali class packages; change app ID + authorities + cross-package strings.
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '_common.ps1')
Initialize-LegacyToolEnv

$apps = @(
    @{ Name = 'wearable';    Old = 'com.samsung.android.app.watchmanager'; New = 'com.legacywearable.watchmanager'; Label = 'Legacy Wearable' }
    @{ Name = 'gearoplugin'; Old = 'com.samsung.android.gearoplugin';      New = 'com.legacywearable.gearoplugin';  Label = $null }
    @{ Name = 'accessory';   Old = 'com.samsung.accessory';               New = 'com.legacywearable.accessory';    Label = $null }
)

$originals = Join-Path $AndroidRoot 'originals'
$decompiled = Join-Path $AndroidRoot 'decompiled'
New-Item -ItemType Directory -Force -Path $decompiled | Out-Null

function Protect-LongerAccessoryPackages([string]$Text) {
    $shields = @(
        'com.samsung.accessory.wmanager','com.samsung.accessory.fridaymgr','com.samsung.accessory.atticmgr',
        'com.samsung.accessory.berrymgr','com.samsung.accessory.popcornmgr','com.samsung.accessory.neobeanmgr',
        'com.samsung.accessory.triathlonmgr','com.samsung.accessory.beansmgr','com.samsung.accessory.pearlmgr',
        'com.samsung.accessory.zenithmgr','com.samsung.accessory.utils','com.samsung.accessory.api','com.samsung.accessory.samlugin',
        # Keep Java FQCNs under com.samsung.accessory.* (classes stay on Old package; only app id becomes legacy)
        'com.samsung.accessory.goproviders','com.samsung.accessory.saproviders',
        'com.samsung.accessory.sawebproxy','com.samsung.accessory.safiletransfer',
        'com.samsung.accessory.services','com.samsung.accessory.platform','com.samsung.accessory.server',
        'com.samsung.accessory.session','com.samsung.accessory.discovery','com.samsung.accessory.receivers',
        'com.samsung.accessory.sawebproxy.service'
    )
    $map = @{}; $i = 0
    foreach ($s in $shields) {
        $token = "___SHIELD_ACC_${i}___"
        $map[$token] = $s
        $Text = $Text.Replace($s, $token)
        $i++
    }
    return @{ Text = $Text; Map = $map }
}
function Restore-Shields([string]$Text, [hashtable]$Map) {
    foreach ($k in $Map.Keys) { $Text = $Text.Replace($k, $Map[$k]) }
    return $Text
}
function Convert-PackageIdStrings([string]$Text) {
    $prot = Protect-LongerAccessoryPackages $Text
    $t = $prot.Text
    $t = $t.Replace('com.samsung.android.app.watchmanager', 'com.legacywearable.watchmanager')
    $t = $t.Replace('com.samsung.android.gearoplugin', 'com.legacywearable.gearoplugin')
    $t = $t.Replace('com.samsung.accessory', 'com.legacywearable.accessory')
    return (Restore-Shields $t $prot.Map)
}

function Remove-SharedUserId([string]$ManifestPath) {
    $raw = [System.IO.File]::ReadAllText($ManifestPath)
    $updated = [regex]::Replace($raw, '\s+android:sharedUserId="[^"]*"', '')
    if ($updated -ne $raw) {
        [System.IO.File]::WriteAllText($ManifestPath, $updated)
        Write-Host "  stripped sharedUserId"
    } else { Write-Host "  no sharedUserId" }
}

function Expand-RelativeComponentNames([string]$ManifestPath, [string]$OldPackage) {
    $raw = [System.IO.File]::ReadAllText($ManifestPath)
    # android:name=".Foo" or android:name=".pkg.Foo" -> FQCN under OLD java package
    $updated = [regex]::Replace($raw, 'android:name="(\.[^"]+)"', {
        param($m)
        'android:name="' + $OldPackage + $m.Groups[1].Value + '"'
    })
    # Also targetActivity / relative-only attrs commonly used
    $updated = [regex]::Replace($updated, 'android:targetActivity="(\.[^"]+)"', {
        param($m)
        'android:targetActivity="' + $OldPackage + $m.Groups[1].Value + '"'
    })
    [System.IO.File]::WriteAllText($ManifestPath, $updated)
    Write-Host "  expanded relative component names to $OldPackage.*"
}

function Set-LauncherLabel([string]$ManifestPath, [string]$Label) {
    if ([string]::IsNullOrWhiteSpace($Label)) { return }
    $raw = [System.IO.File]::ReadAllText($ManifestPath)
    if ($raw -match '<application\b[^>]*android:label="[^"]*"') {
        $updated = [regex]::Replace($raw, '(<application\b[^>]*android:label=")[^"]*(")', "`${1}$Label`${2}", 1)
    } elseif ($raw -match '<application\b') {
        $updated = [regex]::Replace($raw, '(<application\b)', "`${1} android:label=`"$Label`"", 1)
    } else { return }
    [System.IO.File]::WriteAllText($ManifestPath, $updated)
    Write-Host "  label -> $Label"
}

function Update-ManifestAuthoritiesAndPermissions([string]$ManifestPath) {
    # Rewrite package-id style strings in manifest only (authorities, permissions, package=)
    $raw = [System.IO.File]::ReadAllText($ManifestPath)
    $updated = Convert-PackageIdStrings $raw
    [System.IO.File]::WriteAllText($ManifestPath, $updated)
}

function Patch-SmaliPackageStrings([string]$RootDir) {
    # Rewrite package-id string literals in:
    #   - const-string / const-string/jumbo
    #   - .field ... = "com.samsung...." static initializers (missed by const-string-only)
    # Do NOT touch L-type descriptors.
    $files = Get-ChildItem -LiteralPath $RootDir -Recurse -Filter *.smali -File
    foreach ($f in $files) {
        $text = [System.IO.File]::ReadAllText($f.FullName)
        $lines = $text -split "`n", -1
        $changed = $false
        for ($i = 0; $i -lt $lines.Count; $i++) {
            $line = $lines[$i]
            if ($line -match '^\s*const-string' -or $line -match '^\s*\.field .*=\s*"com\.(samsung|legacywearable)') {
                $newLine = Convert-PackageIdStrings $line
                if ($newLine -ne $line) { $lines[$i] = $newLine; $changed = $true }
            }
        }
        if ($changed) {
            [System.IO.File]::WriteAllText($f.FullName, ($lines -join "`n"), [System.Text.UTF8Encoding]::new($false))
        }
    }
}

function Patch-XmlResourceStrings([string]$RootDir) {
    $files = Get-ChildItem -LiteralPath $RootDir -Recurse -Include *.xml -File | Where-Object {
        $_.FullName -notmatch '\\original\\' -and $_.Name -ne 'AndroidManifest.xml'
    }
    foreach ($f in $files) {
        $bytes = [System.IO.File]::ReadAllBytes($f.FullName)
        if ($bytes -contains 0) { continue }
        $text = [System.Text.Encoding]::UTF8.GetString($bytes)
        $newText = Convert-PackageIdStrings $text
        if ($newText -ne $text) {
            [System.IO.File]::WriteAllText($f.FullName, $newText, [System.Text.UTF8Encoding]::new($false))
        }
    }
}

foreach ($app in $apps) {
    $apk = Join-Path $originals ($app.Name + '.apk')
    if (-not (Test-Path $apk)) { throw "Missing $apk" }
    $out = Join-Path $decompiled $app.Name
    Write-Host "=== decompile $($app.Name) ==="
    if (Test-Path $out) { Remove-Item $out -Recurse -Force }
    Invoke-Tool -File $ApktoolBat -Arguments @('d', $apk, '-o', $out, '-f')

    $manifest = Join-Path $out 'AndroidManifest.xml'
    Remove-SharedUserId $manifest
    Expand-RelativeComponentNames $manifest $app.Old

    # Use apktool renameManifestPackage (app ID) — keep java classes on Old package
    $yml = Join-Path $out 'apktool.yml'
    $y = [System.IO.File]::ReadAllText($yml)
    if ($y -match 'renameManifestPackage:') {
        $y = [regex]::Replace($y, 'renameManifestPackage:\s*.*', "renameManifestPackage: $($app.New)")
    } else {
        $y = $y.TrimEnd() + "`r`nrenameManifestPackage: $($app.New)`r`n"
    }
    [System.IO.File]::WriteAllText($yml, $y)
    Write-Host "  renameManifestPackage: $($app.New)"

    # Manifest package= attribute: set to NEW app id for clarity; components are FQCN old
    $man = [System.IO.File]::ReadAllText($manifest)
    $man = [regex]::Replace($man, 'package="[^"]+"', "package=`"$($app.New)`"", 1)
    [System.IO.File]::WriteAllText($manifest, $man)

    Update-ManifestAuthoritiesAndPermissions $manifest
    # Re-expand in case authority rewrite touched class names incorrectly — restore FQCN old for android:name that got legacy-prefixed wrongly
    # If Convert turned com.samsung... class FQCNs into legacy, fix class names back for android:name / targetActivity
    $man = [System.IO.File]::ReadAllText($manifest)
    $man = $man.Replace("android:name=`"$($app.New).", "android:name=`"$($app.Old).")
    $man = $man.Replace("android:targetActivity=`"$($app.New).", "android:targetActivity=`"$($app.Old).")
    # Cross-app: wearable may reference gearoplugin classes rarely in name= — leave package id strings as legacy for authorities
    [System.IO.File]::WriteAllText($manifest, $man)

    Set-LauncherLabel $manifest $app.Label
    Write-Host "  patching smali const-string package ids..."
    Patch-SmaliPackageStrings $out
    Write-Host "  skip XML resource class rewrites (keep Java FQCNs in layouts)"

    # Final sharedUserId strip
    Remove-SharedUserId $manifest
    Write-Host "=== done $($app.Name) ==="
}

# Bake session stubs / product polish into every fresh decompile so reinstalls stay repeatable.
. (Join-Path $PSScriptRoot '_session-stubs.ps1')
Apply-AllSessionStubs

Write-Host "02-decompile-and-patch complete."