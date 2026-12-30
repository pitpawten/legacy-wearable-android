# Create legacy.keystore (alias legacywear) when it is missing.
# Password is read from, or written to, legacy.keystore.pass. Non-interactive.
# Passwords are passed to keytool via env (not argv). Run:
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\00-create-keystore.ps1

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '_common.ps1')

try {
    Initialize-LegacyToolEnv
    $keytool = Join-Path $env:JAVA_HOME 'bin\keytool.exe'
    if (-not (Test-Path -LiteralPath $keytool)) {
        throw "keytool.exe not found: $keytool"
    }

    $keystoreExists = Test-Path -LiteralPath $Script:KeystorePath
    $passExists = Test-Path -LiteralPath $Script:KeystorePassPath

    if ($keystoreExists -and -not $passExists) {
        throw "Keystore exists but password file is missing: $Script:KeystorePassPath"
    }

    if (-not $passExists) {
        $rng = [System.Security.Cryptography.RandomNumberGenerator]::Create()
        $bytes = New-Object byte[] 24
        $rng.GetBytes($bytes)
        $generated = [Convert]::ToBase64String($bytes)
        $utf8 = New-Object System.Text.UTF8Encoding $false
        [System.IO.File]::WriteAllText($Script:KeystorePassPath, $generated, $utf8)
        Write-Host "Wrote new password file: $Script:KeystorePassPath"
    }

    $pass = Read-KeystorePassword
    $env:LEGACY_KS_PASS = $pass
    try {
        if ($keystoreExists) {
            & $keytool -list -keystore $Script:KeystorePath -storepass:env LEGACY_KS_PASS -alias $Script:KeystoreAlias | Out-Null
            if ($LASTEXITCODE -eq 0) {
                Write-Host "Keystore already present with alias '$Script:KeystoreAlias': $Script:KeystorePath"
                exit 0
            }
            Write-Host "Keystore exists; alias '$Script:KeystoreAlias' is missing. Adding it."
        }
        else {
            Write-Host "Creating keystore: $Script:KeystorePath"
        }

        # -storepass:env / -keypass:env keep the password off the process argv.
        & $keytool -genkeypair -v `
            -keystore $Script:KeystorePath `
            -storepass:env LEGACY_KS_PASS `
            -keypass:env LEGACY_KS_PASS `
            -alias $Script:KeystoreAlias `
            -keyalg RSA -keysize 2048 -validity 10000 `
            -dname 'CN=Legacy Wearable, OU=Legacy, O=LegacyWearable, L=Local, ST=Local, C=US'
        if ($LASTEXITCODE -ne 0) {
            throw "keytool -genkeypair failed (exit $LASTEXITCODE)"
        }

        & $keytool -list -keystore $Script:KeystorePath -storepass:env LEGACY_KS_PASS -alias $Script:KeystoreAlias | Out-Null
        if ($LASTEXITCODE -ne 0) {
            throw "Alias '$Script:KeystoreAlias' was not created in $Script:KeystorePath"
        }
    }
    finally {
        Remove-Item Env:LEGACY_KS_PASS -ErrorAction SilentlyContinue
    }

    Write-Host "Keystore ready: $Script:KeystorePath (alias $Script:KeystoreAlias)"
    exit 0
}
catch {
    Remove-Item Env:LEGACY_KS_PASS -ErrorAction SilentlyContinue
    Write-Host ("ERROR: {0}" -f $_.Exception.Message)
    exit 1
}
