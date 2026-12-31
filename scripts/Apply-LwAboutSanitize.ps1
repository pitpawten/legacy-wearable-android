# About screen: hide stock per-component update rows (Manager owns updates); disable runtime update checks.
#   Apply-LwAboutSanitize.ps1          apply + verify
#   Apply-LwAboutSanitize.ps1 -Check   verify only (03-build-and-sign.ps1)

param([switch]$Check)

$ErrorActionPreference = 'Stop'
if (-not $Script:AndroidRoot) { . (Join-Path $PSScriptRoot '_common.ps1') }

$plug = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin'
$layout = Join-Path $plug 'res\layout\activity_about_samsung_gear.xml'
$about = 'smali_classes2\com\samsung\android\gearoplugin\activity\setting\HMAboutSamsungGear.smali'

$goneIds = @('uhm_view', 'uhm_divider', 'plugin_view', 'plugin_divider', 'sap_view', 'latest_version_layout')
$onStartAnchor = @'
    invoke-super {p0}, Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;->onStart()V

    .line 341
'@
$onStartNew = @'
    invoke-super {p0}, Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;->onStart()V

    # (lw-about) Suite updates are via Legacy Wearable Manager only.
    return-void

    .line 341
'@

function Read-Text([string]$Path) { [System.IO.File]::ReadAllText($Path) }
function Norm([string]$s, [string]$nl) { $s.Replace("`r`n", "`n").Replace("`n", $nl) }

$missing = @()

if (Test-Path $layout) {
    $lx = Read-Text $layout
    $nl = if ($lx.Contains("`r`n")) { "`r`n" } else { "`n" }
    $lx2 = $lx
    foreach ($id in $goneIds) {
        if ($lx2 -match "@id/$id`"[^`>]*visibility=`"gone`"") { continue }
        $lx2 = [regex]::Replace(
            $lx2,
            "(android:id=`"@id/$id`")",
            '$1 android:visibility="gone"',
            1
        )
    }
    if ($Check) {
        foreach ($id in $goneIds) {
            if ($lx2 -notmatch "@id/$id`"[^`>]*visibility=`"gone`"") {
                $missing += "layout: $id not gone"
            }
        }
    } elseif ($lx2 -ne $lx) {
        [System.IO.File]::WriteAllText($layout, $lx2, [System.Text.UTF8Encoding]::new($false))
    }
} else {
    $missing += 'activity_about_samsung_gear.xml missing'
}

$aboutPath = Join-Path $plug $about
if (Test-Path $aboutPath) {
    $sm = Read-Text $aboutPath
    $nl = if ($sm.Contains("`r`n")) { "`r`n" } else { "`n" }
    $old = Norm $onStartAnchor $nl
    $new = Norm $onStartNew $nl
    if ($sm.Contains($new.TrimEnd())) {
        # ok
    } elseif ($Check) {
        $missing += 'HMAboutSamsungGear.onStart early return'
    } else {
        if (-not $sm.Contains($old)) { throw 'onStart anchor not found in HMAboutSamsungGear.smali' }
        $sm = $sm.Replace($old, $new)
        [System.IO.File]::WriteAllText($aboutPath, $sm, [System.Text.UTF8Encoding]::new($false))
    }
} else {
    $missing += 'HMAboutSamsungGear.smali missing'
}

$strings = Join-Path $plug 'res\values\strings.xml'
if (Test-Path $strings) {
    $sx = Read-Text $strings
    $pairs = @{
        'appmanager_plugin_name' = 'Legacy Plugin'
        'sap_app_name'           = 'Legacy Accessory'
    }
    $sx2 = $sx
    foreach ($k in $pairs.Keys) {
        $sx2 = [regex]::Replace($sx2, "(<string name=`"$k`">)[^<]*(</string>)", "`${1}$($pairs[$k])`${2}")
    }
    if (-not $Check -and $sx2 -ne $sx) {
        [System.IO.File]::WriteAllText($strings, $sx2, [System.Text.UTF8Encoding]::new($false))
    }
    if ($Check) {
        if ($sx2 -notmatch '<string name="appmanager_plugin_name">Legacy Plugin</string>') {
            $missing += 'strings: appmanager_plugin_name'
        }
    }
}

if ($missing) { throw ("About sanitize missing. Run scripts\Apply-LwAboutSanitize.ps1:`n  " + ($missing -join "`n  ")) }
Write-Host 'About sanitize check passed'