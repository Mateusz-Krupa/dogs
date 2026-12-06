## Why

The release-readiness audit found missing in-app privacy/support access, a stranded screen after abandoning a set, silent session-storage failures, and treat artwork that contradicts the empty-hand training stage. Fixing the four owner-selected findings makes the existing offline application more reliable without adding a new training system.

## What Changes

- **Audit 1:** Create a small bilingual static privacy/support page and a native About screen with approved public contact `info@chatty-pal.com` and publisher `ChattyTech Solutions`. Keep the globe menu language-only. Prepare the owner-requested page publication at `https://pettrainer.chatty-pal.com/` using a new isolated Nginx vhost and certificate on the discovered host, subject to final reviewed plan/copy approval. No commit, push, repository publication or App Store submission is included.
- **Audit 2:** After successful abandonment, return to the catalogue; preserve the abandoned set and its raw reps. On failure, retain the active screen and show a localized recovery action.
- **Audit 3:** Replace blank session-load failures with visible retry/back states; make rep, undo, abandonment and next-step failure feedback visible independently of the verdict card. Retry must respect already-committed actions.
- **Audit 4:** Correct stage-dependent treat rendering for every affected motion and add direct coverage of lure/empty-hand/verbal appearance decisions.
- Preserve all existing five-rep thresholds, context-specific mastery, raw history, content, advisory access and offline operation. No schema migration is expected.
- Exclude audit 5 (device-clock/content-date handling), audit 6 (Dynamic Type overhaul), monetization, accounts, cloud sync, analytics and unrelated UI redesign.

## Capabilities

### New Capabilities

- `public-privacy-support`: Native privacy/support access plus a bilingual, tracker-free static public page with accurate local-data disclosures.
- `session-recovery-interface`: Recoverable session loading, visible operation errors and a usable post-abandonment route, preserving committed storage.
- `training-diagram-stage-cues`: Correct treat/empty-hand/verbal rendering decisions across supported motion variants.

### Modified Capabilities

None of the archived capabilities change. The session and diagram fixes enforce contracts already described in the active `migrate-to-native-swift` deltas; these focused capabilities supplement them without editing that change or claiming it complete.

## Impact

- App composition/navigation: `Pettrainer/App/`, a focused About feature under `Pettrainer/Features/`, and the catalogue toolbar.
- Sessions: `Pettrainer/Features/Session/` and narrowly scoped AppModel error propagation/test seams. Existing `Pettrainer/Data/` transactions remain authoritative; no historical migrations or raw data are rewritten.
- Illustrations: `Pettrainer/UI/Illustrations/StepDiagramView.swift` and a small rendering-decision helper only if needed for direct testing.
- Localization/tests: `Pettrainer/Resources/Localizable.xcstrings`, focused XCTest/XCUITest coverage and updated visual-audit assertions.
- New `site/` directory for plain static public-page assets and deployment instructions, not a second application/runtime, backend or CMS.
- External browser/mail links are explicitly user-initiated; core training does not acquire a network dependency. Publishing touches only the dedicated static page, new subdomain Nginx vhost and subdomain certificate/renewal configuration; reviewed deployment/rollback details are in `deployment.md`. Existing vhosts and application containers remain unchanged.
