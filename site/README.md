# pettrainer public page

One self-contained bilingual privacy/support page for
`https://pettrainer.chatty-pal.com/`. `index.html` is the whole site: HTML plus
inline CSS, no build step, no JavaScript, no frameworks.

**Status: published on 2026-11-01** at <https://pettrainer.chatty-pal.com/>.
Public HTTPS, HTTP redirect, approved file hash, language/support anchors and
certificate renewal dry-run were verified. The scoped host/target paths and
rollback plan live in
`openspec/changes/prepare-public-release-basics/deployment.md`; actual evidence
and remaining physical-device/App Store limits are recorded in that change's
`notes.md`. Website publication is not native app publication.

## Before any future update

1. Set the effective/updated date in **both** languages to the actual publication
   date: the two `<time datetime="…">` elements and their visible dates in
   `<footer>` (Polish wording in `lang="pl"`, English in `lang="en"`). The current
   dates reflect the initial publication on 2026-11-01.
2. Re-read the copy against
   `openspec/changes/prepare-public-release-basics/public-copy.md` — that file is
   the approved wording (publisher *ChattyTech Solutions*, contact
   *info@chatty-pal.com*, and the Delete App / Usuń aplikację versus Offload App /
   Odinstaluj aplikację distinction). Do not add provider names, retention
   periods, addresses, registration details or endorsements that are not in it.
3. Keep the byte-for-byte copy of the published file (the deployment runbook
   compares the public hash against it afterwards).
4. Upload only `index.html` into the dedicated static directory named in
   `deployment.md`. Never upload this repository, this README, environment
   files, credentials or app data.

## Invariants to preserve when editing

- No analytics, trackers, advertising SDKs, cookies set by this page, contact
  forms, remote fonts, CDN/external assets or third-party scripts. System font
  stack only; CSS stays inline in the same file.
- Both languages stay complete and equivalent in meaning; every section keeps
  its `lang` attribute so screen readers pick the right voice.
- Anchors are part of the app's configured links: `#privacy-pl`, `#privacy-en`,
  `#support`. Renaming them breaks the native About screen.
- Support/policy contact stays `info@chatty-pal.com`; links are plain `mailto:`
  and in-page anchors. No link to a private repository or personal data.
- Legible at phone width (the `viewport` meta and the flow layout above are what
  make that true); light and dark colour schemes stay readable.

## Local preview

Open the file directly, or serve the folder and check it at phone width:

```sh
open index.html                       # macOS
python3 -m http.server 8080           # then visit http://127.0.0.1:8080/
```

Check both `#privacy-pl` and `#privacy-en` jump correctly, the `#support` anchor
renders, the `mailto:` link composes, and DevTools/Safari Network shows zero
requests other than this document itself.
