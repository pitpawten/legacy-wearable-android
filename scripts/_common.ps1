# Shared paths and process helpers for the legacy wearable pipeline.
# Dot-source from the other scripts. Do not run directly.

$Script:AndroidRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$Script:DefaultJavaHome = 'C:\Program Files\Eclipse Adoptium\jdk-17.0.21.9-hotspot'
$Script:DefaultAndroidSdk = 'C:\Android\Sdk'
# Prefer ANDROID_HOME / ANDROID_SDK_ROOT when set; else the local default.
$Script:AndroidSdk = if (-not [string]::IsNullOrWhiteSpace($env:ANDROID_HOME)) {
    $env:ANDROID_HOME
} elseif (-not [string]::IsNullOrWhiteSpace($env:ANDROID_SDK_ROOT)) {
    $env:ANDROID_SDK_ROOT
} else {
    $Script:DefaultAndroidSdk
}
$Script:ApktoolBat = Join-Path $Script:AndroidRoot 'bin\apktool.bat'
$Script:KeystorePath = Join-Path $Script:AndroidRoot 'legacy.keystore'
$Script:KeystorePassPath = Join-Path $Script:AndroidRoot 'legacy.keystore.pass'
$Script:KeystoreAlias = 'legacywear'

function Initialize-LegacyToolEnv {
    if ([string]::IsNullOrWhiteSpace($env:JAVA_HOME)) {
        $env:JAVA_HOME = $Script:DefaultJavaHome
    }
    $javaExe = Join-Path $env:JAVA_HOME 'bin\java.exe'
    if (-not (Test-Path -LiteralPath $javaExe)) {
        throw "java.exe not found under JAVA_HOME ($env:JAVA_HOME). Expected $Script:DefaultJavaHome (or set JAVA_HOME)."
    }
    $buildTools = Get-BuildToolsDir
    $platformTools = Join-Path $Script:AndroidSdk 'platform-tools'
    $env:Path = (Join-Path $env:JAVA_HOME 'bin') + ';' + $platformTools + ';' + $buildTools + ';' + $env:Path
}

function Get-BuildToolsDir {
    $root = Join-Path $Script:AndroidSdk 'build-tools'
    if (-not (Test-Path -LiteralPath $root)) {
        throw "Android build-tools not found: $root"
    }
    $dirs = @(Get-ChildItem -LiteralPath $root -Directory | Sort-Object {
            try { [version]$_.Name } catch { [version]'0.0.0' }
        } -Descending)
    if ($dirs.Count -eq 0) {
        throw "No build-tools versions under $root"
    }
    return $dirs[0].FullName
}

function Get-ToolPath {
    param([Parameter(Mandatory = $true)][string]$Name)
    $buildTools = Get-BuildToolsDir
    $candidate = Join-Path $buildTools $Name
    if (Test-Path -LiteralPath $candidate) { return $candidate }
    throw "Tool not found: $candidate"
}

function Invoke-Tool {
    param(
        [Parameter(Mandatory = $true)][string]$File,
        [Parameter(Mandatory = $true)][string[]]$Arguments,
        [switch]$Quiet
    )
    if (-not $Quiet) {
        Write-Host (">> {0} {1}" -f $File, ($Arguments -join ' '))
    }
    & $File @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "Command failed (exit $LASTEXITCODE): $File"
    }
}

function Read-KeystorePassword {
    if (-not (Test-Path -LiteralPath $Script:KeystorePassPath)) {
        throw "Password file missing: $Script:KeystorePassPath"
    }
    $pass = [System.IO.File]::ReadAllText($Script:KeystorePassPath).Trim()
    if ([string]::IsNullOrWhiteSpace($pass)) {
        throw "Password file is empty: $Script:KeystorePassPath"
    }
    return $pass
}
