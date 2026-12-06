# Notes — prepare-public-release-basics

## Scope and approval

- 2026-11-01: Owner selected audit findings 1, 2, 3 and 4 for the preparation plan, then confirmed that the public privacy/support page does not yet exist and needs to be created.
- The selection is not approval of artifacts that did not yet exist. Application/site implementation awaits independent plan review, selection of any new review findings and explicit approval of the resulting plan.
- Owner explicitly supplied `info@chatty-pal.com` as the public support/privacy contact and `ChattyTech Solutions` as the company/publisher name. These are approved public page details, not credentials. Hosting/canonical URL were subsequently resolved below by the owner's explicit subdomain choice and SSH discovery; no unprovided registration/address details are established. Do not derive publishable details from repository paths, signing metadata, account settings or secrets. Ask one question at a time.
- Owner subsequently requested connecting through configured SSH and publishing the public page. This authorizes preparing a narrowly scoped page deployment, not app submission, repository publication, git pushes or changes to unrelated services. Final reviewed plan/page copy still require the workflow's approval before implementation.

## Read-only hosting discovery

- Public host reached successfully through the existing `swissIP` SSH alias with BatchMode and strict known-host checking. No private key, environment file, credential file or application database was opened. The unrelated compute/Git aliases were not contacted.
- Nginx and Docker are active. `/etc/nginx/sites-enabled/chatty-pal.conf` points to `/etc/nginx/sites-available/chatty-pal.conf`; its first HTTPS server serves `chatty-pal.com` and `www.chatty-pal.com` and currently has a root proxy location. Other blocks/services must remain untouched.
- Only allowlisted routing/log directive metadata was displayed; auth/header/private-key directives were not displayed. Selected config SHA256 at discovery: `dea2570b7cf884c9fc0a995f94b0cb27e6bac8682c780c6638405b0d3fcd1552`. This is a stale-state guard, not approval to overwrite future changes.
- Public HEAD checks: `https://chatty-pal.com/` returned 200; `https://chatty-pal.com/pettrainer` returned 404. `/var/www/html` contained the default Nginx index only. Recheck exact target paths and route collisions immediately before deployment.
- Initial `/pettrainer/` path proposal is superseded: the owner explicitly chose a NEW subdomain and confirmed the correct spelling `pettrainer.chatty-pal.com`. Do not publish at the old path or alter the existing root-domain config.
- Confirmed DNS: `pettrainer.chatty-pal.com` A points to the connected public host; no AAAA/CNAME was returned. No DNS change is required by current evidence.
- Proposed publication: `https://pettrainer.chatty-pal.com/` with `#privacy-pl`, `#privacy-en` and `#support` anchors, backed by `/var/www/pettrainer/index.html`, a NEW `/etc/nginx/sites-available/pettrainer.chatty-pal.com.conf` and matching enabled symlink. All four target paths (including the target certificate directory) were absent at discovery; recheck before writes.
- Existing public certificate covers only root/www/cms, not the new subdomain. Certbot is installed; a separate subdomain certificate is required. Use webroot issuance scoped to the new certificate, not an Nginx plugin that could rewrite unrelated vhosts. No existing certificate/private-key material is read by the assistant.
- Hosting retention/provider-specific practices have not been inspected or invented. Public copy distinguishes existing web-server request handling from app training storage and makes no no-log guarantee. Do not read unrelated projects or logging data to fill those details.
- Hosting memory query returned no entries; local fallback `openspec/memory/index.md` and `architecture.md` also contained no deployment facts. Server evidence above is current discovery, not durable memory.
- Later read-only preflight was blocked: two consecutive SSH connection attempts timed out on port 22, including a retry with a 20-second connect budget. Public root and CMS HEAD requests still returned 200. No cause was established; do not attribute this to server failure or any deployment, since no remote file/service changes have been made.
- Nginx syntax validation and Certbot renewal-scheduler checks did not run because the SSH connection failed. No static page upload, vhost edit, certificate request, reload, deployment or renewal verification has occurred.

## Independent review execution

- Direct subagent invocations failed before starting review because their arguments contained a bogus `sessionID` (`ses_`). This is an invocation failure, not evidence that the reviewer/model is unavailable.
- A fresh bounded read-only review completed through `opencode run --agent reviewer --format json` using the existing reviewer configuration (`openai/gpt-6.1-sol`), without overriding model/provider or adding a reasoning variant. Session `ses_e68c0a865ffeb5xk0ngPmuhOqZ`; findings recorded in review.md. The reviewer did not edit, delegate, use SSH, run tests/builds or read secrets.
- Review findings: R-1 (blocker, position-read failure must not create a fallback-context session), R-2 (blocker, post-certificate rollback must retain a valid renewal route or explicitly handle owned lineage), R-3 (optional, clarify Delete App versus Offload App), R-4 (optional, historical hosting uncertainty; notes already independently clarified during the review).
- The owner subsequently explicitly selected R-1–R-3. Corrected design/specs/tasks/deployment/public-copy for those IDs only; dispositions are in review.md. These are artifact/copy corrections, not application implementation or tested runtime fixes. The application, static-page implementation and remote server remain unchanged.
- Owner answered the SSH question: `swissIP` works when the owner switches VPN. Owner deferred VPN/connection until after local corrections. Do not retry SSH or change VPN settings now; the prior timeouts are not evidence of a server outage. Publication and remote verification remain pending.

## Explicit implementation approval and local handoff

