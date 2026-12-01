---
name: flutter-launchpad
description: Ship a Flutter app to the Apple App Store and Google Play — developer accounts, code signing, keystores, `flutter build ipa` / `flutter build appbundle`, store listings, privacy declarations, TestFlight, Play closed testing (12 testers × 14 days), review, rejections and updates — plus a ready-made 20-minute talk on the topic and a freelance pricing guide. Use this whenever the user wants to publish, release, upload, submit for review or update a Flutter app on either store, hits a signing/keystore/certificate/provisioning error, gets rejected by Apple or Google, asks about App Store Connect or the Play Console, or wants to give a talk or quote a price for app publishing — even if they don't say "Flutter" or name this skill.
---

# Flutter Launchpad

Two jobs that go together:

1. **Ship a Flutter app** to the App Store and Google Play.
2. **Teach it**: a 20-minute talk ("From build to store") and a pricing guide for selling publishing as a service.

Reply in the user's language.

## Where to look

| The user wants to… | Read |
|---|---|
| Publish or update on iOS | `references/ios.md` |
| Publish or update on Android | `references/android.md` |
| Write the store listing, handle a rejection, fill privacy forms | `references/listing-and-rejections.md` |
| Give, adapt or build the talk; price the service | `references/talk-and-pricing.md` |

Read only what the task needs. "Publish on both stores" means `ios.md` and `android.md`.

## The six steps

1. **Prepare**: a unique app ID (bundle ID / applicationId, permanent once published), icon, a public privacy-policy URL, a demo account for reviewers, and `version: X.Y.Z+N` in `pubspec.yaml`.
2. **Accounts**: Apple Developer Program (US$ 99/year; organizations need a D-U-N-S number) and Google Play Console (US$ 25 once, plus identity verification). Accounts belong **to the app owner**, not to a contractor.
3. **Signed build**: `flutter build ipa` and `flutter build appbundle`.
4. **Store listing**: copy, screenshots, privacy declarations, age rating.
5. **Testing**: TestFlight; Play internal testing, then closed testing.
6. **Review and release**: submit, answer the reviewer, roll out gradually.

## Start with a diagnosis

Look at the real project instead of guessing. From the Flutter project root, run the bundled script (it lives in this skill's `scripts/` folder):

```bash
bash <this-skill-dir>/scripts/preflight.sh
```

It only reads files and changes nothing. It flags: pubspec version without a build number, default `com.example` IDs, `targetSdk`, release builds still signed with the debug key, missing `key.properties`, keystores tracked by git, the missing INTERNET permission in the main Android manifest, missing iOS team, export-compliance key and privacy manifest. Use its output to decide the next steps, and explain each `WARN` and `MISSING` line to the user in plain words.

## Rules that change every year

Store requirements move. These values were current in **December 2026**. If today is well past that, check the official pages before stating them as fact:

- **Apple:** since April 28, 2026, uploads must be built with **Xcode 26 and the iOS 26 SDK** (the app can still support older iOS versions). Source: developer.apple.com/news/upcoming-requirements
- **Google:** the minimum target API rises every **August 31**. In 2026: API 35+ for existing apps; new apps and updates should target API 36. Source: developer.android.com/google/play/requirements/target-sdk
- **Google, personal accounts created after Nov 13, 2023:** a closed test with **at least 12 testers opted in for 14 consecutive days** before production access. Internal testing doesn't count. Organization accounts are exempt.

If you can't confirm a current number, say so rather than guess.

## Ground rules

- **Never commit** `key.properties`, `*.jks`, `*.keystore`, `*.p8`, `*.p12` or passwords. If any of these is tracked by git, tell the user right away.
- **Store the upload key and its passwords somewhere safe** (a password manager). With Play App Signing a lost upload key can be reset, but it costs days.
- **Don't upload, submit or release without the user's go-ahead.** These are public and hard to undo.
- **Set expectations early:** first App Store release takes about a week; first Google Play release on a new personal account takes about three weeks because of the 14-day test. People tend to promise dates to clients before they know this.
