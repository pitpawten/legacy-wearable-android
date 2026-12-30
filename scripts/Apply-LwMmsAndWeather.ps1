# 1. Sends text-only MMS requests from the watch as SMS when no MMS sender is usable,
#    and reports other MMS requests to the watch as failed.
# 2. Picks the default weather temperature unit from the phone's region.
#   Apply-LwMmsAndWeather.ps1          compile the helpers, apply changes, then verify
#   Apply-LwMmsAndWeather.ps1 -Check   verify only (run by 03-build-and-sign.ps1)

param([switch]$Check)

$ErrorActionPreference = 'Stop'
if (-not $Script:AndroidRoot) { . (Join-Path $PSScriptRoot '_common.ps1') }

$plug = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin'
$msgDir = 'smali_classes2\com\samsung\accessory\saproviders\samessage'
$msg = 'Lcom/samsung/accessory/saproviders/samessage'
$mgr = "$msg/sync/SASapServiceManager;"
$ctx = 'Landroid/content/Context;'
$str = 'Ljava/lang/String;'
$mmsSig = "handle($ctx$str)Z"
$mmsHelper = 'Lcom/legacywearable/mms/LwMmsFallback;'
$wxHelper = 'Lcom/legacywearable/weather/LwWeatherUnit;'
$helperRoot = Join-Path $plug 'smali_classes4\com\legacywearable'

$sendSig = ".method private sendMmsMessage($str)V`n    .locals 2"
$sendNew = @"
$sendSig

    # (lw-mms-fallback)
    iget-object v0, p0, $msg/sync/SAMessageProviderImpl;->mContext:$ctx

    invoke-static {v0, p1}, $mmsHelper->$mmsSig

    move-result v0

    if-eqz v0, :lw_stock_mms

    return-void

    :lw_stock_mms
"@

$parseSig = ".method private parseJsonDataAndSend($str)V"
$bridge = @"
# (lw-mms-fallback) Runs a converted MMS request through the stock SMS checks and sender.
.method public static lwSendSmsRequest($str)Z
    .locals 2

    invoke-static {}, $mgr->getInstance()$mgr

    move-result-object v0

    invoke-static {}, $msg/SAAccessoryConfig;->isSecDevice()Z

    move-result v1

    if-eqz v1, :lw_send

    iget-object v1, v0, $mgr->mContext:$ctx

    invoke-direct {v0, v1}, $mgr->isDpmAllowTextMessaging($ctx)Z

    move-result v1

    if-nez v1, :lw_send

    return v1

    :lw_send
    invoke-direct {v0, p0}, $mgr->parseJsonDataAndSend($str)V

    const/4 v1, 0x1

    return v1
.end method

$parseSig
"@

$wxOld = "invoke-static {}, Lcom/samsung/android/weather/common/base/utils/WeatherCscFeature;->getTemperatureUnit()I"
$wxNew = "# (lw-weather-unit)`n    invoke-static {}, $wxHelper->defaultUnit()I"

# Each patch: file, original text, replacement. Replacements are applied once.
$patches = @(
    @("$msgDir\sync\SAMessageProviderImpl.smali", $sendSig, $sendNew),
    @("$msgDir\sync\SASapServiceManager.smali", $parseSig, $bridge),
    @("$msgDir\transaction\SAMmsMessageSender.smali", '.method messageFailedToSend()V', '.method public messageFailedToSend()V'),
    @('smali_classes3\com\samsung\android\weather\common\base\utils\DeviceUtil.smali', $wxOld, $wxNew)
)

function Read-Smali([string]$Rel) { [System.IO.File]::ReadAllText((Join-Path $plug $Rel)) }
function Norm([string]$s, [string]$nl) { $s.Replace("`r`n", "`n").Replace("`n", $nl) }