- After R-1–R-3 artifact/copy corrections and strict validation, the owner answered “tak dawaj” to the explicit question approving implementation of audit points 1–4 locally while deferring publication until after VPN switching. This approves the corrected proposal/design/specs/tasks and public-copy/config for local implementation; it does not resume SSH/deployment or authorize App Store submission, commits or pushes.
- Use `prepare-public-release-basics`, schema spec-driven. The configured `/opsx-apply` command selects build with `swissquant-local/vision-flash`; loading the apply skill alone does not change the current planner model.
- Bounded assignment: one sequential Flash Next implementation owner owns local `site/`, focused About/config/navigation, session factory/model/views, diagram rendering, related PL/EN keys/tests, and this change's implementation notes/task evidence. No other agents write overlapping files. The owner must implement directly, not delegate further or invoke an implementation bridge. The orchestrator retains final independent review/reporting.
- Do not execute task 6.5, use SSH/SCP, issue certificates, change Nginx, change VPN, deploy, archive, commit or push in this local handoff. Task 6.5 and archive tasks remain pending. Public URL reachability/native external destination checks remain deferred even if local rendering/tests succeed.
- Routed the actual `opsx-apply` command through the documented session command API (the installed V2 run CLI has no `--command` flag). Created bounded worker session `ses_e68a6c7deffe8jdM4PWhbNDjAs` in this verified workspace, denied further delegation and direct SSH/SCP/SFTP/rsync/commit/push calls, and submitted the approved local-only assignment. API confirmed agent `build` and provider/model `swissquant-local/vision-flash`, with no model override or added reasoning variant.
- **Implementation blocked before any inference or file edit:** the worker completed with outcome failed, zero input/output tokens, error type `provider.transport`, and `getaddrinfo ENOTFOUND` for the configured Tailscale GPU hostname. This is not an application/test failure. No app/site files were created/changed, no XCTest/build/browser checks ran, and no SSH/VPN/deployment operation was attempted in this handoff.
- Do not substitute a model silently or keep retrying while the required network is unavailable. Ask the owner whether to enable the VPN for the configured implementation model or explicitly choose an alternative. Enabling VPN for the model would not resume the deferred remote deployment scope by itself.
- Owner subsequently asked to retry after restoring network access. The configured GPU hostname now resolves to its Tailscale address in a local DNS check. Resume the same approved `opsx-apply` worker on configured Flash Next; do not interpret restored connectivity as permission to resume SSH/publication or change models. DNS success alone is not proof of completed inference or implementation.

## Current-source evidence

- `SetModel.abandon()` retains an abandoned StoredSet; the dock still renders rep controls, while `SessionRepository.recordRep` rejects non-active sessions. Existing PL/EN visual-audit screenshots show the old 2/5 counter after abandonment; the test only attaches that state and does not assert a successful next action.
- `AppModel.makeSessionModel` swallows failures into nil and `SetView` then renders Color.clear; `SetDockView.writeFailed` is visible only within the verdict card.
- Release compiler warning at `StepDiagramView.swift:135`: the `where stage == .lure` condition applies only to `.toss`, not the preceding patterns. Empty-hand `.up`/`.down`/`.draw` must not keep a filled food dot.
- Root routes currently contain content only; the catalogue globe menu is intentionally language-only. Add a separate About entry rather than changing that prior decision.
- Existing specs were inspected: five archived capability specs and the active migration's local-training-storage/native-training-parity deltas. The latter already require committed-state recovery and consistent illustration cues; do not overwrite them or their unfinished acceptance checklists.

## Retrieved context

- CONV-002 consulted: navigation may lazily initialize a never-opened exercise, while partial/choice-pending sessions must remain intact. About/privacy reading must not initialize any exercise state.
- CONV-001/CONV-004 were returned but are not actionable here: no training/welfare advice is being rewritten. Keep public copy PL/EN-aligned without claiming professional endorsement.
- Earlier audit also consulted PIT-003 (UI lookup/cold-start budget), PIT-006 (fixed fonts) and PIT-002 (calendar). Only PIT-003 informs this verification; the latter two correspond to deliberately deferred scope.

## Baseline verification, not implementation evidence

- Before proposal: unsigned generic-device Release build passed with the diagram condition warning and an unrelated unused EmptyView warning.
- 87 targeted unit tests passed; four targeted UI tests passed on iPhone 16e simulator / iOS 26.3.1. Selected PL/EN screenshots were inspected. Green existing tests did not prove post-abandon recording worked.
- Initial iPhone 17 simulator launch failed with Mach error -308 and timed out; the subsequent verified-destination run passed. No physical-device, signed-archive or App Store Connect verification was performed in the audit.
- `openspec validate migrate-to-native-swift --strict` and `openspec validate add-hygiene-care-section --strict` passed in the audit; this does not close their pending review/visual tasks.

## Design decision

- Prefer dismissing to the catalogue after committed abandonment over immediately creating a fresh set: one clear success state, no follow-up write whose failure could strand the screen. Reopening uses existing lazy session creation. Failed abandonment does not navigate away.
- A public privacy page is not the privacy manifest, and local-only storage does not remove the need for the public/in-app policy link. Do not promise that the hosting provider collects no request metadata or that OS backup/diagnostic services never run.

## Local implementation evidence — 2026-11-01 (approved Flash Next worker)

Route confirmation: this handoff ran as agent `build` on `swissquant-local/vision-flash` (Flash-Next NVFP4), no model/provider substitution, no `opencode-implement` bridge, no recursive delegation. Work was sequential: site/About/localization → session recovery → diagram → integration.

### Implementation decisions

