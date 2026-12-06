## Context

This is a native SwiftUI app with local SQLite progress and bundled training content. The owner selected release-audit findings 1–4, including creating a public privacy/support page from scratch, and explicitly approved local implementation after the R-1–R-3 corrections. VPN/SSH/publication remain deferred. Existing active migration/care changes remain independently owned; their artifacts and frozen content baselines are not edited here.

## Goals / Non-Goals

**Goals:** Accessible PL/EN privacy/support information; accurate public disclosures; usable post-abandonment navigation; visible recoverable session errors; illustrations consistent with the training stage; preserved raw history and existing domain behaviour.

**Non-Goals:** App Store submission, git pushes, repository publication or deployment before final plan/copy approval; accounts, new backend services, analytics, consent banners without a corresponding need, new training content, database/schema changes, date-validation changes, global typography/accessibility overhaul and unrelated cleanup.

## Decisions

### 1. One static public page and one native About surface

- Put a self-contained, mobile-readable bilingual page in `site/index.html`, with privacy/support anchors and a short `site/README.md` deployment/maintenance guide. Use semantic HTML and local/inline styling, no JavaScript framework, external fonts, trackers, cookies set by our code, contact form, CDN assets or app-data upload.
- Add a focused native About view/route and a clearly labelled entry accessible from the catalogue and storage-recovery shell. Keep the existing globe menu exclusively for language choice. Use the existing app-language machinery and String Catalog.
- About renders a short offline data-storage explanation, approved contact details and explicit links to the public policy/support page. Merely opening it performs no training writes or network requests. The owner chooses whether to open an external browser or compose email; returning must preserve pending training state.
- Store the approved canonical URLs and public contact in a small app configuration value, not `.env`, credentials or translations masquerading as configuration. Native release links must not be placeholders. No guessed publisher details, email address, hostname or public GitHub repository.
- Policy copy describes what current code actually does: local dog/training/session/participation state and preferences; no app account, advertising SDK, tracking or developer-operated progress upload; local retention and removal; no guaranteed backup/sync; possible OS-managed backup/diagnostics under Apple settings; user-initiated external links; voluntary support email processing and email/hosting providers. Identify the approved publisher/contact, effective date and policy-update route. Do not claim that hosting generates no IP/request logs or promise retention periods not supplied by the owner/provider.
- The corrected public copy/config is approved for local implementation; do not invent additional provider-specific disclosures. A standalone page is not a legal-compliance certification. The existing privacy manifest is preserved and checked for continued consistency, not mistaken for a public policy.

**Alternative:** Full website/backend/contact form rejected as unnecessary infrastructure and personal-data collection. The owner rejected the root-domain path and explicitly selected `pettrainer.chatty-pal.com`. Read-only SSH discovery confirmed its DNS already points to the host, but there is no matching vhost/certificate. Use a new dedicated Nginx config, static directory and webroot-issued certificate; do not edit existing vhosts, change DNS or rebuild containers. Final draft copy is in `public-copy.md`, and deployment guards/rollback are in `deployment.md`.

### 2. Successful abandonment dismisses the exercise

Return a success/failure outcome from `SetModel.abandon`; the view dismisses to the catalogue only after the existing repository transaction commits. The abandoned set/raw reps remain intact, with no verdict, mastery award or progression. Reopening the exercise creates/resumes its ordinary active set at the unchanged position. Failure leaves the original active state visible with retry/back controls.

**Alternative:** Immediately create a fresh set on the same screen. Rejected for this change: it adds a second fallible operation after abandonment and is not necessary to make the route usable.

### 3. Explicit load and operation recovery states

- Make the session factory expose failure rather than silently returning nil. SetView owns explicit loading/ready/failed presentation with localized Retry and Back; a failed open never remains Color.clear. Retrying runs the normal factory and resumes existing state rather than resetting it.
- **R-1:** A failed persisted-position read must propagate before `resumableSet` is called. Do not substitute step 1 or the starting environment after a thrown read. Legitimate initialization of a never-opened exercise remains inside the existing repository policy. With an advanced saved position, test both an existing pending set and no pending set: injected position-read failure shows load recovery without actionable training controls or any new session/history/context write; successful retry reads the exact saved step/environment and resumes the pending set (or initializes only the normal active set at that saved position).
- Render dock-operation errors outside the conditional verdict card so they are visible during an empty/partial set, after undo, while choosing progression and after an unsuccessful abandonment. Clear stale errors only when the relevant retry succeeds or the view leaves the operation state.
- Keep commit-before-publish. Do not queue/replay a rep or undo automatically: the error offers an explicit retry of a known failed operation. Existing SQLite transactions and session-choice idempotency remain authoritative.
- Distinguish a failed mutation from a committed choice whose follow-up reload/new-session open failed. In the latter case, expose a reload recovery state and re-read committed position/pending session; never reapply the choice or record into the old completed set. Handle this at the existing AppModel/SetModel seams, not with UI-specific progression rules.
- Prefer real temporary SQLite files and narrowly injected failures to test these branches. Add only the smallest internal seam needed for deterministic load/read/write failures; no generic repository framework. UI failure hooks, if necessary, are Debug-only and affect isolated synthetic test databases, never the owner's database.
- **Selected final-review F-1/F-2:** Test a genuine owner-choice transaction failure using a normal trigger in the synthetic SQLite file (not a TEMP trigger confined to a different connection). The failure must roll back all writes, keep the choice pending and avoid reload state; removing the test trigger permits exactly one explicit successful retry. Gate environment fault arming through a small Debug-only selector that requires an explicit safe `uitest-*.sqlite` basename, rejects normal/missing/empty/traversal/absolute/invalid selectors, and ignores the environment hook when an explicit constructor databaseURL overrides storage selection. Direct unit-test arming on synthetic URLs stays unchanged. Cover the selector without opening the default owner store; existing isolated fault UI cases prove the valid path still works. No new fault framework, repository abstraction, production data-path change or SQLite migration.

