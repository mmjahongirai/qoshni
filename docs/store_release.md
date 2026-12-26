# Store release

App id on both stores: `uz.qoshni.qoshni`. It cannot change after the first upload.

## Before the first upload

- [ ] Verified shops with real items are on sale. The app lists only what the server has, so the seeded sample shops must be removed from the production database first.
- [ ] The pharmacy category row is still in the production category table. The app and the server already hide it, because selling medicines online needs a licence.
- [ ] The Business Center still opens the older preview pages, which keep made-up data on the device only: the preview catalog (products, services, stock, prices, promo codes), delivery tasks, the owner profile and draft profiles. The live catalog, orders, branches, staff and reviews are real. Both stores refuse placeholder content.
- [ ] SMS sign-in works for real numbers, and the reviewer gets a phone number and a code that work.
- [ ] A lawyer approves `assets/legal`. Then remove the draft notes, add the company name and contact, and ask people to accept the terms at sign-in, with the accepted version stored.
- [ ] Company accounts: Google Play Console ($25 once) and Apple Developer ($99 a year). A company account needs a D-U-N-S number.
- [ ] A support email and phone number for the listings.
- [ ] A Mapbox token limited to the app ids, not the website's token.

## Links the stores ask for

| | |
|---|---|
| Privacy policy | https://qoshni-sigma.vercel.app/legal/privacy_uz.html |
| Terms | https://qoshni-sigma.vercel.app/legal/terms_uz.html |
| Account deletion | https://qoshni-sigma.vercel.app/legal/delete_account_uz.html |

`_ru` and `_en` versions exist too. The pages are made from `assets/legal`, which the app also shows.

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
