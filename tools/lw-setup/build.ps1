# Build Legacy Wearable Setup (thin installer). Embeds patched/*-signed.apk from suite-manifest.
# Usage:
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\lw-setup\build.ps1
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\lw-setup\build.ps1 -SkipEmbed

[CmdletBinding()]
param(
    [switch]$SkipEmbed
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '..\..\scripts\_common.ps1')
Initialize-LegacyToolEnv

$SetupRoot = $PSScriptRoot
$OutDir = Join-Path $SetupRoot 'out'
$ObjDir = Join-Path $SetupRoot 'obj'
$GenDir = Join-Path $SetupRoot 'gen'
$Patched = Join-Path $Script:AndroidRoot 'patched'
$AssetsSuite = Join-Path $SetupRoot 'assets\suite'
$AndroidJar = Join-Path $Script:AndroidSdk 'platforms\android-34\android.jar'
if (-not (Test-Path -LiteralPath $AndroidJar)) {
    $AndroidJar = Join-Path $Script:AndroidSdk 'platforms\android-36\android.jar'
}
if (-not (Test-Path -LiteralPath $AndroidJar)) {
    throw "android.jar not found under platforms/android-34 or android-36"
}

$aapt2 = Get-ToolPath 'aapt2.exe'
$d8 = Get-ToolPath 'd8.bat'
$zipalign = Get-ToolPath 'zipalign.exe'
$apksigner = Get-ToolPath 'apksigner.bat'

foreach ($d in @($OutDir, $ObjDir, $GenDir, $AssetsSuite)) {
    New-Item -ItemType Directory -Force -Path $d | Out-Null
}

# Clean intermediates (keep assets unless re-embedding)
Get-ChildItem $ObjDir -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force
Get-ChildItem $GenDir -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force
New-Item -ItemType Directory -Force -Path $ObjDir, $GenDir | Out-Null

if (-not $SkipEmbed) {
    Write-Host '=== Embed suite APKs into Setup assets ==='
    $needed = @('accessory-signed.apk', 'wearable-signed.apk', 'gearoplugin-signed.apk')
    foreach ($name in $needed) {
        $src = Join-Path $Patched $name
        if (-not (Test-Path -LiteralPath $src)) {
            throw "Missing $src — run 03-build-and-sign.ps1 (or copy signed trio into patched/) before building Setup"
        }
        Copy-Item -LiteralPath $src -Destination (Join-Path $AssetsSuite $name) -Force
        Write-Host ("  embedded {0} ({1:N1} MB)" -f $name, ((Get-Item $src).Length / 1MB))
    }
}

Write-Host '=== aapt2 compile / link ==='
$flatDir = Join-Path $ObjDir 'flat'
New-Item -ItemType Directory -Force -Path $flatDir | Out-Null
$resFiles = @(Get-ChildItem -Path (Join-Path $SetupRoot 'res') -Recurse -File | ForEach-Object { $_.FullName })
& $aapt2 compile -o $flatDir @resFiles
if ($LASTEXITCODE -ne 0) { throw "aapt2 compile failed ($LASTEXITCODE)" }

$flatList = @(Get-ChildItem $flatDir -Filter '*.flat' | ForEach-Object { $_.FullName })
$manifest = Join-Path $SetupRoot 'AndroidManifest.xml'
$unsignedApk = Join-Path $ObjDir 'setup-unsigned.apk'
$linkArgs = @(
    'link', '-o', $unsignedApk,
    '-I', $AndroidJar,
    '--manifest', $manifest,
    '--java', $GenDir,
    '--auto-add-overlay',
    '-R'
) + $flatList
# Do NOT pass -A here: on Windows aapt2 stores assets with backslashes and
# rewriting the zip easily breaks resources.arsc STORED+alignment (install -124).
# Assets are injected below with forward-slash names.
& $aapt2 @linkArgs
if ($LASTEXITCODE -ne 0) { throw "aapt2 link failed ($LASTEXITCODE)" }

Write-Host '=== javac ==='
$classes = Join-Path $ObjDir 'classes'
New-Item -ItemType Directory -Force -Path $classes | Out-Null
$javaSources = @(
    Get-ChildItem (Join-Path $SetupRoot 'src') -Recurse -Filter '*.java'
    Get-ChildItem $GenDir -Recurse -Filter '*.java'
) | ForEach-Object { $_.FullName }
$javac = Join-Path $env:JAVA_HOME 'bin\javac.exe'
& $javac -encoding UTF-8 -classpath $AndroidJar -d $classes @javaSources
if ($LASTEXITCODE -ne 0) { throw "javac failed ($LASTEXITCODE)" }

Write-Host '=== d8 ==='
$classFiles = @(Get-ChildItem $classes -Recurse -Filter '*.class' | ForEach-Object { $_.FullName })
$dexOut = Join-Path $ObjDir 'dex'
New-Item -ItemType Directory -Force -Path $dexOut | Out-Null
# d8.bat on Windows
cmd /c "`"$d8`" --lib `"$AndroidJar`" --min-api 26 --output `"$dexOut`" $($classFiles -join ' ')"
if ($LASTEXITCODE -ne 0) { throw "d8 failed ($LASTEXITCODE)" }