- **Site**: `site/index.html` is one self-contained file (inline CSS, system font stack, 0 scripts, 0 `<src>` references, 0 forms). Both languages are complete sections on one page with a jump nav, because anchors `#privacy-pl`, `#privacy-en` and `#support` are the contract the native links use. `site/README.md` states explicitly that the page is **not published**, forbids implying deployment, and requires re-dating both `<time>` elements at real publication. Approved copy is verbatim from `public-copy.md`; no address/registration/provider/retention facts were invented.
- **Configuration**: `Pettrainer/App/PublicConfig.swift` holds the approved publisher, contact and canonical URLs as a typed value (not `.env`, not translations). About renders the email/publisher `Text(verbatim:)` so the disclosure can never be reworded by a translation, while the labels around it are localized.
- **About entry**: a separate `ToolbarItem` next to the globe `Menu`, which stays language-only; plus a link inside `StorageRecoveryView` so contact survives storage failure. `AboutView` holds no repository reference at all — it cannot initialize exercise state even by accident.
- **Navigation**: a focused `EnvironmentValues.popToRoot` seam owned by `RootView`'s `NavigationStack`. `dismiss()` alone would return a guide- or problem-entered exercise to that screen, not to the catalogue, which the approved spec requires after committed abandonment.
- **Outcomes, not booleans**: `SetModel.ActionOutcome` = `.committed | .failed | .committedNeedsReload`. `ProgressRepository.applyOwnerChoice` returning `false` means the choice row already exists, i.e. committed — so that path (and a failing follow-up read) goes to reload recovery instead of replaying; `reloadState()` only re-reads. The abandoned/awaiting-choice dock is replaced entirely in reload recovery (pips included, because they describe the set the choice closed).
- **R-1**: `makeSessionModel` is now `throws`; the position read propagates before `resumableSet` is reached, and the lazy first-open seed remains inside `ProgressRepository.position`. The step-1/starting-environment substitution is gone.
- **Fault seam**: one small typed `SessionFault` enum (one-shot, consumed at its real call site) plus `PETTRAINER_FAULT` launch arming for XCUITest, compiled out of Release. No repository protocol, no `Any` escape — the SQLite transactions stay authoritative and the 0–5/cancelled/unfinished verdict rules were not touched.
- **Audit 4**: extracted the actual drawing decision into `StepDiagramMarks.dotPaint/showsArrow/spoke` and let `StepDiagramView` consume it, replacing the ambiguous `case .up, … .toss where stage == .lure` pattern-list. Geometry, coordinates, mark membership and `LureStages` boundaries are unchanged; the Release compiler warning at the old line 135 is gone.

### Traps found and fixed during verification (not shipped bugs)

- Raw-dump row needles must use the column name: `dog_id=…`, not `dog=…`. The first draft matched nothing, which made four isolation assertions **vacuously green**; the same-dump equality caught it.
- Verdict arithmetic: undoing a rep before adding two more changes the hit count (5 hits = push, not stick). The assertion was corrected to the behaviour, not to the implementation's convenience.
- Incremental `xcodebuild` executed an **outdated AboutUITests binary** after edits (the failure message named assertions that no longer existed in source) — the PIT-005 clean rebuild was required before the result could be trusted.
- XCUITest: SwiftUI `Menu` rows render as **Buttons** ('Match system', 'Polski', 'English'), not `staticTexts`; the first menu assertion failed on that alone. It is now a differential check (the button set the menu *adds* must be exactly the three language options), which also cannot be fooled by the toolbar's own About item.
- `XCUIElement.ElementType` cases are singular (`.button`, `.staticText`); the plurals are query properties.
- The compiled `.lproj/Localizable.strings` files are UTF-16: `grep`/`sed` reported "missing keys" until read with `plutil -p`.

### Checks actually run (iPhone 16e simulator 4FE22130-A159-4843-997B-FE6132A73C73, verified installed and booted; shared scheme `Pettrainer`, `CODE_SIGNING_ALLOWED=NO`)

Focused unit classes (first pass exposed my own test bugs, second pass green):

| Run | Result | Detail |
| --- | --- | --- |
| `DerivedData/rr-focused-2.xcresult` | exit 65, 39 passed / 5 failed | all five failures in the new `SessionRecoveryTests` — see the two traps above |
| `DerivedData/rr-focused-3.xcresult` | **TEST SUCCEEDED**, 44/44, 0 failures | SessionRecoveryTests 10, AboutIsolationTests 6, IllustrationContractTests 11, StringsTableTests 12, PuppyIsolationTests 5 |
| `DerivedData/rr-regress-1.xcresult` | **TEST SUCCEEDED**, 64/64, 0 failures | SessionRepository 20, Progression 16, VerdictRules 11, SetState 11, CareState 3, CareIsolation 3 |

Focused UI classes:

| Run | Result | Detail |
| --- | --- | --- |
| `DerivedData/rr-ui-recovery-1.xcresult` | SessionRecoveryUITests 6/6 passed; AboutUITests 3/4 | the fourth failed on `Menu` rows being Buttons, not `staticTexts` |
| `DerivedData/rr-ui-2.xcresult` | VisualAudit states EN + PL passed with the new post-abandon assertions; LaunchSmoke language-switch passed | About menu check still failed (wrong container) |
| `DerivedData/rr-ui-3.xcresult` | exit 65 — **stale binary**, not a product failure | failure text quoted assertions that no longer existed in source (PIT-005) |
| after `xcodebuild clean` + rebuild: `DerivedData/rr-ui-4.xcresult` | **TEST EXECUTE SUCCEEDED**, AboutUITests 4/4 | |
| `DerivedData/rr-diagram-stages.xcresult` | killed (my helper looked for the verdict label among buttons) | superseded, left on disk untouched |
| `DerivedData/rr-diagram-stages-b.xcresult` | **TEST EXECUTE SUCCEEDED**, DiagramStageCueUITests 2/2 | 11 attached stage screenshots |