if (-not $Check) {
    $jar = 'C:\Android\Sdk\platforms\android-36\android.jar'
    $tmp = Join-Path $env:TEMP 'lw-mms-weather-build'
    if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
    New-Item -ItemType Directory -Force "$tmp\classes", "$tmp\dex", "$tmp\stubs" | Out-Null

    # Compile-only stand-ins for plugin classes. They are not packaged.
    $pkg = 'com.samsung.accessory.saproviders.samessage'
    $c = 'android.content.Context'
    $stubs = [ordered]@{
        'SAAccessoryConfig' = 'public static boolean isSecDevice(){return false;} public static boolean isOverPeaceDevice(){return false;} public static boolean getEnableSupportGroupMMS(){return false;}'
        'sync.SASapServiceManager' = 'public static boolean lwSendSmsRequest(String s){return false;}'
        'transaction.SAMmsMessageSender' = "public SAMmsMessageSender(String s){} public void initData($c c){} public void messageFailedToSend(){}"
        'utils.SAMessageDefaultChecker' = "public static SAMessageDefaultChecker getInstance($c c){return null;} public boolean isPreloadAndroidMessageDefault(){return false;} public String getDefaultSmsPackage(){return null;} public boolean isSamsungMessageDefault(String s){return false;}"
        'utils.SAMessagePermissionCheck' = 'public static boolean hasExternalMessagingApiPermissionCheck(){return false;} public static boolean hasSMSReadPermissionCheck(){return false;}'
    }
    $sources = @(
        (Join-Path $Script:AndroidRoot 'tools\lw-mms-helper\src\com\legacywearable\mms\LwMmsFallback.java'),
        (Join-Path $Script:AndroidRoot 'tools\lw-weather-helper\src\com\legacywearable\weather\LwWeatherUnit.java')
    )
    foreach ($k in $stubs.Keys) {
        $full = "$pkg.$k"
        $i = $full.LastIndexOf('.')
        $name = $full.Substring($i + 1)
        $file = "$tmp\stubs\$name.java"
        [System.IO.File]::WriteAllText($file, "package $($full.Substring(0, $i)); public class $name { $($stubs[$k]) }")
        $sources += $file
    }

    & javac --release 8 -nowarn -encoding UTF-8 -classpath $jar -d "$tmp\classes" @sources
    if ($LASTEXITCODE) { throw 'javac failed' }
    $classes = @(Get-ChildItem "$tmp\classes\com\legacywearable" -Recurse -Filter *.class | ForEach-Object FullName)
    & 'C:\Android\Sdk\build-tools\36.0.0\d8.bat' --min-api 26 --lib $jar --classpath "$tmp\classes" --output "$tmp\dex" @classes
    if ($LASTEXITCODE) { throw 'd8 failed' }
    & java -jar (Join-Path $Script:AndroidRoot 'bin\baksmali.jar') disassemble --output "$tmp\smali" "$tmp\dex\classes.dex"
    if ($LASTEXITCODE) { throw 'baksmali failed' }
    foreach ($h in 'mms', 'weather') {
        $dst = Join-Path $helperRoot $h
        if (Test-Path $dst) { Remove-Item $dst -Recurse -Force }
        Copy-Item "$tmp\smali\com\legacywearable\$h" $dst -Recurse
    }
}

$missing = @()
foreach ($p in $patches) {
    $text = Read-Smali $p[0]
    $nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
    $old = Norm $p[1] $nl
    $new = (Norm $p[2] $nl).TrimEnd()
    if ($text.Contains($new)) { continue }
    if ($Check) { $missing += "$($p[0]): $($old.Trim())"; continue }
    $at = $text.IndexOf($old)
    if ($at -lt 0 -or $text.IndexOf($old, $at + 1) -ge 0) { throw "patch site not unique in $($p[0]): $old" }
    $text = $text.Substring(0, $at) + $new + $text.Substring($at + $old.Length)
    [System.IO.File]::WriteAllText((Join-Path $plug $p[0]), $text, [System.Text.UTF8Encoding]::new($false))
}

foreach ($h in @(@('mms\LwMmsFallback.smali', $mmsSig), @('weather\LwWeatherUnit.smali', 'defaultUnit()I'))) {
    $file = Join-Path $helperRoot $h[0]
    if (-not (Test-Path $file) -or -not [System.IO.File]::ReadAllText($file).Contains(".method public static $($h[1])")) {
        $missing += $h[0]; continue
    }
    # Every plugin method the helper calls must exist, be public, and match static/instance.
    foreach ($m in [regex]::Matches([System.IO.File]::ReadAllText($file), "invoke-(\w+)(?:/range)? \{[^}]*\}, $msg/([\w/]+);->(\S+)")) {
        $target = Read-Smali ("$msgDir\" + $m.Groups[2].Value.Replace('/', '\') + '.smali')
        $sig = [regex]::Escape($m.Groups[3].Value)
        $decl = [regex]::Match($target, "(?m)^\.method ([^\r\n]*?) ?$sig\r?$")
        $mods = " $($decl.Groups[1].Value) "
        $wantStatic = $m.Groups[1].Value -eq 'static'
        if (-not $decl.Success -or $mods -notmatch ' public ' -or (($mods -match ' static ') -ne $wantStatic)) {
            $missing += "plugin method $($m.Value)"
        }
    }
}
if ($missing) { throw ("MMS/weather patches missing. Run scripts\Apply-LwMmsAndWeather.ps1:`n  " + ($missing -join "`n  ")) }
Write-Host 'MMS fallback and weather unit check passed'
