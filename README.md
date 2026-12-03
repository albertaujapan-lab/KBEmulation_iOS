# KBEmulation-iOS

Native Swift / SwiftUI iOS & iPadOS (16.0+) application for verifying HID keyboard emulation output across iPhone and iPad in both Portrait and Landscape orientations.

## Features
- **iOS 16 / iPadOS 16+ Universal App**: Runs on both iPhone and iPad with dedicated Portrait and Landscape layouts.
- **Test Selection & Validation**: Supports single values (`1,3,5`), ranges (`1-20`), and combinations (`1-3, 6-8`), automatically deduplicated and sorted ascending. Enforces maximum test numbers by language (`52` for English, `31` for French and Lithuanian).
- **Exact Comparison**: Compares `UID` (`TextView#2`) against expected output byte-for-byte (preserving leading/trailing spaces, `\t`, `\n`, and case).
- **Raw HID Input Capture**: Disables iOS auto-correction, auto-capitalization, spell-check, smart punctuation, and inline predictions on `TextView#2`; intercepts `Tab` / `Shift+Tab` (inserting literal `\t` without shifting focus) and `Shift+Enter` (inserting `\n`).
- **Virtual Keyboard Detection & Switching**: Verifies whether **English (US)**, **French (France)**, or **Lithuanian** virtual keyboards are enabled in iOS Settings and hints `UITextView.textInputMode` accordingly.
- **Cloud Build & Sideloading**: Uses XcodeGen (`project.yml`) + GitHub Actions (`macos-15`) to run unit tests and produce an unsigned `KBEmulation_iOS.ipa` for Sideloadly.

## Build & Sideload Workflow (Windows 11 -> GitHub Actions -> Sideloadly)

1. **Initialize & Push to GitHub** (from `C:\Codes\KBEmulation_iOS`):
   ```powershell
   git init
   git add .
   git commit -m "Initial KBEmulation-iOS project"
   git branch -M main
   git remote add origin https://github.com/<your-username>/<your-repo>.git
   git push -u origin main
   ```
2. **Download the Unsigned `.ipa` from GitHub Actions**:
   - Open your repository on GitHub → **Actions** tab → select the latest **Build Unsigned iOS IPA** run.
   - Once complete, download the **`KBEmulation_iOS-ipa`** artifact and unzip `KBEmulation_iOS.ipa`.
3. **Install on iPhone / iPad via Sideloadly**:
   - Connect your iPhone/iPad via USB (or Wi-Fi) and open **Sideloadly** on Windows 11.
   - Drag and drop `KBEmulation_iOS.ipa`, enter your Apple ID, and click **Start**.
   - On your iOS device, trust the developer certificate under **Settings → General → VPN & Device Management**.
4. **Enable Virtual Keyboards on iOS**:
   - Ensure **English (US)**, **French (France)**, and **Lithuanian** keyboards are added under **Settings → General → Keyboard → Keyboards**.

## Implemented Tests
All 52 test cases (`Test#01`–`Test#52`) are implemented in `Sources/Models/TestCatalog.swift`:
- **Test#01 – Test#31**: Multi-card UID & character format tests (English, French, Lithuanian).
- **Test#32 – Test#45**: Mifare 7B UID customized character tests (English).
- **Test#46 – Test#52**: Desfire, Suica, and SLIX2 script/RW/offset tests (English).
