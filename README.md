# Legacy Wearable (alpha)

Legacy Wearable lets a Samsung Gear S3 work with a modern Samsung Galaxy phone. It runs beside the official Galaxy Wearable app, so Buds and newer Galaxy Watches can keep using the stock app.

This is unofficial alpha software. It is not affiliated with, endorsed by, or supported by Samsung. It is provided as-is.

## What you install

Get APKs from **[GitHub Releases](https://github.com/pitpawten/legacy-wearable-android/releases/latest)** (use **Latest** at the top of the list).

1. Download and install the **Legacy Wearable Manager** APK from that release. Manager installs the other three suite apps for you.
2. Open Manager on your phone and tap **Install All Missing** (or **Update suite** if you already have an older build).

The same release page also has separate APKs if you ever need to install a single component by hand. Normal installs should start with Manager only.

| App | Role |
|---|---|
| Legacy Wearable Manager | Installs and updates the suite (start here) |
| Legacy Wearable | App you open to pair and manage the Gear S3 |
| Legacy Plugin | Watch home screen, settings, and services |
| Legacy Accessory | Bluetooth link and file transfer |

Step-by-step phone setup is in [INSTALL.md](INSTALL.md).

## What is in this repository

This branch is the public alpha drop:

- `releases/` — copies of the signed Manager and suite APKs (mirrors [GitHub Releases](https://github.com/pitpawten/legacy-wearable-android/releases); **download from Releases** for installs)
- `tools/lw-setup/` — source for Legacy Wearable Manager
- `scripts/` — Windows PowerShell pipeline that decompiles, patches, rebuilds, and signs the three stock Samsung apps from **your own** factory APKs
- `tools/lw-*-helper/` — Java helpers that the pipeline compiles to smali and injects into those patched apps (including log export on About)
- `assets/brand/` — Legacy Wearable icons and wordmarks used by the patch pipeline
- `INSTALL.md` — end-user install guide

The factory Samsung APKs are **not** included. The three patched apps are derivative rebuilds of Galaxy Wearable, the Gear S plugin, and Samsung Accessory Service. If you rebuild them, start from your own copies of those factory APKs.

## Rebuild from factory APKs

This pipeline is for Windows PowerShell. You need:

- JDK 17 or newer
- Android SDK build-tools and platform-tools
- `apktool` as `bin\apktool.bat` / `bin\apktool.jar`
- `baksmali.jar` as `bin\baksmali.jar`

Put your factory APKs here, using these names:

```
originals\wearable.apk       Galaxy Wearable
originals\gearoplugin.apk    Gear S plugin
originals\accessory.apk      Samsung Accessory Service
```

Published builds here were rebuilt from Galaxy Wearable `2.2.57.23102461`, Gear S plugin `2.2.03.23121551`, and Samsung Accessory Service `3.1.96.41110`. Other nearby builds may not take the same patches.

Then:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\lw-bnr-helper\compile.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\lw-library-helper\compile.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\lw-perm-helper\compile.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\run-all.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File .\tools\lw-setup\build.ps1
```

`run-all.ps1` creates a local signing key if needed, decompiles and patches the three factory APKs, applies the first-sync, companion, messaging/weather, About log-export, and About sanitize patches, then rebuilds and signs them into `patched\`. The Manager build embeds that signed trio.

To install the rebuilt trio over USB or wireless debugging:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\04-install-legacy.ps1
```

Never uninstall the stock Galaxy Wearable, Gear plugin, or Accessory packages. This suite is meant to sit beside them.

## Disclaimer

Do not rely on SOS or other emergency features in this alpha. Use Legacy Wearable only with a Gear S3. Keep official Galaxy Wearable installed for Buds or a newer Galaxy Watch.