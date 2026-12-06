# Planning notes

- Owner selected audit R-1–R-7 and explicitly reinforced non-diagnostic wording: say a symptom pattern **may** indicate separation anxiety, not that it establishes it. This is selection of work, not permission to skip the reviewed proposal/implementation gate.
- Retrieved CONV-004 and CONV-001: use tentative attribution and positive/negative per-locale checks; explicitly compare every changed PL welfare field with EN. No generic replacement of topic titles or weakened urgent referrals.
- Current evidence: 57 content resources enumerated/JSON parsed; all 14 behaviour, 7 care and 5 puppy records contain urgent/professional PL+EN fields. A scoped comparison of 62 content/UI inputs to the build-9 source manifest found no differences. This is structural/current-byte evidence, not a new clinical, legal, XCTest or simulator certification.
- Active release/care/migration changes and their dirty files predate this follow-up. No app/site/test source edits, builds, deployments, commits or uploads are authorized by planning. Existing tests and Release evidence are not evidence of these proposed future corrections.
- Optional exercise-owned safety text was chosen because session re-entry can start at any step and descriptions/troubleshooting can be hidden. A single validated bilingual root field is smaller than repeated per-step notes and avoids medical wording in UI switches. No persistence migration is needed.
- Missing privacy facts are explicit in privacy-facts.md. Safe app corrections can be implemented after approval without falsely completing privacy tasks. Public-file policy edits requiring unknown facts must wait; an internal draft can remain with the change instead.
- Earlier planner/reviewer tool invocations were malformed by the orchestrator: they supplied fabricated continuation session IDs instead of omitting that optional argument for a new agent. This was an invocation error, not evidence that the review service/model was unavailable. The main planning session generated artifacts directly; no successful delegated plan or independent reviewer pass was claimed.
- `openspec validate clarify-training-safety-and-privacy --strict` passed for the generated proposal/design/two specs/tasks/fact checklist. At planning completion only this new change directory had been written; no application, public-site or test implementation had occurred.
- The owner subsequently explicitly approved implementing this plan and then instructed the assistant to continue. Unknown privacy facts, live publication, binary upload, App Review, insurance and professional legal/veterinary review remain separate gates. On resumption, independent review was started via the documented OpenCode CLI using the existing read-only reviewer agent configuration, without any session/continuation ID; its outcome is still pending. No OpenCode configuration or credentials were changed.
- Independent plan review subsequently completed with **no findings** (see plan-review.md). Task1.1 is complete, and no new review-driven scope selection is necessary. The owner has approved implementation. CLI/model discovery confirmed configured `swissquant-local/vision-flash` (Flash-Next NVFP4) is listed active; execution must still stop rather than switch models if a runtime availability error occurs. The orchestrator retrieved PIT-003 (UI identifier/label lookups and cold launch allowance) and PIT-005 (only clean when stale assertion evidence justifies it). Verified phone simulator E62B27CA-23B1-4839-ABD7-82D93E8AC28F is available under iOS17.4 and currently shut down; do not select the duplicate-name simulator by name alone.

## Implementation (2026-11-09, approved apply run on swissquant-local/vision-flash)

- Owner approved the plan and the Flash Next routing; independent plan review is
  recorded in `plan-review.md` with **no findings**, so no new review-driven
  selection was needed. Task 1.2 was checked on that evidence.
- Before-state was captured from the working tree, not from git HEAD
  (`safety-impl/scoped-before.txt` → `scoped-after.txt`): 23 scoped files differ
  by this implementation, `site/index.html` is byte-identical to its before hash.
  Pre-existing dirty release/care/workflow files were preserved, not reset.
- Ledger of exact PL/EN field pairs, dispositions and reread sources:
  `content-review.md`. Copyright: VCA pages carry an explicit no-rewrite notice,
  so only factual claims were verified and every shipped sentence is original app
  wording; nothing is copied or closely adapted.
- Findings beyond the approved minimum rows, recorded instead of silently
  expanded: the alone card title still frames the problem as "To nie złośliwość,
  to panika" / "Not spite, panic"; `traffic.professional` and `alone.professional`
  assert that medication support is "often part of the plan". They name a
  treatment expectation rather than diagnose a dog, and are not in the approved
  field list — left for the owner to schedule.
- Schema: one optional `CatalogueEntry.safety: Localized<String>?` parsed by
  `ExerciseValidator.parseSafety` (absent = compatible, JSON `null`/missing
  locale/blank/wrong type = typed `ContentError`). No DB change; the seeder
  stores ids/names/steps only, so progress data and migration baselines are
  untouched. No pbxproj edit: the targets use
  `PBXFileSystemSynchronizedRootGroup` for `Pettrainer/`, `PettrainerTests/` and
  `PettrainerUITests/`, so new files build with no manual registration.
- UI: one shared `SafetyNotice` plus a content-driven `ExerciseSafetyCard` in
  `Pettrainer/UI/SafetyNotices.swift`, rendered above the instruction on every
  step/re-entry; About/problem/nosework reuse the same localized copy. Care and
  puppy surfaces keep the existing `care.disclaimer`. No modal, no consent
  capture, no reading state, no new write, no network.
- `PublicConfig.publisher` now carries the owner-confirmed full identity; the
  exact-value pins in `AboutIsolationTests` and `AboutUITests` follow it. No store
  metadata, Apple account or publication change was made.
