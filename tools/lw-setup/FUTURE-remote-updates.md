# Future: in-app suite updates (not implemented)

**TODO:** Legacy Wearable Manager (`com.legacywearable.setup`) should eventually check
**GitHub Releases** on `pitpawten/legacy-wearable-android` (or a stable JSON manifest URL)
for a newer `legacy-wearable-setup-*-alpha-signed.apk` and/or newer embedded
`versionCode` values for the three suite packages:

- `com.legacywearable.accessory`
- `com.legacywearable.watchmanager`
- `com.legacywearable.gearoplugin`

When an update is available, prompt in-app and install via the existing
`PackageInstaller` path in `MainActivity` (same as **Update suite** today), instead
of requiring testers to manually download a new Manager APK from Reddit/DM.

Today (alpha): ship a new Manager APK with bumped embedded suite APKs; users overlay-install Manager and tap **Update suite** (`docs/SETUP-GUIDE.md`).