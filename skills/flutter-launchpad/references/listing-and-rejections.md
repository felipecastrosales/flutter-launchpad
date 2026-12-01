# Store listing, privacy and rejections

## What each store asks for

| | App Store | Google Play |
|---|---|---|
| Name / title | 30 characters | 30 characters |
| Subtitle / short description | Subtitle: 30 | Short description: 80 |
| Description | 4,000 | 4,000 |
| Keywords | Hidden 100-character field, comma-separated | None; the description counts for search |
| Icon | 1024×1024, no transparency (comes from the build) | 512×512 PNG |
| Feature image | — | Feature graphic 1024×500 (required) |
| Screenshots | iPhone 6.9″ (1320×2868 or 1290×2796), 1 to 10. iPad 13″ if the app runs on iPad | 2 to 8 per device type (phone; tablet if supported) |
| Privacy | App Privacy + policy URL | Data safety + policy URL |
| Rating | Age-rating questionnaire | IARC questionnaire + target audience |
| Reviewer | Review notes + demo account | "App access" with demo account |

App Store Optimization tips:
- The **first 3 screenshots** show in search results: lead with the main value, with a short caption on each.
- On Apple, don't repeat words in keywords that are already in the name or subtitle.
- Screenshots must show the real app, with no placeholder content.

## Privacy declarations
- List what **the app and every SDK** collect (Firebase Analytics/Crashlytics, AdMob, Facebook SDK, RevenueCat, Sentry…). Check each SDK's privacy documentation.
- Declarations must match real behavior and the published privacy policy. Mismatches are a common cause of rejection and of later removal.
- Apps that let users create an account must offer **in-app account deletion** (Apple) and a declared deletion link or process (Google).

## Why apps get rejected (and how to avoid it)

| Reason | Reference | How to avoid |
|---|---|---|
| Crash, blank screen, broken flow | Apple 2.1 | Test the **release** build on a real device |
| Reviewer can't log in | Apple 2.1 / Google "App access" | Working demo account with data, in the notes |
| Generic or incomplete metadata, placeholders, screenshots not from the app | Apple 2.3 | A complete, real listing |
| Inconsistent privacy declarations | Apple 5.1 / Google Data safety | Declarations = actual behavior |
| Selling digital content through external payments | Apple 3.1.1 / Google Play Billing | Use In-App Purchase / Play Billing for digital goods. Physical goods and in-person services may use external payments |
| App is just a wrapped website (WebView) | Apple 4.2 | Native features and value beyond the browser |
| Permission requested without a clear reason | Apple 5.1.1 / Google sensitive permissions | Specific usage text; remove unused permissions |
| Third-party login without an equivalent private option | Apple 4.8 | Offer a login option with equivalent privacy (e.g. Sign in with Apple) when using third-party login |
| No account deletion | Apple 5.1.1(v) | A delete-account button in the app |

## Answering a rejection
1. Read the whole message and find the guideline cited.
2. If the reviewer is mistaken, reply (Apple: App Review in App Store Connect; Google: Policy status / appeal form) with step-by-step instructions and screenshots or a short video.
3. If it's a real problem, fix it, upload a new build (higher build number) and resubmit, explaining what changed.
4. Critical production bug on Apple: request an **Expedited Review** (sparingly).