Write-Host '=== inject assets + classes.dex (preserve aapt2 resources.arsc) ==='
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$apkWithDex = Join-Path $ObjDir 'setup-with-dex.apk'
Copy-Item $unsignedApk $apkWithDex -Force
$dexFile = Join-Path $dexOut 'classes.dex'
if (-not (Test-Path -LiteralPath $dexFile)) { throw "classes.dex missing after d8" }

$zip = [System.IO.Compression.ZipFile]::Open($apkWithDex, [System.IO.Compression.ZipArchiveMode]::Update)
try {
    foreach ($apkName in @('accessory-signed.apk', 'wearable-signed.apk', 'gearoplugin-signed.apk')) {
        $srcPath = Join-Path $AssetsSuite $apkName
        if (-not (Test-Path -LiteralPath $srcPath)) {
            throw "Missing suite asset: $srcPath"
        }
        $entryName = "assets/suite/$apkName"
        $existing = $zip.GetEntry($entryName)
        if ($null -ne $existing) { $existing.Delete() }
        # Also remove any backslash variant if a prior build left one
        $bad = $zip.GetEntry("assets/suite\$apkName")
        if ($null -ne $bad) { $bad.Delete() }
        $entry = $zip.CreateEntry($entryName, [System.IO.Compression.CompressionLevel]::Optimal)
        $fs = [System.IO.File]::OpenRead($srcPath)
        try {
            $es = $entry.Open()
            try { $fs.CopyTo($es) } finally { $es.Dispose() }
        } finally { $fs.Dispose() }
        Write-Host "  + $entryName"
    }
    $oldDex = $zip.GetEntry('classes.dex')
    if ($null -ne $oldDex) { $oldDex.Delete() }
    $dexEntry = $zip.CreateEntry('classes.dex', [System.IO.Compression.CompressionLevel]::Optimal)
    $dexSrc = [System.IO.File]::OpenRead($dexFile)
    try {
        $dexDst = $dexEntry.Open()
        try { $dexSrc.CopyTo($dexDst) } finally { $dexDst.Dispose() }
    } finally { $dexSrc.Dispose() }
} finally {
    $zip.Dispose()
}

Write-Host '=== zipalign + sign ==='
# Versioned artifact name (e.g. legacy-wearable-setup-0.2.5-alpha-signed.apk)
$manifestText = [System.IO.File]::ReadAllText($manifest)
if ($manifestText -notmatch 'android:versionName="([^"]+)"') {
    throw "android:versionName missing from $manifest"
}
$versionName = $Matches[1]
$safeVer = ($versionName -replace '[^\w\.\-]+', '_')
$apkBase = "legacy-wearable-setup-$safeVer"
$aligned = Join-Path $OutDir "$apkBase-aligned.apk"
$signed = Join-Path $OutDir "$apkBase-signed.apk"
if (Test-Path $aligned) { Remove-Item $aligned -Force }
if (Test-Path $signed) { Remove-Item $signed -Force }
& $zipalign -p -f 4 $apkWithDex $aligned
if ($LASTEXITCODE -ne 0) { throw "zipalign failed ($LASTEXITCODE)" }

$pass = Read-KeystorePassword
& $apksigner sign --ks $Script:KeystorePath --ks-key-alias $Script:KeystoreAlias `
    --ks-pass "pass:$pass" --key-pass "pass:$pass" `
    --out $signed $aligned
if ($LASTEXITCODE -ne 0) { throw "apksigner failed ($LASTEXITCODE)" }

# patched/ + stable unversioned alias (scripts / adb habits)
$patchedCopy = Join-Path $Patched "$apkBase-signed.apk"
$patchedAlias = Join-Path $Patched 'legacy-wearable-setup-signed.apk'
$outAlias = Join-Path $OutDir 'legacy-wearable-setup-signed.apk'
Copy-Item $signed $patchedCopy -Force
Copy-Item $signed $patchedAlias -Force
Copy-Item $signed $outAlias -Force

# PC Downloads mirror (versioned name so it is obvious which build)
$pcDownloads = Join-Path $env:USERPROFILE 'Downloads'
if (Test-Path -LiteralPath $pcDownloads) {
    $dlCopy = Join-Path $pcDownloads "$apkBase-signed.apk"
    Copy-Item $signed $dlCopy -Force
    Write-Host "Also: $dlCopy"
}

$sizeMb = [math]::Round((Get-Item $signed).Length / 1MB, 1)
Write-Host "=== Setup ready: $signed ($sizeMb MB) ==="
Write-Host "Also: $patchedCopy"
Write-Host "Alias: $patchedAlias"
Write-Host 'Sideload that one APK; it installs the embedded suite.'
