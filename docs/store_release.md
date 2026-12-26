# Store release

App id on both stores: `uz.qoshni.qoshni`. It cannot change after the first upload.

## Before the first upload

- [ ] Verified shops with real items are on sale. The app lists only what the server has, so the seeded sample shops must be removed from the production database first.
- [ ] The pharmacy category row is still in the production category table. The app and the server already hide it, because selling medicines online needs a licence.
- [ ] The live catalog has no variants (size, colour) and no promo codes yet.
- [ ] SMS sign-in works for real numbers, and the reviewer gets a phone number and a code that work.
- [ ] A lawyer approves `assets/legal`. Then, in this order:
  1. Remove the draft notes, add the company name and contact, set `legalTextVersion` in `lib/features/legal/legal_page.dart` to the date of the texts, and release the site and the apps.
  2. Set `QOSHNI_LEGAL_VERSION` on the server to the same date. From then on everyone signed in is asked to agree once. An app with older texts does not ask.
  Repeat both steps when the texts change. Ask the lawyer whether the record of consent may be deleted with the account, as it is now.
- [ ] Company accounts: Google Play Console ($25 once) and Apple Developer ($99 a year). A company account needs a D-U-N-S number.
- [ ] A support email and phone number for the listings.
- [ ] A Mapbox token limited to the app ids, not the website's token.

## Links the stores ask for

| | |
|---|---|
| Privacy policy | https://qoshni-sigma.vercel.app/legal/privacy_uz.html |
| Terms | https://qoshni-sigma.vercel.app/legal/terms_uz.html |
| Terms for shops | https://qoshni-sigma.vercel.app/legal/business_uz.html |
| Account deletion | https://qoshni-sigma.vercel.app/legal/delete_account_uz.html |

`_ru` and `_en` versions exist too. The pages are made from `assets/legal`, which the app also shows.

## Store texts

`store/listing` holds the name and descriptions; a test keeps them within the stores' limits.

| Store | Language | File |
|---|---|---|
| Google Play | English (default), Russian | `en.md`, `ru.md` |
| App Store | English (U.K.) as primary, Russian | `en.md`, `ru.md` |

Neither store offers Uzbek as a listing language (checked 2026-12-26), and for Uzbekistan Apple lists only English (U.K.). So both texts end with a paragraph in Uzbek. `uz.md` is for the website and advertising.

- Google Play uses the name, short description and full description. The App Store uses the name, subtitle, promotional text, keywords and full description.
- Category on both: Shopping. Price: free. Country: Uzbekistan.
- Before publishing, check that the texts are still true: shops are on sale in every category named, and the apps have their map token.
- Google Play also needs `store/icon-512.png`, a 1024 x 500 picture and phone screenshots; the App Store needs iPhone and iPad screenshots (the app supports both). Take them after real shops replace the samples, because they must show the real app.

## Android signing

The owner makes the upload key once and keeps it and its passwords in two safe places, never in git:

```powershell
& "C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe" -genkeypair -v -keystore "$HOME\qoshni-upload.jks" -alias upload -keyalg RSA -keysize 4096 -validity 10000
```

`android/key.properties` (ignored by git) then holds `storeFile`, `storePassword`, `keyAlias` and `keyPassword`; write the path with forward slashes. Without it a release build is signed with the debug key, which Google Play refuses.

Use Play App Signing, so a lost upload key can be replaced.

Raise the number after `+` in the `version` line of `pubspec.yaml` for every upload.

## Builds

`.github/workflows/mobile-build.yml` runs the app tests and builds both apps for every pull request that touches them. The Android file for a test phone is under the run's Artifacts for 7 days. It has no map token and is signed with a throwaway debug key: uninstall it before installing the next one.

An iPhone build that can be installed needs the Apple account.

## Data forms (Google "Data safety", Apple "App Privacy")

Nothing is used for tracking or advertising. Everything is linked to the account unless noted, sent encrypted, and can be deleted in the app.

| Data | Why | Required |
|---|---|---|
| Phone number | Account, order contact | yes |
| Name | Account | no |
| Address | Delivery | no |
| Precise location | Shops nearby, map point of an address | no |
| Purchase history | Orders | yes, when ordering |
| Reviews, reports, support messages | App functionality | no |
| Photos and documents | Shops only: product photos, registration papers | no |
| Email | Shops only: business contact | no |
| Crash logs (Sentry) | Fixing faults, not linked to the account | yes |

Shared with: the shop that receives the order. Hosting, map, SMS and crash-report companies are processors.

Physical goods and services do not use in-app purchase.

## Icons

`python scripts/make_icons.py` draws every size, including `store/icon-512.png` for Google Play.