- Verification (targeted, simulator E62B27CA-23B1-4839-ABD7-82D93E8AC28F,
  iPhone 15 Pro iOS 17.4):
  - `safety-unit.xcresult`: 75 executed, 2 failures — both in the new assertions
    (a `#"…"#` raw-string fixture lost its closing quote, and one Polish needle
    did not match the shipped clause). Fixed in `safety-unit-rerun.xcresult`:
    ContentValidatorTests 19 + TrainingSafetyTests 20 = 39 passed, 0 failures.
  - `safety-ui.xcresult`: ExerciseSafetyUITests 8 passed (direct and resumed drop
    PL/EN, handling PL/EN, wait EN, sit control, problem EN, nosework PL).
  - `safety-unit-neighbours.xcresult`: 80 passed / 0 failed (AppSmoke,
    BehaviourWelfareCopy, CareIsolation, CareValidator, PuppyContent,
    PuppyGuideValidator, PuppyIsolation) — the neighbouring content/welfare and
    isolation checks, run once with the current ledger.
  - `safety-about-ui.xcresult` and `safety-about-ui-rerun.xcresult`: AboutUITests
    4 passed / 0 failed before and after pinning the full publisher name.
  - `safety-session-ui.xcresult`: SessionRecoveryUITests 6 passed / 0 failed —
    run because two new blocks now sit above the dock on the session screen.
- PIT-003 and PIT-005 behaviour: label predicates plus the identifiers added here
  (`exercise-safety`, `safety-notice`), 30 s first-launch budget, and the first
  red run was resolved by fixing the fixture/needle rather than by "cleaning" the
  suite. No assertion was weakened to reach green.
- Final verification recorded this session (simulator E62B27CA‑23B1‑4839‑ABD7‑
  82D93E8AC28F, iPhone 15 Pro, iOS 17.4; results under the session scratch
  `xcresult/`):
  - `safety-unit.xcresult` 75 run / 2 failed (both in new assertions),
    `safety-unit-rerun.xcresult` ContentValidatorTests 19 + TrainingSafetyTests
    20 → 39 passed / 0 failed.
  - `safety-unit-neighbours.xcresult` 80 passed / 0 failed (AppSmoke,
    BehaviourWelfareCopy, CareIsolation, CareValidator, PuppyContent,
    PuppyGuideValidator, PuppyIsolation) — run with the current ledger, which
    `ContentLoaderTests` also validates.
  - `safety-ui.xcresult` ExerciseSafetyUITests 8 passed / 0 failed;
    `safety-about-ui.xcresult` and `safety-about-ui-rerun.xcresult` AboutUITests
    4 passed / 0 failed (rerun after pinning the full publisher name).
  - `openspec validate clarify-training-safety-and-privacy --strict` → valid.
  - Current-byte ledger rescan: 57 registered resources, 57 ledger entries,
    registered-key set unchanged, zero digest drift.
- Phone states actually inspected via attached screenshots: About PL and EN (new
  scope block + notice above the data blocks), problem `alone` EN (notice before
  the stop protocol, hedged urgent copy visible), nosework `kubki` PL (existing
  not-scored strip retained, notice above the activity), sessions drop EN direct,
  drop PL direct, drop EN resumed (same database reopened), wait EN, handling PL
  and EN. No truncation; the dock and "Rep 0 of 5" / "Powtórzenie 0 z 5" stayed
  untouched because no scoring control was tapped.
- Outcomes that stay honestly pending: PF‑1–PF‑8 (tasks 4.1–4.3, 5.5), the
  independent final review (5.6), and any release action. `site/index.html`
  still carries the short publisher name, so the local app identity and the live
  page differ until the owner authorizes the page update — recorded rather than
  papered over.

## Files owned by this implementation (2026-11-09)

Content (11, checksums refreshed in `PettrainerTests/ContentChecksums.swift`):
`behaviour-alone`, `behaviour-bed`, `behaviour-bolting`, `behaviour-reactivity`,
`behaviour-traffic`, `care-care-coat`, `care-care-nails`, `exercises-drop`,
`exercises-handling`, `exercises-wait`, `mistakes-drop`.

Code (8): `Pettrainer/Content/Models/ContentModels.swift`,
`Pettrainer/Content/Validators/ExerciseValidator.swift`,
`Pettrainer/UI/SafetyNotices.swift` (new), `Pettrainer/Features/Session/SetView.swift`,
`Pettrainer/Features/About/AboutView.swift`, `Pettrainer/Features/Problems/ProblemView.swift`,
`Pettrainer/Features/Nosework/NoseworkView.swift`, `Pettrainer/App/PublicConfig.swift`.

Locale (1): `Pettrainer/Resources/Localizable.xcstrings` (5 keys added, additive only).

Tests (7): `PettrainerTests/TrainingSafetyTests.swift` (new),
`PettrainerUITests/ExerciseSafetyUITests.swift` (new),
`PettrainerTests/ContentValidatorTests.swift`, `PettrainerTests/CareContentTests.swift`,
`PettrainerTests/ContentChecksums.swift`, `PettrainerTests/AboutIsolationTests.swift`,
`PettrainerUITests/AboutUITests.swift`.

Evidence (2 new): `content-review.md`, `public-page-draft.md` (non-published).

Explicitly not touched: `site/index.html`, every `prepare-public-release-basics`
artifact, `openspec/workflow.md`, `DISTRIBUTION.md`, `AppModel.swift`,
`RootView.swift`, `Route.swift`, `CatalogueView.swift`, `SetDockView.swift`,
`SetModel.swift`, the illustration files, `StringsTableTests.swift`,
`IllustrationContractTests.swift`, `PuppyIsolationTests.swift`,
`VisualAuditUITests.swift`, all frozen migration baselines, and every
`.env`/credential/store-configuration file.
