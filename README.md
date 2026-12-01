# Pyidaungsu & MM Keyboard (iOS 6)

All-in-one **iPhone 4s (iOS 6.1.x, `armv7`)** Cydia package combining:
1. **Myanmar Unicode Font Fallback** (`Pyidaungsu.ttf` -> `Pyidaungsu`) patched cleanly into `CGFontCache.plist` and `DefaultFontFallbacks.plist` via native `mmfontpatch`.
2. **Myanmar Unicode Keyboard Overlay** (`MMKeyboard6.dylib`) activated when you switch to **Estonian (et_EE)** (`et`).

---

## Important Note About Your Font File (`Pyidaungsu.ttf`)

Before pushing to GitHub, place an **AAT (`morx`)-enabled** Myanmar Unicode font at:

```
layout/System/Library/Fonts/Cache/Pyidaungsu.ttf
```

Standard OpenType-only `Pyidaungsu.ttf` files will display characters, but vowel reordering (`ေ`, `ြ`, `ွ`) and stacked consonants require an Apple AAT `morx` table on iOS 6 CoreText.

---

## Windows 10 -> GitHub Actions Build Steps (No Mac Needed)

1. Create a new repository on GitHub (e.g. `iphone4s-mm-ios6`).
2. Extract this ZIP on Windows 10 and verify your AAT `Pyidaungsu.ttf` is inside `layout/System/Library/Fonts/Cache/`.
3. Upload all files (including the hidden `.github/workflows/build-ios6.yml` folder!) to your GitHub repo.
4. Open the **Actions** tab on GitHub -> click **Build iPhone 4s iOS 6 (.deb)** -> **Run workflow**.
5. Once finished, download the `iphone4s-ios6-myanmar-deb` artifact ZIP and extract the `.deb` file.
6. Copy the `.deb` file to your jailbroken iPhone 4s via 3uTools / iFunBox / WinSCP, open **iFile** (or **Filza**), tap the `.deb` -> **Installer**.
7. Go to **Settings > General > Keyboard > Keyboards > Add New Keyboard...** and add **Estonian (et_EE)**, then **Reboot** your iPhone 4s.

## Safety & Uninstall
- On install, `mmfontpatch` backs up your original plists to `/var/mobile/Library/MMiOS6Backup/`.
- Always have **OpenSSH** and **Apple File Conduit "2"** installed before modifying system fonts on iOS 6.
- Uninstalling the package from Cydia automatically restores your original backups.
