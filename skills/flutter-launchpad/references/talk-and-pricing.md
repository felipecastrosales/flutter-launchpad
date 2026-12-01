# The talk and the pricing guide

## "From build to store" — a 20-minute talk

- **Audience:** developers and teams shipping a **Flutter** app for the first time.
- **Format:** 11 slides, about 20 minutes, one idea per slide, speaker notes with a time budget.
- **Suggested look:** light background (#F5F3EE / #E8E5DC), dark #14171F, blue #2F62D9 for the App Store, orange #B45518 for Google Play (always labeled, never color alone). Headings in Space Grotesk, body in Inter.

When asked to build the deck, use whatever slide tool the environment offers (a slides artifact, PowerPoint, Google Slides, Keynote, HTML) and follow this outline. Translate it into the audience's language. Pull exact facts from `ios.md`, `android.md` and `listing-and-rejections.md`, and refresh anything dated (see "Rules that change every year" in `SKILL.md`).

| # | Slide | Content | Time |
|---|---|---|---|
| 1 | Cover | "From build to store" — Flutter · App Store · Google Play | 1 min |
| 2 | The map | The six steps, same on both stores: prepare, accounts, build, listing, testing, review | 1.5 min |
| 3 | Side by side | Table: account fee, console, uploaded file (`flutter build ipa` / `flutter build appbundle`), beta, review time, technical requirement, biggest gotcha | 2 min |
| 4 | Before you start | App ID, icons, privacy policy, demo account, `version: 1.0.0+2` in pubspec, tested release build | 1.5 min |
| 5 | App Store step by step | Developer Program → Bundle ID → App Store Connect → `flutter build ipa` + Transporter → TestFlight → submit | 2.5 min |
| 6 | Google Play step by step | Play Console → signed `.aab` with `key.properties` → App content → internal test → closed test (12 × 14 days) → production with staged rollout | 2.5 min |
| 7 | Store listing | What each store asks for (table from `listing-and-rejections.md`) | 2 min |
| 8 | Real timelines | ~1 week (Apple) vs ~3 weeks (Google, new personal account). Tip: start the closed test first, it sets the launch date | 1.5 min |
| 9 | Why apps get rejected | 7 reasons and how to avoid each | 2 min |
| 10 | Tips that save days | Automate (fastlane, scripts, cloud CI with macOS), protect keys, phased/staged rollouts, answer reviewers with evidence, Expedited Review, ASO | 2 min |
| 11 | Wrap-up | Pre-submit checklist, resources, Q&A | 2 min + Q&A |

Resources for the last slide:
- Apple App Review Guidelines — https://developer.apple.com/app-store/review/guidelines/
- Play Console Help — https://support.google.com/googleplay/android-developer
- Target API requirements — https://developer.android.com/google/play/requirements/target-sdk
- Flutter deployment docs — https://docs.flutter.dev/deployment/ios and https://docs.flutter.dev/deployment/android

To adapt the talk to React Native or native apps, swap the `flutter build …` commands on slides 3–6 and 10 and the links on slide 11.

## Pricing guide for freelancers

These are rough ranges, not market research; adjust to experience, client and region. Example figures are for **Brazil (BRL)**, with the hour-based method below for anywhere else.

**The talk**
| Deliverable | Range (BRL) |
|---|---|
| Slide deck only | R$ 400 – 1,200 |
| Meetup / community talk | free – R$ 800 |
| Company talk | R$ 1,500 – 4,000 |
| Hands-on workshop, 2–3 h | R$ 3,000 – 8,000 |

**Publishing an app**
| Package | Includes | Range per app, both stores (BRL) |
|---|---|---|
| Publish only | Client has accounts and a finished app; you sign, fill the listing and submit | R$ 700 – 1,400 |
| Full service | Accounts, signing, listing, screenshots, privacy policy, Data safety / App Privacy, closed test and review follow-up | R$ 1,500 – 4,000 |
| Updates | A new version on the stores | R$ 150 – 400 per release, or R$ 300 – 1,000/month |

**Hour-based method:** a first full release takes about 8–20 hours. Multiply by your local freelance mobile rate.

**Contract clauses worth including:** store fees are paid by the client; accounts are in the client's name (you are an invited user); a limit on included rejection rounds (e.g. 2), with fixes to app bugs billed separately; recruiting the 12 closed-test testers can be an add-on; Google's ~3-week timeline is outside your control.