Screens actually inspected (exported from the .xcresult attachments, phone width):

- Audit 4 on rendered pixels: `sit` step 1 lure = filled treat; step 6 = **hollow ring** at the same position (the pre-fix bug kept a filled treat here); step 9 verbal = no food marker plus voice arcs; `wait` step 4 bowl = object dot still present with its two-way arrow. The stage fade now matches the copy on the same screen.
- Audit 1: `about-polski` and `about-english` show the four disclosure blocks, publisher *ChattyTech Solutions*, the mail address and the external-link labels with ↗; `about-under-storage-recovery-pl` proves the entry survives a storage that never opened; `language-menu-unchanged` shows globe + separate ⓘ.
- Audits 2–3: `b1-load-failure-pl` shows the localized error with *Spróbuj ponownie* / *Wstecz* and **no** rep controls; `b2` resumes 2 z 5 after retry; `b3` shows the failed-rep line with the counter at 0, `b4` shows 1 after the explicit retry; `b5-committed-choice-reload-state` replaces the whole dock with *Reload*, `b6` lands on step 2/10 at 0 of 5; `a4`/`a5` land on the catalogue, including the guide-entered path.

Static page (local loopback `http://127.0.0.1:8731` served from `site/` for inspection only — **not** a publication step): at 390×844 both language sections render without horizontal overflow; 0 scripts, 0 `src=` references, 1 inline stylesheet, 0 forms, 7 `mailto:` links; anchors `#privacy-pl`, `#privacy-en`, `#support` each land their section at the top; the PL/EN Delete App vs Offload App wording and both footer `<time>` dates are visible; the browser console was empty and the network log contained exactly one request, the document itself.

Unsigned generic-device Release (`xcodebuild -destination 'generic/platform=iOS' -configuration Release CODE_SIGNING_ALLOWED=NO build`): **BUILD SUCCEEDED**, 0 errors; the only warning is the pre-existing unrelated `SetupSceneView.swift` unused-`EmptyView`. The former `StepDiagramView` ambiguous-`where` warning is gone (0 occurrences in the log). Inspected `DerivedData-release/Build/Products/Release-iphoneos/Pettrainer.app`: identity `com.mateuszkrupa.pettrainer`, version 1.0.0 (2), `MinimumOSVersion 16.4`, `pl.lproj` + `en.lproj`, `PrivacyInfo.xcprivacy` present; `plutil -p` confirms the new About/recovery keys with the exact PL/EN values in both compiled tables; `strings` finds the canonical host 4× and `PETTRAINER_FAULT` **0×**, so the Debug-only fault seam is absent from the release binary.

### Checks deliberately not run (no claim made)

- `https://pettrainer.chatty-pal.com/` reachability, certificate, and the native links' real destinations — publication stays deferred with task 6.5; the local loopback inspection proves only that the authored file renders.
- Physical-device lifecycle/update-preservation, signed archive, TestFlight, App Review; the Release build is unsigned and device-generic only.
- Full XCTest/XCUITest suites (targeted classes only, per project rules); no database reset or uninstall was used as a recovery step at any point.
- Task 6.4 (`openspec validate --strict` plus independent final review) belongs to the orchestrator and was not run or marked here.

### Final re-run on the shipped source (authoritative)

Because the first green unit pass predated two late production edits (the
reload-recovery dock restructure and the kebab-case `SessionFault` raw values),
the focused classes were run again against the final source with
`-resultBundlePath DerivedData/rr-final-unit.xcresult`:
SessionRecovery 10 + AboutIsolation 6 + IllustrationContract 11 + StringsTable 12
+ PuppyIsolation 5 + SessionRepository 20 + VerdictRules 11 + SetState 11 +
Progression 16 → **TEST SUCCEEDED, Executed 102 tests, with 0 failures**, and no
`StepDiagramView` warning in that log. Every UI run listed above already executed
on this same final production code. The inspected `DerivedData-release/` bundle
directory was removed after the identity/localization/manifest/`strings` checks;
its verdict (**BUILD SUCCEEDED**, 0 errors) stands above.

## Orchestrator final verification and independent review

