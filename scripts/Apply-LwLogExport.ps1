# About screen: programmatic "Export logs" button (LongLife dumpstate + file logs + filtered logcat).
#   Apply-LwLogExport.ps1          compile the helper, apply changes, then verify
#   Apply-LwLogExport.ps1 -Check   verify only (run by 03-build-and-sign.ps1)

param([switch]$Check)

$ErrorActionPreference = 'Stop'
if (-not $Script:AndroidRoot) { . (Join-Path $PSScriptRoot '_common.ps1') }

$plug = Join-Path $Script:AndroidRoot 'decompiled\gearoplugin'
$about = 'smali_classes2\com\samsung\android\gearoplugin\activity\setting\HMAboutSamsungGear.smali'
$helper = 'Lcom/legacywearable/logexport/LwLogExport;'
$helperDir = Join-Path $plug 'smali_classes4\com\legacywearable\logexport'

$attachCall = "    invoke-static {p0, p1}, $helper->attachAboutButton(Landroidx/fragment/app/Fragment;Landroid/view/View;)V`n`n    return-object p1"
$attachAnchor = "    return-object p1"
$saftHandler = 'smali_classes3\com\samsung\android\sdk\accessoryfiletransfer\SAFileTransfer$BackgroundExceptionHandler$1.smali'
$saftThrow = @'
    .line 278
    new-instance v0, Ljava/lang/RuntimeException;

    iget-object v1, p0, Lcom/samsung/android/sdk/accessoryfiletransfer/SAFileTransfer$BackgroundExceptionHandler$1;->val$ex:Ljava/lang/Throwable;

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
'@
$saftNoThrow = @'
    # (lw-log-export) Log only; stock rethrows on main and kills the plugin.
    return-void
'@

function Read-Smali([string]$Rel) { [System.IO.File]::ReadAllText((Join-Path $plug $Rel)) }
function Norm([string]$s, [string]$nl) { $s.Replace("`r`n", "`n").Replace("`n", $nl) }

