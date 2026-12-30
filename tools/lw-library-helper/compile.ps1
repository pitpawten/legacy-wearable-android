# Compile LocalStore + Library UI helper → smali-out (for Apply-LwLibraryUiStubs)
$ErrorActionPreference = 'Stop'
$Root = $PSScriptRoot
$AndroidRoot = Split-Path (Split-Path $Root -Parent) -Parent
$Sdk = if (-not [string]::IsNullOrWhiteSpace($env:ANDROID_HOME)) { $env:ANDROID_HOME } elseif (-not [string]::IsNullOrWhiteSpace($env:ANDROID_SDK_ROOT)) { $env:ANDROID_SDK_ROOT } else { 'C:\Android\Sdk' }
$androidJar = Join-Path $Sdk 'platforms\android-36\android.jar'
$d8 = Join-Path $Sdk 'build-tools\36.0.0\d8.bat'
$apktool = Join-Path $AndroidRoot 'bin\apktool.jar'
$bnrOut = Join-Path $AndroidRoot 'tools\lw-bnr-helper\out'

if (-not (Test-Path $androidJar)) { throw "android.jar missing: $androidJar" }
if (-not (Test-Path $d8)) { throw "d8 missing: $d8" }
if (-not (Test-Path $apktool)) { throw "apktool.jar missing: $apktool" }
if (-not (Test-Path (Join-Path $bnrOut 'com\legacywearable\bnr\LwArchivePacker.class'))) {
    throw "Compile tools/lw-bnr-helper first (need LwArchivePacker.class on classpath)"
}

$src = Join-Path $Root 'src'
$classes = Join-Path $Root 'out'
$dexDir = Join-Path $Root 'dex'
$smaliOut = Join-Path $Root 'smali-out'

if (Test-Path $classes) { Remove-Item $classes -Recurse -Force }
if (Test-Path $dexDir) { Remove-Item $dexDir -Recurse -Force }
if (Test-Path $smaliOut) { Remove-Item $smaliOut -Recurse -Force }
New-Item -ItemType Directory -Force -Path $classes, $dexDir, $smaliOut | Out-Null

$files = @(
    Get-ChildItem (Join-Path $src 'com\samsung\android\gearoplugin\localstore') -Filter '*.java'
    Get-ChildItem (Join-Path $src 'com\legacywearable\library') -Filter '*.java'
) | ForEach-Object { $_.FullName }

Write-Host "javac $($files.Count) files..."
$cp = "$androidJar;$bnrOut"
& javac --release 8 -encoding UTF-8 -classpath $cp -d $classes @files
if ($LASTEXITCODE -ne 0) { throw "javac failed" }

$classFiles = Get-ChildItem $classes -Recurse -Filter '*.class' | ForEach-Object { $_.FullName }
Write-Host "d8 $($classFiles.Count) classes..."
& $d8 --min-api 21 --lib $androidJar --output $dexDir @classFiles
if ($LASTEXITCODE -ne 0) { throw "d8 failed" }

$baksmali = Join-Path $AndroidRoot 'bin\baksmali.jar'
if (-not (Test-Path $baksmali)) { throw "baksmali.jar missing: $baksmali" }
Write-Host "baksmali..."
& java -jar $baksmali disassemble --output $smaliOut (Join-Path $dexDir 'classes.dex')
if ($LASTEXITCODE -ne 0) { throw "baksmali failed" }

# Overlay thin BaseFragment shell (not compiled from Java)
$hand = Join-Path $Root 'smali-hand\LwLibraryFragment.smali'
$fragDst = Join-Path $smaliOut 'com\legacywearable\library'
New-Item -ItemType Directory -Force -Path $fragDst | Out-Null
Copy-Item -Force $hand (Join-Path $fragDst 'LwLibraryFragment.smali')

Write-Host "OK → $smaliOut"
Get-ChildItem $smaliOut -Recurse -Filter '*.smali' | Select-Object -ExpandProperty FullName | ForEach-Object {
    $_.Substring($smaliOut.Length + 1)
}