- Flash Next completed its bounded local assignment and returned the changed-file/check report. The orchestrator independently read `DerivedData/rr-final-unit.xcresult`: **102 passed, 0 failed, 0 skipped** on the verified iPhone 16e / iOS 26.3.1 simulator. `git diff --check` and `openspec validate prepare-public-release-basics --strict` passed.
- Historical UI bundles must not be summarized as entirely green: `rr-ui-recovery-1.xcresult` contains 9 passing tests and one failing About-menu test; `rr-ui-2.xcresult` contains 3 passing tests and one failing About-menu test. The later `rr-ui-4.xcresult` is 4/4 passing; `rr-diagram-stages-b.xcresult` is 2/2 passing; `rr-regress-1.xcresult` is 64/64 passing. Those summaries were inspected, not rerun by that inspection.
- To give final combined UI evidence rather than relying on passing subsets of historical failed bundles, the orchestrator ran a fresh selected UI pass in `DerivedData/orchestrator-final-ui.xcresult`: **15 passed, 0 failed, 0 skipped**, iPhone 16e / iOS 26.3.1. This includes all SessionRecoveryUITests (6), AboutUITests (4), DiagramStageCueUITests (2), both strengthened VisualAudit language-state cases (2), and the language-switch smoke case (1). The summary was read after xcodebuild completed, not inferred from truncated output or a passing subset. A separate fresh unsigned generic-device Release build also passed, detailed below.
- Independent final read-only reviewer session `ses_e678fad70ffe4JMskQGi5f2np3` reported **no blocking local findings**, with optional low-severity F-1 (direct failed-choice-transaction retry test) and F-2 (gate Debug environment faults on validated isolated test storage). See final-review.md. Owner selection remains pending; no review-driven code/test changes have been applied for these IDs.
- Existing `openspec/workflow.md` modifications appeared during the implementation and are unrelated owner/concurrent work. They were read as current instructions, excluded from this change's review findings and not overwritten/reverted.
- Remote publication, real external-destination/TLS checks, physical-device testing and archive remain unperformed/deferred. No SSH/VPN/server operation, commit or push was performed during local implementation/final verification.
- The orchestrator's fresh generic-device Release verification completed successfully (real exit 0), DerivedData `/private/var/folders/fw/ds_p111d3sg1nh82zm__55fh0000gn/T/opencode/pettrainer-final-release-j3pge8h9`. Product metadata: `com.mateuszkrupa.pettrainer`, 1.0.0 (2), minimum iOS 16.4, SDK iphoneos26.2; one privacy manifest, PL/EN string tables, and no `PETTRAINER_FAULT` bytes in the Release executable. Only the pre-existing unrelated unused-EmptyView warning appeared; no stage-condition warning. This was an unsigned build, not archive/signing/device installation or upload.
- The orchestrator inspected the actual PL/EN About screenshots exported from `rr-ui-4.xcresult`, plus the step-6 hollow-marker and step-9 verbal/no-food screenshots from `rr-diagram-stages-b.xcresult`. Selected mobile web screenshots had also been inspected earlier. These are rendering checks, not proof of a disconnected device or live external destinations.
- Independent static-page checks passed: required unique language/support anchors, approved canonical host/mail links, no scripts/forms/src assets/remote stylesheets. All 141 String Catalog keys have both PL and EN localizations. These checks read local files and did not access the public website.

## Approved local follow-up — F-1 and F-2

- After the 102-unit / 15-UI / fresh Release results and optional final-review findings were presented, the owner explicitly approved both F-1 and F-2 (“tak zrob tak”). Tasks 6.7–6.9 capture that bounded follow-up. This does not resume SSH/publication or approve unrelated changes.
- F-1 uses an ordinary SQLite trigger in the synthetic fixture file so it affects the model's separate connection; a TEMP trigger on the fixture connection would not exercise the model transaction. Preserve raw reps/context/history and prove failed transaction versus committed-follow-up recovery are distinct.
- F-2 uses a Debug-only, pure launch selector with an explicit safe `uitest-*.sqlite` basename. Constructor databaseURL overrides do not consume an environment fault; direct typed unit-test arming remains available for synthetic databases. This avoids opening the normal database just to test that the default path is protected, while the existing isolated fault UI cases cover the accepted launch path.
- Retrieve/context pack for this follow-up: PIT-005 (clean only if output proves stale test binaries) and PIT-003 (existing UI identifiers/label predicates, cold-launch budget). Preserve the owner's unrelated workflow.md edits and all prior implemented changes. One sequential Flash Next owner handles only the selected files; orchestrator retains independent review.

## Follow-up implementation (F-1, F-2) — local only

Route: agent `build` on `swissquant-local/vision-flash` (Flash-Next NVFP4), one
sequential owner, no delegation, no implementation bridge, no commit/push/archive.
Files owned and touched: `Pettrainer/App/AppModel.swift`,
`Pettrainer/App/SessionFault.swift`, `PettrainerTests/SessionRecoveryTests.swift`,
new `PettrainerTests/SessionFaultLaunchTests.swift`, and this change's
`tasks.md`/`notes.md`. No UI, string, site, Domain, Data, migration or content
file was edited; the unrelated owner edit to `openspec/workflow.md` is untouched;
no other active change was modified. The prior 102-unit/15-UI/Release baseline was
not re-run or redesigned.

### F-1 — the choice transaction itself (`PettrainerTests/SessionRecoveryTests.swift`)

New `testRejectedChoiceTransactionKeepsThePendingChoiceAndRetryAppliesOnce` plus a
`rejectChoiceWrites(_:)` helper, both reusing the existing `makeModel`/`seedHistory`/
`rawDump`/`count` fixture helpers on the same temporary SQLite file.

- The rejection is a **normal** (file-persistent) `CREATE TRIGGER … BEFORE INSERT ON
  session_choice BEGIN SELECT RAISE(ABORT, …); END;`, executed on a separate fixture
  connection. It had to be normal, not `TEMP`: `AppModel` writes on its own
  connection and a TEMP trigger exists only on the connection that created it, which
  would have made the test green while testing nothing. The `.failed` assertion is
  itself the proof the trigger was visible to the model's transaction.
- Rejected attempt asserts `.failed`, `awaitingChoice` still true,
  `needsStateReload == false` (a rolled-back choice must never enter the committed-choice
  reload state), the on-screen position unchanged, and a full `rawDump()` equality
  across `dog`, `session`, `rep`, `session_choice`, `position`, `context_progress`,
  `mastery` — i.e. the repository's `ROLLBACK` really discarded the earlier
  `context_progress`/`position` writes of the same transaction.
- After `DROP TRIGGER` the explicit retry asserts exactly one `session_choice` row,
  exactly the intended move (`step_ordinal = advancedStep - 1`, same environment), one
  newly opened active set, unchanged `rep` and `mastery` tables, unchanged dog-b
  `session`/`mastery` rows, and that the catalogue republished the same committed step.
