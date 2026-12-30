# Compile BnR / phone-call helper Java → smali-out
$ErrorActionPreference = 'Stop'
$Root = $PSScriptRoot
$AndroidRoot = Split-Path (Split-Path $Root -Parent) -Parent
$Sdk = if (-not [string]::IsNullOrWhiteSpace($env:ANDROID_HOME)) { $env:ANDROID_HOME } elseif (-not [string]::IsNullOrWhiteSpace($env:ANDROID_SDK_ROOT)) { $env:ANDROID_SDK_ROOT } else { 'C:\Android\Sdk' }
$androidJar = Join-Path $Sdk 'platforms\android-36\android.jar'
$d8 = Join-Path $Sdk 'build-tools\36.0.0\d8.bat'
$baksmali = Join-Path $AndroidRoot 'bin\baksmali.jar'

if (-not (Test-Path $androidJar)) { throw "android.jar missing: $androidJar" }
if (-not (Test-Path $d8)) { throw "d8 missing: $d8" }
if (-not (Test-Path $baksmali)) { throw "baksmali.jar missing: $baksmali" }

$src = Join-Path $Root 'src'
$classes = Join-Path $Root 'out'
$dexDir = Join-Path $Root 'dex'
$smaliOut = Join-Path $Root 'smali-out'
foreach ($d in @($classes, $dexDir, $smaliOut)) {
    if (Test-Path $d) { Remove-Item $d -Recurse -Force }
    New-Item -ItemType Directory -Force -Path $d | Out-Null
}

$files = @(Get-ChildItem $src -Recurse -Filter '*.java' | ForEach-Object { $_.FullName })
Write-Host "javac $($files.Count) files..."
& javac --release 8 -encoding UTF-8 -classpath $androidJar -d $classes @files
if ($LASTEXITCODE -ne 0) { throw "javac failed" }

$classFiles = @(Get-ChildItem $classes -Recurse -Filter '*.class' | ForEach-Object { $_.FullName })
& $d8 --min-api 21 --lib $androidJar --output $dexDir @classFiles
if ($LASTEXITCODE -ne 0) { throw "d8 failed" }

& java -jar $baksmali disassemble --output $smaliOut (Join-Path $dexDir 'classes.dex')
if ($LASTEXITCODE -ne 0) { throw "baksmali failed" }
Write-Host "OK → $smaliOut"
Get-ChildItem $smaliOut -Recurse -Filter '*.smali' | ForEach-Object { $_.FullName.Substring($smaliOut.Length + 1) }
