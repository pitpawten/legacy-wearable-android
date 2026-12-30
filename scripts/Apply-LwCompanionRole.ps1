# Makes the plugin's existing companion association prompts ask for the watch role,
# so approving the prompt also grants SMS sending and restricted-message access.
#   Apply-LwCompanionRole.ps1          compile the helper, apply changes, then verify
#   Apply-LwCompanionRole.ps1 -Check   verify only (run by 03-build-and-sign.ps1)

param([switch]$Check)

$ErrorActionPreference = 'Stop'
if (-not $Script:AndroidRoot) { . (Join-Path $PSScriptRoot '_common.ps1') }

$plug = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin'
$actDir = 'smali_classes2\com\samsung\android\gearoplugin\activity'
$rootFile = "$actDir\HMRootActivity.smali"
$tncFile = "$actDir\setupwizard\tnc\TncEndManager.smali"
$helper = 'Lcom/legacywearable/companion/LwCompanion;'
$helperDir = Join-Path $plug 'smali_classes4\com\legacywearable\companion'

$cdm = 'Landroid/companion'
$req = "$cdm/AssociationRequest;"
$bld = "$cdm/AssociationRequest`$Builder;"
$cb = "$cdm/CompanionDeviceManager`$Callback;"
$flt = "$cdm/DeviceFilter;"
$hnd = 'Landroid/os/Handler;'
$stockCall = "$cdm/CompanionDeviceManager;->associate($req$cb$hnd)V"
$newCall = "$helper->associate($cdm/CompanionDeviceManager;$req$cb$hnd$flt)V"
$addFilter = "$bld->addDeviceFilter($flt)$bld"

$permAnchor = '    <uses-permission android:name="android.permission.REQUEST_COMPANION_USE_DATA_IN_BACKGROUND"/>'
$perm = '    <uses-permission android:name="android.permission.REQUEST_COMPANION_PROFILE_WATCH"/>'
$rootSig = '.method private linkCompanionDeviceWithPackage(Ljava/lang/String;)V'
$tncSig = '.method private final linkCompanionDeviceWithPackage(Ljava/lang/String;I)V'

# Each patch: file, original text, replacement. Replacements are applied once.
# The stock request is still built. A spare register keeps its filter so the helper
# can build a second request with the watch profile.
$patches = @(
    @('AndroidManifest.xml', $permAnchor, "$permAnchor`n$perm"),
    @($rootFile, "$rootSig`n    .locals 3", "$rootSig`n    .locals 4"),
    @($rootFile, "    invoke-virtual {v2, p1}, $addFilter", "    move-object v3, p1`n`n    invoke-virtual {v2, p1}, $addFilter"),
    @($rootFile, "    invoke-virtual {v1, p1, v0, v2}, $stockCall", "    invoke-static {v1, p1, v0, v2, v3}, $newCall"),
    @($tncFile, "$tncSig`n    .locals 4", "$tncSig`n    .locals 5"),
    @($tncFile, "    invoke-virtual {v3, p1}, $addFilter", "    move-object v4, p1`n`n    invoke-virtual {v3, p1}, $addFilter"),
    @($tncFile, "    invoke-virtual {p2, p1, v0, v1}, $stockCall", "    invoke-static {p2, p1, v0, v1, v4}, $newCall")
)

function Read-Smali([string]$Rel) { [System.IO.File]::ReadAllText((Join-Path $plug $Rel)) }
function Norm([string]$s, [string]$nl) { $s.Replace("`r`n", "`n").Replace("`n", $nl) }

if (-not $Check) {
    $src = Join-Path $Script:AndroidRoot 'tools\lw-companion-helper\src\com\legacywearable\companion\LwCompanion.java'
    $jar = 'C:\Android\Sdk\platforms\android-36\android.jar'
    $tmp = Join-Path $env:TEMP 'lw-companion-build'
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
    Copy-Item "$tmp\smali\com\legacywearable\companion" $helperDir -Recurse
}

$missing = @()
$helperFile = Join-Path $helperDir 'LwCompanion.smali'
if (-not (Test-Path $helperFile) -or -not [System.IO.File]::ReadAllText($helperFile).Contains(".method public static associate($cdm/CompanionDeviceManager;$req$cb$hnd$flt)V")) {
    $missing += 'LwCompanion helper'
}
foreach ($p in $patches) {
    $text = Read-Smali $p[0]
    $nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
    $old = Norm $p[1] $nl
    $new = (Norm $p[2] $nl).TrimEnd()
    if ($text.Contains($new)) { continue }
    if ($Check) { $missing += "$($p[0]): $($new.Trim())"; continue }
    $at = $text.IndexOf($old)
    if ($at -lt 0 -or $text.IndexOf($old, $at + 1) -ge 0) { throw "patch site not unique in $($p[0]): $old" }
    $text = $text.Substring(0, $at) + $new + $text.Substring($at + $old.Length)
    [System.IO.File]::WriteAllText((Join-Path $plug $p[0]), $text, [System.Text.UTF8Encoding]::new($false))
}
if ($missing) { throw ("Companion-role patches missing. Run scripts\Apply-LwCompanionRole.ps1:`n  " + ($missing -join "`n  ")) }
Write-Host 'Companion-role check passed'
