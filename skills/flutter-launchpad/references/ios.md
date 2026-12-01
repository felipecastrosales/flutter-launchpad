# iOS: Flutter → App Store

## Prerequisites
- A Mac with **Xcode 26** (required for uploads since April 28, 2026) and a Flutter version that supports it (`flutter doctor` shows no Xcode errors).
- An **Apple Developer Program** membership (US$ 99/year). Individuals are usually approved in 1–2 days. Organizations need a **D-U-N-S** number (free, can take several days).
- No Mac? Use a cloud CI with macOS runners (Codemagic, GitHub Actions) to build and upload.

## 1. Configure the project (once)
1. Open `ios/Runner.xcworkspace` in Xcode (the `.xcworkspace`, not the `.xcodeproj`).
2. **Runner** target › **Signing & Capabilities**:
   - Check **Automatically manage signing**.
   - Pick the **Team**.
   - Set the **Bundle Identifier** (e.g. `com.company.app`). It is permanent once published.
3. Runner target › **General**: check *Display Name* and *Minimum Deployments*.
4. `ios/Runner/Info.plist`:
   - `CFBundleDisplayName`: the name under the icon.
   - One `NS…UsageDescription` key for **every** permission the app or a plugin uses (camera, photos, location, microphone, contacts…). A missing string means a crash or a rejection. Write a concrete reason ("We use the camera so you can photograph your receipt").
   - `ITSAppUsesNonExemptEncryption` = `false` if the app only uses HTTPS / standard encryption. This skips the export-compliance question on every build.
5. **Privacy manifest** (`ios/Runner/PrivacyInfo.xcprivacy`): required when the app or its SDKs use "required reason" APIs (UserDefaults, file timestamps, etc.). Up-to-date plugins ship their own; the app needs one if it calls those APIs directly.
6. Icons: `flutter_launcher_icons` generates every size from one 1024×1024 image **with no transparency**.

## 2. Versioning
In `pubspec.yaml`: `version: 1.2.0+15` → `1.2.0` becomes CFBundleShortVersionString (marketing version) and `15` becomes CFBundleVersion (build). Every upload needs a **higher build number**. Override from the command line: `flutter build ipa --build-name=1.2.0 --build-number=16`.

## 3. Create the app in App Store Connect
appstoreconnect.apple.com › Apps › **+** › New App: platform iOS, name (30 characters, unique on the store), primary language, Bundle ID (registered in step 1), SKU (any internal code).

## 4. Build and upload
```bash
flutter clean && flutter pub get
flutter build ipa --release
# optional: obfuscate and keep symbols for crash reports
flutter build ipa --release --obfuscate --split-debug-info=build/symbols
```
Outputs: `build/ios/ipa/*.ipa` and `build/ios/archive/Runner.xcarchive`.

Upload (pick one):
- **Transporter** (free on the Mac App Store): drag the `.ipa` in and click Deliver.
- **Xcode** › Window › **Organizer**: open the archive from `build/ios/archive/` › Distribute App › App Store Connect.
- **fastlane** (`pilot` / `deliver`) with an App Store Connect API key, to automate.

The build spends a few minutes to about an hour in "Processing" before it shows up.

## 5. TestFlight
- **Internal testers** (team members in App Store Connect, up to 100): available as soon as processing finishes.
- **External testers** (up to 10,000, by email or public link): the first build goes through a short beta review.

## 6. Listing and submission
On the version page: screenshots, copy, **App Privacy** (what is collected, including by SDKs such as Firebase, analytics and ads), privacy-policy URL, age rating, pricing and availability, the selected build, and **review notes** with a demo account. Details in `listing-and-rejections.md`.

Click **Add for Review** → **Submit**. Review usually takes under 48 hours.

Release: manual, automatic, or **phased release** (the update rolls out over 7 days and can be paused).

## Common problems
| Symptom | Likely cause / fix |
|---|---|
| "No signing certificate" / "No profiles for…" | Team not selected or Bundle ID not registered; turn on Automatically manage signing |
| Upload rejected for SDK version | Built with an old Xcode; update to Xcode 26 |
| "Redundant Binary Upload" | Build number reused; bump the `+N` |
| "Missing Purpose String in Info.plist" | An `NS…UsageDescription` is missing (often required by a plugin) |
| CocoaPods errors | `cd ios && pod repo update && pod install`; or delete `ios/Pods` and `Podfile.lock` and retry |
| ITMS-91053 (privacy manifest) | Update plugins and add `PrivacyInfo.xcprivacy` with reasons for the APIs used |