if (-not $Check) {
    $src = Join-Path $Script:AndroidRoot 'tools\lw-log-export-helper\src\com\legacywearable\logexport\LwLogExport.java'
    $jar = 'C:\Android\Sdk\platforms\android-36\android.jar'
    $fragJar = Join-Path $env:TEMP 'lw-log-export-androidx-stub.jar'
    if (-not (Test-Path $fragJar)) {
        $stubDir = Join-Path $env:TEMP 'lw-log-export-stubs'
        if (Test-Path $stubDir) { Remove-Item $stubDir -Recurse -Force }
        New-Item -ItemType Directory -Force "$stubDir\androidx\fragment\app" | Out-Null
        $utf8 = [System.Text.UTF8Encoding]::new($false)
        [System.IO.File]::WriteAllText("$stubDir\androidx\fragment\app\Fragment.java", @'
package androidx.fragment.app;
import android.content.Context;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
public class Fragment {
    public FragmentActivity getActivity() { return null; }
    public Context requireContext() { return null; }
}
'@, $utf8)
        [System.IO.File]::WriteAllText("$stubDir\androidx\fragment\app\FragmentActivity.java", @'
package androidx.fragment.app;
import android.content.Context;
public class FragmentActivity extends android.app.Activity {
    public Context getApplicationContext() { return null; }
}
'@, $utf8)
        & javac --release 8 -classpath $jar -d $stubDir "$stubDir\androidx\fragment\app\Fragment.java" "$stubDir\androidx\fragment\app\FragmentActivity.java"
        if ($LASTEXITCODE) { throw 'stub javac failed' }
        & jar cf $fragJar -C $stubDir .
        if ($LASTEXITCODE) { throw 'stub jar failed' }
    }
    $tmp = Join-Path $env:TEMP 'lw-log-export-build'
    if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
    New-Item -ItemType Directory -Force "$tmp\classes", "$tmp\dex" | Out-Null
    $cp = "$jar;$fragJar"
    $javaSources = @(Get-ChildItem (Join-Path $Script:AndroidRoot 'tools\lw-log-export-helper\src') -Recurse -Filter '*.java' | ForEach-Object FullName)
    & javac --release 8 -nowarn -encoding UTF-8 -classpath $cp -d "$tmp\classes" @javaSources
    if ($LASTEXITCODE) { throw 'javac failed' }
    $classes = @(Get-ChildItem "$tmp\classes" -Recurse -Filter *.class | ForEach-Object FullName)
    & 'C:\Android\Sdk\build-tools\36.0.0\d8.bat' --min-api 26 --lib $jar --classpath $fragJar --output "$tmp\dex" @classes
    if ($LASTEXITCODE) { throw 'd8 failed' }
    & java -jar (Join-Path $Script:AndroidRoot 'bin\baksmali.jar') disassemble --output "$tmp\smali" "$tmp\dex\classes.dex"
    if ($LASTEXITCODE) { throw 'baksmali failed' }
    if (Test-Path $helperDir) { Remove-Item $helperDir -Recurse -Force }
    Copy-Item "$tmp\smali\com\legacywearable\logexport" $helperDir -Recurse
}

$missing = @()
$helperFile = Join-Path $helperDir 'LwLogExport.smali'
$diagFile = Join-Path $helperDir 'LwDiagnosticsActivity.smali'
if (-not (Test-Path $helperFile) -or -not [System.IO.File]::ReadAllText($helperFile).Contains('attachAboutButton')) {
    $missing += 'LwLogExport helper'
}
if (-not (Test-Path $diagFile) -or -not [System.IO.File]::ReadAllText($diagFile).Contains('LwDiagnosticsActivity')) {
    $missing += 'LwDiagnosticsActivity helper'
}

$manifest = Join-Path $plug 'AndroidManifest.xml'
$diagActivityXml = '<activity android:excludeFromRecents="true" android:exported="true" android:name="com.legacywearable.logexport.LwDiagnosticsActivity" android:taskAffinity="" android:theme="@android:style/Theme.Translucent.NoTitleBar" />'
if (Test-Path $manifest) {
    $mx = [System.IO.File]::ReadAllText($manifest)
    if ($mx.Contains('com.legacywearable.logexport.LwDiagnosticsActivity')) {
        # ok
    } elseif ($Check) {
        $missing += 'AndroidManifest.xml: LwDiagnosticsActivity'
    } else {
        $needle = '</application>'
        $at = $mx.LastIndexOf($needle)
        if ($at -lt 0) { throw 'application close not found in gearoplugin manifest' }
        $mx = $mx.Substring(0, $at) + "        $diagActivityXml`n    " + $mx.Substring($at)
        [System.IO.File]::WriteAllText($manifest, $mx, [System.Text.UTF8Encoding]::new($false))
    }
} elseif ($Check) {
    $missing += $manifest
}

$text = Read-Smali $about
$nl = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$new = Norm $attachCall $nl
if ($text.Contains($new.TrimEnd())) {
    # ok
} elseif ($Check) {
    $missing += "${about}: attachAboutButton call"
} else {
    $old = Norm $attachAnchor $nl
    $at = $text.LastIndexOf($old)
    if ($at -lt 0) { throw "return-object p1 not found in $about" }
    $text = $text.Substring(0, $at) + $new + $text.Substring($at + $old.Length)
    [System.IO.File]::WriteAllText((Join-Path $plug $about), $text, [System.Text.UTF8Encoding]::new($false))
}

$saftPath = Join-Path $plug $saftHandler
if (Test-Path $saftPath) {
    $st = Read-Smali $saftHandler
    $nl = if ($st.Contains("`r`n")) { "`r`n" } else { "`n" }
    $noThrow = Norm $saftNoThrow.TrimEnd() $nl
    if ($st.Contains($noThrow)) {
        # ok
    } elseif ($Check) {
        $missing += "${saftHandler}: swallow transfer thread crash"
    } else {
        $old = Norm $saftThrow $nl
        if (-not $st.Contains($old)) { throw "SAFileTransfer throw site not found" }
        $st = $st.Replace($old, $noThrow)
        [System.IO.File]::WriteAllText($saftPath, $st, [System.Text.UTF8Encoding]::new($false))
    }
} elseif ($Check) {
    $missing += $saftHandler
}

if ($missing) { throw ("Log-export patches missing. Run scripts\Apply-LwLogExport.ps1:`n  " + ($missing -join "`n  ")) }
Write-Host 'Log-export check passed'