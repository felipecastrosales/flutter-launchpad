# Android: Flutter → Google Play

## Prerequisites
- A **Play Console** account (US$ 25 once) with identity verification done. Choose carefully between a **personal** and an **organization** account: personal accounts created after Nov 13, 2023 must run a 12-tester, 14-day closed test.
- A working Android SDK and JDK (`flutter doctor`).

## 1. Configure the project (once)
In `android/app/build.gradle.kts` (or `build.gradle` in older projects):
- `namespace` and `defaultConfig.applicationId` (e.g. `com.company.app`). The applicationId is **permanent** once published.
- `targetSdk`: defaults to `flutter.targetSdkVersion`. Upgrading Flutter usually meets Play's yearly requirement; if not, pin it (e.g. `targetSdk = 36`) and test the app.
- `minSdk`: Flutter's default is usually fine.

In `android/app/src/main/AndroidManifest.xml`:
- `android:label`: the name under the icon.
- **INTERNET permission**: Flutter's template only adds it to the *debug* and *profile* manifests. If the app uses the network, add `<uses-permission android:name="android.permission.INTERNET"/>` to the **main** manifest. Without it the app works in development and breaks in the store build — one of the most common traps.
- Remove permissions the app doesn't use. Sensitive ones (background location, SMS, contacts, all-files access) need a declaration and justification in the Console.

Icons: `flutter_launcher_icons`. Store icon: 512×512 PNG.

## 2. Upload key and signing
Generate the key once and keep the file and passwords safe:
```bash
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Create `android/key.properties` (**never commit it**):
```properties
storePassword=<password>
keyPassword=<password>
keyAlias=upload
storeFile=/Users/<you>/upload-keystore.jks
```

In `android/app/build.gradle.kts`:
```kotlin
import java.util.Properties
import java.io.FileInputStream

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    // ...
    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            storeFile = keystoreProperties["storeFile"]?.let { file(it) }
            storePassword = keystoreProperties["storePassword"] as String
        }
    }
    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
}
```
Add to `.gitignore`: `android/key.properties`, `*.jks`, `*.keystore`.

**Play App Signing** (the default for new apps): Google keeps the final app-signing key; you only sign uploads with the upload key. If you lose the upload key, request a reset in the Console (takes a few days).

## 3. Versioning
`pubspec.yaml` → `version: 1.2.0+15`: `1.2.0` = versionName, `15` = versionCode. Every upload needs a higher versionCode. Override: `flutter build appbundle --build-name=1.2.0 --build-number=16`.

## 4. Build
```bash
flutter clean && flutter pub get
flutter build appbundle --release
# optional: obfuscate and keep symbols
flutter build appbundle --release --obfuscate --split-debug-info=build/symbols
```
Output: `build/app/outputs/bundle/release/app-release.aab`. New apps must ship **.aab**, not .apk.

Test the release build first: `flutter run --release` on a real device.

## 5. Play Console
1. **Create app**: name, default language, app or game, free or paid (a free app can't become paid later).
2. **App content** (Policy › App content): privacy policy, app access (demo account), ads, content rating (IARC questionnaire), target audience, **Data safety** (include what SDKs such as Firebase, analytics and ads collect), plus news/government/health declarations if they apply.
3. **Main store listing**: see `listing-and-rejections.md`.
4. **Internal testing**: up to 100 testers by email; live in minutes. Good for checking the .aab.
5. **Closed testing**: required for new personal accounts — **12+ testers opted in for 14 consecutive days**. Recruit early (colleagues, friends, beta users); testers must accept the invite link and install from the Play Store. This is the critical path to launch.
6. **Apply for production access**: after the 14 days, answer the questionnaire about the test. Review can take up to about 7 days.
7. **Production**: create the release, upload the .aab, and use a **staged rollout** (e.g. 5% → 20% → 50% → 100%), which can be halted if crashes appear.

## Common problems
| Symptom | Likely cause / fix |
|---|---|
| "You uploaded an APK or AAB that was signed in debug mode" | Release `signingConfig` not set, or `key.properties` not found |
| "Version code X has already been used" | Bump the `+N` in pubspec |
| Target API warning | Upgrade Flutter or pin `targetSdk` in build.gradle |
| No network only in the store build | INTERNET permission missing from the main manifest |
| "Native debug symbols" warning | Optional; upload symbols to get native crash stack traces |
| "Your app bundle is signed with the wrong key" | Wrong keystore; use the registered upload key or request a reset |
| Production track locked | New personal account hasn't finished 12 testers × 14 days |
