# Apply Legacy Wearable branding overlays (alpha).
# P0 = icons / wordmarks / About + core names. P1 = EN body-copy sweep.
# Idempotent. Source assets: assets/brand/
# Does not change package IDs. Non-EN locales left for a later pass.

. (Join-Path $PSScriptRoot '_common.ps1')

function Write-BrandNote([string]$Message) {
    Write-Host "  [brand] $Message"
}

function Copy-BrandAsset {
    param(
        [Parameter(Mandatory = $true)][string]$SourceName,
        [Parameter(Mandatory = $true)][string]$DestPath
    )
    $src = Join-Path $Script:AndroidRoot "assets\brand\$SourceName"
    if (-not (Test-Path -LiteralPath $src)) {
        throw "Brand asset missing: $src"
    }
    $dir = Split-Path -Parent $DestPath
    if (-not (Test-Path -LiteralPath $dir)) {
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
    }
    Copy-Item -LiteralPath $src -Destination $DestPath -Force
}

function Set-XmlStringValue {
    param(
        [Parameter(Mandatory = $true)][string]$StringsPath,
        [Parameter(Mandatory = $true)][string]$Name,
        [Parameter(Mandatory = $true)][string]$Value
    )
    if (-not (Test-Path -LiteralPath $StringsPath)) { return $false }
    $raw = [System.IO.File]::ReadAllText($StringsPath)
    $pattern = "(<string name=`"$([regex]::Escape($Name))`">)(.*?)(</string>)"
    if ($raw -notmatch $pattern) { return $false }
    $updated = [regex]::Replace($raw, $pattern, "`${1}$Value`${3}", 1)
    if ($updated -eq $raw) { return $false }
    [System.IO.File]::WriteAllText($StringsPath, $updated, [System.Text.UTF8Encoding]::new($false))
    return $true
}

function Ensure-XmlString {
    param(
        [Parameter(Mandatory = $true)][string]$StringsPath,
        [Parameter(Mandatory = $true)][string]$Name,
        [Parameter(Mandatory = $true)][string]$Value
    )
    if (-not (Test-Path -LiteralPath $StringsPath)) { return }
    $raw = [System.IO.File]::ReadAllText($StringsPath)
    if ($raw -match "name=`"$([regex]::Escape($Name))`"") {
        [void](Set-XmlStringValue -StringsPath $StringsPath -Name $Name -Value $Value)
        return
    }
    $updated = $raw.Replace('</resources>', "    <string name=`"$Name`">$Value</string>`r`n</resources>")
    [System.IO.File]::WriteAllText($StringsPath, $updated, [System.Text.UTF8Encoding]::new($false))
}

function Apply-LegacyBrandP0 {
    Write-Host '=== Apply Legacy brand P0 ==='
    $assets = Join-Path $Script:AndroidRoot 'assets\brand'
    if (-not (Test-Path -LiteralPath $assets)) {
        throw "Brand assets folder missing: $assets"
    }

    $wear = Join-Path $Script:AndroidRoot 'decompiled\wearable'
    $plug = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin'

    # --- wearable launcher / welcome ---
    Copy-BrandAsset 'ic_launcher_xxhdpi.png' (Join-Path $wear 'res\mipmap-xxhdpi\ic_launcher.png')
    Copy-BrandAsset 'ic_launcher_foreground.png' (Join-Path $wear 'res\drawable-xxhdpi\galaxy_wearable_foreground.png')
    Copy-BrandAsset 'ic_launcher_xxxhdpi.png' (Join-Path $wear 'res\drawable-xxhdpi\galaxy_wearable.png')
    # solid black background plate
    Add-Type -AssemblyName System.Drawing
    $bgPath = Join-Path $wear 'res\drawable-xxhdpi\galaxy_wearable_background.png'
    $bg = New-Object System.Drawing.Bitmap 432, 432
    $g = [System.Drawing.Graphics]::FromImage($bg)
    $g.Clear([System.Drawing.Color]::Black)
    $bg.Save($bgPath, [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose(); $bg.Dispose()
    Copy-BrandAsset 'gear_welcome_logo.png' (Join-Path $wear 'res\drawable-xxhdpi\gear_welcome_logo.png')
    Copy-BrandAsset 'gear_welcome_logo.png' (Join-Path $wear 'res\drawable-night-xxhdpi\gear_welcome_logo.png')
    Write-BrandNote 'wearable launcher + welcome logos'

    # --- gearoplugin launcher mipmaps ---
    $dens = @{
        'mdpi'    = 'ic_launcher_mdpi.png'
        'hdpi'    = 'ic_launcher_hdpi.png'
        'xhdpi'   = 'ic_launcher_xhdpi.png'
        'xxhdpi'  = 'ic_launcher_xxhdpi.png'
        'xxxhdpi' = 'ic_launcher_xxxhdpi.png'
    }
    foreach ($d in $dens.Keys) {
        $srcName = $dens[$d]
        Copy-BrandAsset $srcName (Join-Path $plug "res\mipmap-$d\ic_launcher.png")
        Copy-BrandAsset $srcName (Join-Path $plug "res\mipmap-$d\ic_launcher_round.png")
    }
    Copy-BrandAsset 'gm_ab_logo_wearable.png' (Join-Path $plug 'res\drawable-xhdpi\gm_ab_logo_wearable.png')
    Copy-BrandAsset 'gm_settings_about_app_icon.png' (Join-Path $plug 'res\drawable\gm_settings_about_app_icon.png')
    Copy-BrandAsset 'gm_settings_about_app_icon.png' (Join-Path $plug 'res\drawable-xhdpi\gm_settings_about_app_icon.png')
    Copy-BrandAsset 'gm_settings_about_app_icon.png' (Join-Path $plug 'res\drawable-xxhdpi\gm_settings_about_app_icon.png')

    # adaptive icon: black bg + PNG foreground (leaves vector files unused but harmless)
    $bgVec = Join-Path $plug 'res\drawable\ic_launcher_background.xml'
    if (Test-Path -LiteralPath $bgVec) {
        $vec = [System.IO.File]::ReadAllText($bgVec)
        $vec2 = $vec -replace 'android:fillColor="#ff26a69a"', 'android:fillColor="#ff000000"'
        if ($vec2 -ne $vec) {
            [System.IO.File]::WriteAllText($bgVec, $vec2, [System.Text.UTF8Encoding]::new($false))
            Write-BrandNote 'gearoplugin adaptive bg -> black'
        }
    }
    Copy-BrandAsset 'ic_launcher_foreground.png' (Join-Path $plug 'res\drawable-xxhdpi\lw_launcher_fg.png')
    foreach ($adaptive in @(
            (Join-Path $plug 'res\mipmap-anydpi-v26\ic_launcher.xml'),
            (Join-Path $plug 'res\mipmap-anydpi-v26\ic_launcher_round.xml')
        )) {
        if (-not (Test-Path -LiteralPath $adaptive)) { continue }
        $ax = @"
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon
  xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@drawable/ic_launcher_background" />
    <foreground android:drawable="@drawable/lw_launcher_fg" />
</adaptive-icon>
"@
        [System.IO.File]::WriteAllText($adaptive, $ax.Trim() + "`r`n", [System.Text.UTF8Encoding]::new($false))
    }
    Write-BrandNote 'gearoplugin launcher icons'

    # --- P0 EN strings (default values/) ---
    $plugStrings = Join-Path $plug 'res\values\strings.xml'
    $p0 = @{
        'samsung_gear'                     = 'Legacy Wearable'
        'settings_about_galaxy_wearable'   = 'About Legacy Wearable'
        'application_name_noti'            = 'Legacy Wearable'
        'noti_service_name'                = 'Legacy Wearable'
        'notification_public_content_title'= 'Legacy Wearable'
        'gearmanager_app_name'             = 'Legacy Wearable'
        'appmanager_plugin_name'           = 'Legacy Wearable'
    }
    $hits = 0
    foreach ($k in $p0.Keys) {
        if (Set-XmlStringValue -StringsPath $plugStrings -Name $k -Value $p0[$k]) { $hits++ }
    }
    $disclaimer = 'Legacy Wearable is an unofficial derivative of Samsung Galaxy Wearable / Gear Manager, provided as-is for personal and entertainment use. It is not affiliated with, endorsed by, or supported by Samsung. Use at your own risk; no warranty is provided.'
    Ensure-XmlString -StringsPath $plugStrings -Name 'lw_derivative_disclaimer' -Value $disclaimer
    Write-BrandNote "gearoplugin P0 strings updated ($hits) + disclaimer"

    # Alpha ship: non-debuggable. Flip back to true locally when you need run-as for BnR scavenge.
    $plugManifest = Join-Path $plug 'AndroidManifest.xml'
    if (Test-Path -LiteralPath $plugManifest) {
        $pm = [System.IO.File]::ReadAllText($plugManifest)
        if ($pm -match 'android:debuggable="true"') {
            $pm2 = $pm.Replace('android:debuggable="true"', 'android:debuggable="false"')
            [System.IO.File]::WriteAllText($plugManifest, $pm2, [System.Text.UTF8Encoding]::new($false))
            Write-BrandNote 'gearoplugin debuggable -> false (alpha ship)'
        }
    }

    # About layout: inject disclaimer above Permissions button (no new id — keeps public.xml free)
    $about = Join-Path $plug 'res\layout\activity_about_samsung_gear.xml'
    if (Test-Path -LiteralPath $about) {
        $lay = [System.IO.File]::ReadAllText($about)
        if ($lay -notmatch 'lw_derivative_disclaimer') {
            $marker = '<Button android:textSize="15.0sp" android:textStyle="bold" android:textColor="#fffafafa" android:layout_gravity="center_horizontal" android:id="@id/btn_permission"'
            $tv = '            <TextView android:textSize="12.0sp" android:textColor="#ff979797" android:layout_gravity="center_horizontal" android:layout_width="fill_parent" android:layout_height="wrap_content" android:layout_marginLeft="24.0dip" android:layout_marginRight="24.0dip" android:layout_marginBottom="20.0dip" android:text="@string/lw_derivative_disclaimer" android:lineSpacingExtra="3.0sp" android:fontFamily="sec-roboto-regular" />' + "`r`n"
            $idx = $lay.IndexOf($marker)
            if ($idx -ge 0) {
                $lay2 = $lay.Insert($idx, $tv)
                [System.IO.File]::WriteAllText($about, $lay2, [System.Text.UTF8Encoding]::new($false))
                Write-BrandNote 'About layout + derivative disclaimer'
            } else {
                Write-BrandNote 'WARN: btn_permission not found; disclaimer string only'
            }
        } else {
            Write-BrandNote 'About disclaimer already present'
        }
    }

    Write-Host '=== brand P0 complete ==='
}

function Update-EnBrandStringsInFile {
    param([Parameter(Mandatory = $true)][string]$StringsPath)

    if (-not (Test-Path -LiteralPath $StringsPath)) { return 0 }
    $raw = [System.IO.File]::ReadAllText($StringsPath)
    $hits = 0
    $sb = New-Object System.Text.StringBuilder
    $pattern = '(?s)(<string\s+name="([^"]+)"[^>]*>)(.*?)(</string>)'
    $regex = New-Object System.Text.RegularExpressions.Regex($pattern)
    $last = 0
    foreach ($m in $regex.Matches($raw)) {
        [void]$sb.Append($raw.Substring($last, $m.Index - $last))
        $name = $m.Groups[2].Value
        $inner = $m.Groups[3].Value
        $newInner = $inner
        # Keep original product names inside the legal disclaimer.
        if ($name -ne 'lw_derivative_disclaimer') {
            if ($newInner.Contains('Galaxy Wearable')) {
                $newInner = $newInner.Replace('Galaxy Wearable', 'Legacy Wearable')
            }
            if ($newInner.Contains('OPEN SAMSUNG GEAR APP')) {
                $newInner = $newInner.Replace('OPEN SAMSUNG GEAR APP', 'OPEN LEGACY WEARABLE')
            }
            if ($newInner.Contains('Samsung Gear app')) {
                $newInner = $newInner.Replace('Samsung Gear app', 'Legacy Wearable app')
            }
        }
        if ($newInner -ne $inner) { $hits++ }
        [void]$sb.Append($m.Groups[1].Value)
        [void]$sb.Append($newInner)
        [void]$sb.Append($m.Groups[4].Value)
        $last = $m.Index + $m.Length
    }
    [void]$sb.Append($raw.Substring($last))
    if ($hits -gt 0) {
        [System.IO.File]::WriteAllText($StringsPath, $sb.ToString(), [System.Text.UTF8Encoding]::new($false))
    }
    return $hits
}

function Apply-LegacyBrandP1 {
    Write-Host '=== Apply Legacy brand P1 (EN body copy) ==='
    $wearStrings = Join-Path $Script:AndroidRoot 'decompiled\wearable\res\values\strings.xml'
    $plugStrings = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\res\values\strings.xml'

    $w = Update-EnBrandStringsInFile -StringsPath $wearStrings
    $p = Update-EnBrandStringsInFile -StringsPath $plugStrings
    Write-BrandNote "wearable values/ strings touched: $w"
    Write-BrandNote "gearoplugin values/ strings touched: $p"

    # values-en* currently have no Galaxy Wearable overrides; scan anyway so a future
    # locale dump does not silently reintroduce stock names.
    $extra = 0
    foreach ($app in @('wearable', 'gearoplugin')) {
        $res = Join-Path $Script:AndroidRoot "decompiled\$app\res"
        Get-ChildItem -LiteralPath $res -Directory -Filter 'values-en*' -ErrorAction SilentlyContinue | ForEach-Object {
            $sf = Join-Path $_.FullName 'strings.xml'
            if (Test-Path -LiteralPath $sf) {
                $extra += Update-EnBrandStringsInFile -StringsPath $sf
            }
        }
    }
    if ($extra -gt 0) {
        Write-BrandNote "values-en* extra touches: $extra"
    }

    Write-Host '=== brand P1 complete ==='
}

function Set-ManifestLabel {
    param([string]$ManifestPath, [string]$ElementPattern, [string]$Label)
    $raw = [System.IO.File]::ReadAllText($ManifestPath)
    $m = [regex]::Match($raw, $ElementPattern)
    if (-not $m.Success -or $m.Value -notmatch 'android:label="[^"]*"') {
        throw "Label target not found in ${ManifestPath}: $ElementPattern"
    }
    $el = [regex]::Replace($m.Value, 'android:label="[^"]*"', "android:label=`"$Label`"")
    if ($el -ne $m.Value) {
        [System.IO.File]::WriteAllText($ManifestPath, $raw.Replace($m.Value, $el), [System.Text.UTF8Encoding]::new($false))
    }
}

# Distinct system names (Settings > Apps, install prompts) in every locale.
# In-app titles such as About keep using the "Legacy Wearable" strings.
function Apply-LegacyComponentLabels {
    $plug = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin\AndroidManifest.xml'
    $acc = Join-Path $Script:AndroidRoot 'decompiled\accessory\AndroidManifest.xml'
    Set-ManifestLabel $plug '<application\b[^>]*>' 'Legacy Plugin'
    Set-ManifestLabel $plug '<service\b[^>]*eventhandler\.NotificationListener"[^>]*>' 'Legacy Plugin'
    Set-ManifestLabel $acc '<application\b[^>]*>' 'Legacy Accessory'
    Set-ManifestLabel $acc '<activity\b[^>]*SAMainActivity"[^>]*>' 'Legacy Accessory'
    Write-BrandNote 'system labels: Legacy Plugin / Legacy Accessory'
}

function Apply-LegacyBrandAll {
    Apply-LegacyBrandP0
    Apply-LegacyBrandP1
    Apply-LegacyComponentLabels
}

if ($MyInvocation.InvocationName -ne '.' -and $MyInvocation.Line -notmatch '^\s*\.') {
    Apply-LegacyBrandAll
}
