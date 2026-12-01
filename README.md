# 🚀 Flutter Launchpad

**An agent skill that takes a Flutter app from `flutter build` to live on the App Store and Google Play.**

Flutter Launchpad gives Claude (and other agents that read the [Agent Skills](https://agentskills.io) format) everything it needs to walk you through a store release: accounts, code signing, builds, store listings, privacy forms, TestFlight, Play closed testing, review and rejections. It checks your real project first, so the advice fits your setup.

It also ships with an outline for a 20-minute talk on the topic and a pricing guide for freelancers who sell app publishing as a service.

## What's inside

```
skills/flutter-launchpad/
├── SKILL.md                         # workflow, yearly rules, ground rules
├── references/
│   ├── ios.md                       # Xcode signing → flutter build ipa → TestFlight → review
│   ├── android.md                   # keystore → flutter build appbundle → Play Console → rollout
│   ├── listing-and-rejections.md    # store listing specs, privacy, rejection playbook
│   └── talk-and-pricing.md          # 20-min talk outline + freelance pricing guide
└── scripts/
    └── preflight.sh                 # read-only store-readiness check
```

### The preflight check

Run it from any Flutter project. It reads files only and changes nothing:

```bash
bash skills/flutter-launchpad/scripts/preflight.sh path/to/your_app
```

```
== Android
  WARN     applicationId is still the default: com.example.my_app (permanent once published)
  MISSING  release build is still signed with the debug key (Play rejects it)
  MISSING  key files tracked by git: upload.jks
  WARN     no INTERNET permission in the main manifest (if the app uses the network, the release build breaks)
== iOS
  OK       Bundle ID com.acme.app
  WARN     ITSAppUsesNonExemptEncryption missing (App Store Connect will ask on every build)
```

## Install

### Claude Code (plugin)

```
/plugin marketplace add felipecastrosales/flutter-launchpad
/plugin install flutter-launchpad@flutter-launchpad
```

### Claude Code (manual)

```bash
git clone https://github.com/felipecastrosales/flutter-launchpad.git
cp -r flutter-launchpad/skills/flutter-launchpad ~/.claude/skills/
```

### Claude.ai

Zip the `skills/flutter-launchpad` folder and upload it under **Settings › Capabilities › Skills**.

## Usage

Just ask. The skill triggers on its own:

- "Help me publish my Flutter app on the Play Store"
- "Apple rejected my app under guideline 2.1, what now?"
- "My .aab says it was signed in debug mode"
- "Build me a 20-minute deck on shipping Flutter apps to the stores"
- "How much should I charge to publish a client's app?"

## Keeping it current

Store rules change every year (Apple's minimum Xcode/SDK, Google's target API every August 31, Play testing requirements). The dated rules live in one section of `SKILL.md`, last checked in **December 2026**. Pull requests that update them with a link to the official source are very welcome.

## License

[MIT](LICENSE)