### 4. Testable diagram-stage decisions

Correct the ambiguous multi-pattern `switch` so each relevant food-dot motion uses a filled treat only during lure and a hollow marker during empty-hand. Preserve absent food dots during verbal stages and existing object/hand/route/sound cues. Reuse the existing motion sets and stage policy; do not duplicate the exercise boundary table or rewrite geometry.

If direct rendering assertions require a helper, extract only the tiny drawing-decision value used by the actual view. Tests must exercise that decision, not a separate copy of the erroneous switch. Inspect representative lure, empty-hand and verbal screenshots after the fix.

## Risks / Trade-offs

- **Shared production hosting** → Use only the dedicated new static directory, subdomain vhost/symlink and target certificate configuration. Verify target absence and unchanged existing-vhost hashes, validate syntax before each graceful reload and smoke-check existing routes. Final plan/copy approval precedes implementation.
- **New TLS certificate and renewals** → Use existing Certbot account handling without exposing credentials, domain-specific webroot issuance and a renewal deploy hook scoped to that certificate. Do not silently accept new external terms/account creation; surface a blocker if interactive consent is required. Verify renewal configuration/scheduling and report dry-run limitations rather than claiming an untested renewal works.
- **R-2: Rollback after certificate issuance** → Keep an owned HTTP challenge-only vhost on the exact subdomain while making the public page unavailable; retain the target lineage/webroot and its certificate-specific syntax-check/reload hook, and verify challenge delivery after rollback. Before issuance, disabling only the new owned vhost is sufficient. Do not leave a retained renewal job without its route or disable the shared scheduler.
- **Hosting/email metadata despite local-only training** → Explain those separate channels accurately after provider selection; no broad “we/third parties never process anything” promise.
- **Database failure after an operation already committed** → Recover by reading committed state, not replaying the mutation; test the choice-follow-up branch explicitly.
- **Weak existing visual test** → Assert navigation after abandonment, reopen at 0/5, record a new rep, and verify old raw history in a separate persistence/model test rather than trusting screenshot names.
- **Shared AppModel/localization/UI-test files** → One sequential implementation owner; check current git state and active-change ownership before edits. Do not overwrite unrelated changes or broaden this into closing migration/care acceptance tasks.
- **App/site language drift** → Review PL/EN meanings together and test all new app keys; verify the static page in both languages at phone width. Do not claim full Dynamic Type support from these checks.

## Migration Plan

No SQL migration or content-resource/checksum refresh is expected. Preserve app identity, default database location and existing migration files. Add regression tests using synthetic existing history. Implement only after review/approval; the owner has requested page publication, with the exact target and safety plan now recorded in deployment.md. Verify real HTTPS URLs and native links after publication before accepting a release candidate. No uninstall/reset is a recovery or rollback mechanism; any app rollback must retain current-schema compatibility.

## Open Questions / Approval Gates

1. Public support/privacy email is approved as `info@chatty-pal.com` and publisher/company name as `ChattyTech Solutions`. Do not invent unprovided company registration/address details.
2. Owner-selected canonical URL is `https://pettrainer.chatty-pal.com/`; its DNS is already correct. Review `public-copy.md` and the exact new-vhost/certificate publication and rollback in `deployment.md`; do not invent hosting log retention or infer authorization to change unrelated routes or make the repository public.
3. Independent review completed; the owner selected R-1–R-3, their artifact/copy corrections were applied, and the owner explicitly approved local implementation (“tak dawaj”). Use `/opsx-apply prepare-public-release-basics` with the configured Flash Next route; if unavailable, report the blocker rather than substitute a model. The owner will switch VPN before later SSH/deployment work; do not reconnect or change VPN settings in the meantime.