- No production repository, progression or verdict code was changed for this.

### F-2 — Debug launch selector (`Pettrainer/App/SessionFault.swift`, `AppModel.swift`)

New `#if DEBUG`-only pure `SessionFaultLaunch`:
`fault(databaseURLOverride:environment:)` + `isTestDatabaseName(_:)`. It reads only
the dictionary and URL value it is given, never `ProcessInfo`, and opens nothing.
Armed only when all hold: no constructor `databaseURL` (a code-selected store
supersedes the environment name, so the environment cannot authorize a fault against
it), a non-empty `PETTRAINER_FAULT` that maps to a known `SessionFault` raw value,
and `PETTRAINER_DB_NAME` that is a plain `uitest-<stem>.sqlite` basename — not empty,
not `AppDatabase.fileName`, with a non-empty dot-free stem drawn from a whitelist of
alphanumerics, `_` and `-`, so no separator, backslash, absolute path, traversal,
whitespace, control character or hidden extra extension can pass. `AppModel.init`
now calls the selector instead of accepting the raw environment value; typed
`armSessionFaultForTests` on synthetic fixtures is unchanged, and the failure
semantics are unchanged (an unusable launch simply arms nothing).

`PettrainerTests/SessionFaultLaunchTests.swift` (4 cases, new file, picked up by the
project's file-system-synchronized test group) covers all five known fault values
with a valid name, 19 rejected name shapes, 10 rejected fault-value shapes, and the
constructor-override combination — asserting the override URL is never created on
disk, so validating the configuration touches no database, least of all the owner's.

### Checks run for the follow-up

Destination re-verified before the runs: iPhone 16e `4FE22130-A159-4843-997B-FE6132A73C73`,
Booted, iOS 26.3.1. All `xcodebuild` invocations used `-quiet` with output redirected
to a log file (no truncating pipe), the real exit status was echoed, and each result
bundle was read back with `xcresulttool`.

| Check | Command scope | Result |
| --- | --- | --- |
| Focused unit (`DerivedData/f12-unit-1.xcresult`, log `DerivedData/f12-unit-1.log`) | `SessionFaultLaunchTests` + `SessionRecoveryTests` + `SessionRepositoryTests` + `AboutIsolationTests` | exit **0**; bundle summary **32 passed / 0 failed / 0 skipped**; per class: SessionRecovery 11 (10 existing + the new F-1 case), SessionRepository 11, AboutIsolation 6, SessionFaultLaunch 4 |
| Selected UI fault cases (`DerivedData/f12-ui-faults-1.xcresult`, log `DerivedData/f12-ui-faults-1.log`) | only `testLoadFailureOffersRetryAndBackAndNeverShowsTrainingControls`, `testFailedRepKeepsTheCounterAndRetryRecordsExactlyOnce`, `testCommittedChoiceWithFailedFollowUpOffersReloadOnly` | exit **0**; bundle summary **3 passed / 0 failed / 0 skipped** — the accepted `uitest-recover-*.sqlite` + fault launch path still reaches each recovery branch after F-2 |
| Unsigned generic-device Release (`-destination 'generic/platform=iOS' -configuration Release CODE_SIGNING_ALLOWED=NO build`, derivedData `/private/var/folders/fw/ds_p111d3sg1nh82zm__55fh0000gn/T/opencode/pettrainer-f12-release-a1`, log `DerivedData/f12-release-1.log`) | final sources | exit **0**, 1 warning total — the pre-existing unrelated `SetupSceneView.swift` unused-`EmptyView`; `strings -a` on the built `Pettrainer.app/Pettrainer`: `PETTRAINER_FAULT` **0**, `SessionFaultLaunch` **0**, `uitest-` **0**, while the legitimate non-Debug `PETTRAINER_DB_NAME` selection appears **1** |
| `openspec validate prepare-public-release-basics --strict` | this change | exit **0** (“Change 'prepare-public-release-basics' is valid”) |
| `git diff --check` | tracked files | exit **0** (clean); the two new untracked test/source files were checked separately by script — no trailing whitespace, no tabs |

No full-suite rerun, no unrelated About/diagram/audit UI walk, no repeated Release
build, and no database reset or uninstall was used. PIT-005 was not triggered: no
run disagreed with source, so nothing was cleaned.

### Checks not run (no claim made)

Task 6.9's independent follow-up review belongs to the orchestrator and was not
performed or claimed here; publication/SSH/TLS work (task 6.5), physical-device and
iOS 16.4 runtime behaviour, signed archive/upload and archive (7.1–7.2) remain
unperformed.

## Orchestrator closure of F-1/F-2

- Independently read final follow-up summaries: `DerivedData/f12-unit-1.xcresult` **32 passed / 0 failed / 0 skipped** and `DerivedData/f12-ui-faults-1.xcresult` **3 passed / 0 failed / 0 skipped**. These focused post-change runs supplement, not replace or add unique counts to, the prior 102-unit/15-UI baseline.
- Verified the post-change Release product identity/minimum OS and absence of `PETTRAINER_FAULT`, `SessionFaultLaunch` and `uitest-` markers; executable timestamp is newer than the changed app sources. An initial log-marker assertion was unsuitable because `xcodebuild -quiet` does not emit a BUILD SUCCEEDED banner. That was an observer/check assumption, not a build failure. The orchestrator then actually reran the unsigned generic-device Release command against the final sources using the owned `pettrainer-f12-release-a1` DerivedData and obtained real exit **0**.
- Independent follow-up reviewer `ses_e67365de6ffeq8K8DNczf5xlhn` (`openai/gpt-6.1-sol`) compared the incremental snapshot diffs/new tests and confirmed **F-1 and F-2 addressed; no new blocking or optional in-scope findings**. It did not run tests/builds or mutate anything. Its resolution is recorded in final-review.md.
- Local implementation and selected review fixes are complete. Only the separately deferred publication task 6.5 and reflection/archive tasks 7.1–7.2 remain; do not infer SSH/deployment permission from this closure. No commit, push, archive, live-policy-link verification or physical-device/signing check was performed.

## Owner resumed publication — fresh read-only preflight

- The owner explicitly resumed SSH/publication after local completion and confirmed domain pointing. This authorizes only the approved task 6.5 / deployment.md scope for `pettrainer.chatty-pal.com`; native app upload, commits/pushes, archive, unrelated vhosts/containers and VPN changes remain outside scope.
- Fresh public DNS: subdomain A resolves to the approved server; no AAAA/CNAME returned. SSH through existing `swissIP` with BatchMode/strict known-host checking succeeded; remote cwd is `/root`.
- Dedicated static directory, available/enabled subdomain config and certificate lineage remain absent, so no existing target is being overwritten. Existing vhost file metadata was inspected without displaying file contents. No server-side write, reload or certificate request has been performed.
- `nginx -t` exited 0; `certbot.timer` is enabled and active; Certbot is installed. Fresh public root/CMS and container baselines must still be captured/rechecked immediately before actual deployment, as specified in deployment.md.
- Hosting memory query returned no workflow entries. Used local fallback `openspec/memory/workflows.md` (no hosting-specific entry) and the reviewed local deployment.md instead of inventing infrastructure facts.
- The configured Flash Next GPU hostname currently fails local DNS resolution even though public SSH is reachable. Do not silently switch implementation model or proceed on a planner model; ask the owner to restore VPN/model access or explicitly choose an alternative. No private keys, environment files, credentials or application data were read.
- In response to that explicit choice, the owner instructed the current assistant to perform deployment directly (“zrob to sam”). This selects the current assistant as the alternative for the approved bounded server/public-page deployment; no further agents, model-routing/config changes, native-code changes, VPN changes, app upload or wider infrastructure work are authorized.
- Publication date check: both authored HTML time elements already read 2026-11-01, the actual local publication date. Approved local page SHA256 before upload: `d18ec3535bda68d25d5eac55f195770de7984644a84b4a8c48321ab48f64c564`. No policy-copy/date edit was necessary.

## Publication completed — 2026-11-01

- Current assistant performed the owner-requested deployment directly after explicit alternative selection. No further implementation agent, native-code edit, VPN change, commit, push, archive or app upload was used. New authored vhost templates are under this change's `deploy/`; only `site/index.html` was uploaded, not the repository or README.
- Remote writes were bounded to `/var/www/pettrainer/`, the new `pettrainer.chatty-pal.com.conf` available config/enabled symlink, and Certbot-managed target certificate/renewal state. Target absence and unchanged existing vhost hashes were guarded before writes; config creation was exclusive and later owned-config replacement atomic. Syntax validation preceded graceful Nginx reloads; no service/container restart was requested.
- Public HTTP challenge probe returned the exact expected content and bootstrap root returned404. Separate production certificate issuance succeeded for the exact subdomain using the existing account and webroot (no Nginx-plugin rewrite, new terms flags or credential/private-key-file reads). Leaf expiry: **2027-01-30 21:30:59 GMT**. A target-specific persisted hook validates Nginx before reload; unrelated directory hooks were disabled for manual Certbot operations.
- Final public proof: HTTPS200 with normal trusted hostname/chain verification, negotiated TLS1.3, HTTP301 to the canonical HTTPS hostname, exact authored/published SHA256 `d18ec3535bda68d25d5eac55f195770de7984644a84b4a8c48321ab48f64c564`, correct PL/EN/support anchors and mailto contact, no scripts/forms/remote assets or response cookie. Missing/hidden paths returned404. HTTP challenge routing remained valid after enabling TLS, and the owned random probe was removed after verification.
- Renewal: verified existing staging account metadata without reading credentials; target renewal uses production ACME, webroot `/var/www/pettrainer` and `/usr/sbin/nginx -t && /usr/bin/systemctl reload nginx`. Initial dry-run exceeded the180-second wrapper budget and was not counted as passing. A bounded retry with `--no-random-sleep-on-renew --run-deploy-hooks --no-directory-hooks` completed with **exit0, all simulated renewals succeeded**, including the scoped syntax-check/reload hook. Certbot's “hook ran with error output” label referred to Nginx's successful syntax message on stderr, not a failing hook. The shared Certbot timer remained enabled/active with a next scheduled run.
- Non-interference: all **seven existing vhost SHA256 fingerprints** were unchanged, all **three existing chatty-pal app-container IDs/start times** were unchanged, Nginx remained active and syntax-valid, and root/CMS both returned200 from independent public requests. No existing vhost, DNS record, app container, unrelated certificate or global renewal hook was modified.
- Production page was also opened successfully in an isolated browser context; the configured native URL strings point to this exact public host and existing anchors. No new physical-device/Safari handoff test was run. Screenshot creation here was a browser tool artifact, not another application test suite.
- Evidence directory: approved temporary `pettrainer-server-deploy-qsdj4u79` (baseline, issuance/activation, public proof, dry-run and final server metadata). Rollback was not invoked or simulated after issuance; the reviewed challenge-only rollback template remains available. Website deployment is complete; only optional reflection/archive and the separately authorized future native distribution process remain. The native app has not been published to TestFlight/App Store by this change.

## Owner resumed native distribution — TestFlight only

- After the next steps were explicitly described as preparing/sending the final TestFlight build and later App Review, the owner instructed “rob dalej”. Proceed with signed archive/export/validation/TestFlight upload of the approved current app; do not submit to App Review, change store/legal/pricing metadata or publicly release the app in this stage. Do not rerun unit/UI suites or change app source to distribute the already-verified build.
- Workflow memory query returned no entries; retrieved the local fallback DISTRIBUTION.md (existing signing/export/altool procedure). Shared scheme ArchiveAction is Release and does not run TestAction. The documented upload key exists; its contents were not read by the assistant. Apple tooling handles credentials/signing normally; no keychain/credential/config reset is authorized.
- Read-only authenticated Apple API lookup matched `com.mateuszkrupa.pettrainer`. Recent app-wide build numbers included 1–8, so request build **9**, marketing version **1.0.0**, via xcodebuild CLI override rather than editing project source. App Store Connect authentication was generated/handled in process memory through altool; no private-key/JWT contents were displayed or saved. Export retains the documented automatic build-number management; inspect the final IPA before reporting its actual build.
- Dedicated ignored release directory: `build-archive/testflight-20261102-120446-7ua69jnh`, with a 130-file app/project input fingerprint manifest and public ExportOptions.plist. Existing archives and unrelated owner changes are preserved; no commit/push/OpenSpec archive or database reset is authorized. Distribution success and Apple processing/tester availability must be reported separately.
- Signed Xcode archive completed with real exit0, Release configuration, version **1.0.0 (9)** via CLI override. `codesign --verify --deep --strict` passed; all 130 app/project input fingerprints remained unchanged; no XCTest bundles or `PETTRAINER_FAULT` marker were in the archived app. Only the pre-existing unrelated SetupSceneView warning appeared. No XCTest/UI tests ran. App Store IPA export has been started; do not claim export/upload success before its result.
- App Store IPA export completed with real exit0. The exported IPA remains **1.0.0 (9)**, SHA256 `980b535e5798429d0a455fbf73113dbaddb3fa897359fe625dd3ce14b1bf1e9d`. Final extracted payload passed signature verification; distribution entitlements have `get-task-allow=false` and `beta-reports-active=true`. PL/EN tables and privacy manifest are present, while test bundles, fault environment hook and sensitive/data-file extensions are absent. An initial local inspection helper had a syntax error before performing any work; the corrected helper passed without modifying source/archive. Apple package validation is in progress; no upload/processing/tester-access success has been claimed yet.
- Apple package validation completed with **exit0 / VERIFY SUCCEEDED with no errors**. Before starting upload, the IPA hash and all 130 source-input fingerprints still matched their archived values. TestFlight binary upload was then started with the documented altool API-key flow; no App Review submission or metadata change was requested. Upload and processing results are still pending at this point.
- Binary upload completed with **exit0 / UPLOAD SUCCEEDED with no errors** for **1.0.0 (9)**. Delivery UUID: `471d0b07-be81-4525-a19c-15fc1883c6f7`; transferred IPA bytes: 1,206,076. The native altool `--build-status --wait` check was started for this delivery. Successful transfer is not yet a claim of completed Apple processing, tester assignment or public App Store availability. No unit/UI tests, group/metadata writes, commit/push or public submission occurred in this phase.
- Apple processing completed: altool `--build-status --wait` exited0 and returned **VALID** for the exact delivery UUID. A scoped read-only App Store Connect API lookup confirmed the same build9 / delivery ID is unexpired and **VALID**, with `internalBuildState=IN_BETA_TESTING` and `externalBuildState=READY_FOR_BETA_SUBMISSION`.
- Existing internal group `chatty-pet` has access to all builds. No tester personal details were queried, and no tester/group membership, external Beta App Review or public App Review submission was modified/created. The build-related groups endpoint returned403; no explicit per-build membership claim is based on that endpoint. Internal beta state and the group's all-build access were confirmed separately. External distribution remains a separate decision.
- Final distribution outcome: approved app **1.0.0 (9)** is uploaded, processed and in internal beta testing. Archive/IPA/signing/validation/upload/processing evidence is retained in the ignored release directory. No app source, version setting on disk, database, website/server, Node/NVM configuration, unit/UI suite, git commit/push or OpenSpec archive was changed/run for this distribution phase. Physical iPhone update/history preservation and public-store preparation/review remain for later; advise updating through TestFlight without uninstalling.

## App Store preparation decisions

- Owner confirmed that the initial public release is **free**. Do not add purchases, subscriptions, paywalls or unlock conditions for this release.
- Owner also explicitly confirmed worldwide App Store availability, not Poland-only. Prepare the global availability choice, but do not invent regional registrations, submit unconfirmed legal declarations or bypass territory-specific requirements. Price/availability decisions are confirmed; DSA/agreements and any additional regional compliance remain to be checked before submission.
- The owner mentioned a possible future price change or “buy me a coffee” support. This is future consideration, not authorization to implement payment links/IAP or change training-content access now. Any later support feature needs its own approved scope and current Apple-policy check; existing content remains unrestricted.
- The preceding store-readiness inspection was read-only: draft version1.0 is PREPARE_FOR_SUBMISSION, no build attached, only en-GB listing with empty description/keywords/support and no screenshot sets, missing copyright/primary category/privacy URL; age declaration exists and app info displays4+. App Privacy, availability/pricing, DSA/agreements and reviewer-contact completeness were not confirmed. No store fields or submission were changed by that inspection.
