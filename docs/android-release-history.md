# Android release history

The What's New page has separate histories:

- `/changelog/`: iOS, kept in `_pages/changelog.md`.
- `/changelog/android/`: Android, kept in `_pages/android-changelog.md`.

Both use `_layouts/changelog.html`. Keep the existing iOS version anchors and
`### Version <version>` Markdown format: the iOS release synchronizer reads that
source, and the shared layout turns each heading into a release card.

## Android notes and evidence

The initial Android history uses the developer-authored English notes from
`mcsoftwareltd/MyVinylAndroid`, at commit
`ced558879cb4a540fa86186c992b6b63696f6fe8`:

- `fastlane/metadata/android/en-US/changelogs/38.txt`: 1.1.0
- `fastlane/metadata/android/en-US/changelogs/39.txt`: 1.1.1
- `fastlane/metadata/android/en-US/changelogs/40.txt`: 1.2.0
- `fastlane/metadata/android/en-US/changelogs/41.txt`: 1.2.1
- `fastlane/metadata/android/en-US/changelogs/42.txt`: 1.3.0
- `fastlane/metadata/android/en-US/changelogs/43.txt`: 1.3.1
- `fastlane/metadata/android/en-US/changelogs/44.txt`: 1.3.2
- `fastlane/metadata/android/en-US/changelogs/45.txt`: 1.3.3
- `fastlane/metadata/android/en-US/changelogs/46.txt`: 1.4.0

Each version was cross-checked against `version.properties` at the corresponding
`production/<build>` tag. Notes retain the author's feature and fix claims;
formatting removes the repeated heading and sign-off and uses Markdown bullets.

`mcsoftwareltd/MyVinylAndroid` has no release notes for builds 49 to 52, and
1.4.4 is in beta. Those versions are read from the release commits and every
user-facing merge between them, features behind a kill switch that
defaults to on included. Each was cross-checked against `version.properties`
at its release commit:

- 1.4.1, build 49: `changelogs/48.txt`, and the merges from build 47's release
  commit `f935b4cdf52a6c0a4b3213a32d7f3cbd797b53cc` to `production/49`
  (`a7cab91b045a8e341e746a8cef205dc01f4d5206`).
- 1.4.2, build 50: the merges from `production/49` to `production/50`
  (`1f0dba3907c36824494cbfcc8d516b9fdd39b82e`).
- 1.4.3, build 52: the merges from `production/50` to the untagged release
  commit `b7972b9552afca741cddd777a7a7e7027d6c606e`.
- 1.4.4, beta builds 53 to 56: `changelogs/53.txt` to `changelogs/56.txt`, read
  against the merges from `b7972b9552afca741cddd777a7a7e7027d6c606e` to build
  56's release commit `b8b333162c22b8bbc5e1be6f7761c5cc76f54d4d`, which add the
  About app icon fix `31374e3c86816782366ca6938de9ff1cde89aaff`. The merges from there
  to `6f9a8b40703895b9d7d2251e711d585f12987a68` (after beta 58) add Discover's signed-out fix
  (#154), the TalkBack and pressing list fixes (#160), Wantlist price alerts (#161) and the support email details (#162).
  CSV import is left out: `collection_import_enabled` is off by default.

These tags identify uploaded source, not a verified publication date. Their
messages explicitly distinguish submission/review from publication. The public
Play listing was reachable on 2026-11-10, but reported `Varies with device` for
its version. Consequently the page labels 1.4.4, a beta, the latest
**documented** Android version, and does not invent dates or claim all devices
have that version.
The older build-30 note has no verified version mapping here and was not added.

## Adding an Android version

1. Confirm the package is `com.mcsoftware.myvinyl`, identify the release version
   and build from release evidence, and obtain the approved Android release
   notes. Do not copy iOS notes or infer shipped features from development main.
   A version's notes cover every user-facing change between the previous
   production build's release commit and its own, features behind a kill switch
   that defaults to on included. A beta's Play notes cover only that beta: read
   the merges since the last production build as well. A later version
   describes only what it changes.
2. Add a `### Version X.Y.Z` section at the top of
   `_pages/android-changelog.md`, followed by its notes and a `---` separator,
   and add the version's sources to the list above.
3. Update that page's `latest_version` and `latest_summary` fields. Keep
   `platform: android`, the explicit permalink, and its store link routing.
4. Add a Play publication date only when verified independently. An uploaded
   bundle or production tag alone is not enough.
5. Run the website regression tests and production Jekyll build. Check both
   histories on mobile and desktop, in light and dark themes, including the
   platform links, store badges, anchors and older-version disclosures.

The existing iOS release-sync job remains iOS-only. The separate Android source
prevents it from overwriting or interpreting Android versions as iOS releases.
Android updates are editorial until a publication-aware Android synchronizer is
explicitly configured.
