## Context

This is a follow-up to the selected R-1–R-7 audit, not another release/migration rewrite. All 14 problem cards, 7 care routines and 5 puppy guides have bilingual urgent/professional fields. `care.disclaimer` is rendered in care and puppy surfaces, but not About, problem details, session instructions or nosework. `SetContentView` shows step instructions directly; an exercise description or troubleshooting disclosure is not a reliable point-of-use warning on resumed steps.

The public page is a static bilingual file. It separates offline app data from email/hosting processing but uses the short publisher name and lacks verified service/country/log-retention details. Existing build 9 is already in internal beta testing. No correction here changes that installed binary without a later release.

## Goals / Non-Goals

**Goals:** tentative, source-backed causal attribution; unambiguous necessary-care referral; equivalent PL/EN safety; direct-entry warnings; verified privacy disclosures and traceable current-byte corrections.

**Non-Goals:** diagnosing animals, prescribing treatment, promising legal immunity or compliance certification, changing training algorithms/persistence, restricting exercise access, collecting consents, adding accounts/networking/SDKs, automatically publishing identities/documents, changing store availability or uploading another build.

## Decisions

### 1. Separate possible causes from definite actions

Use “może wskazywać / may indicate” (or equivalent) when describing what symptoms could mean. The app does not establish separation anxiety, pain, resource-guarding causes or another diagnosis. Keep topic names and accurately qualified statements; do not do a global string substitution on every mention of anxiety. Referral actions remain clear and urgent when required, even though attribution is tentative.

Before editing, record the exact current PL/EN field pairs, proposed wording, reason, sources and per-field disposition in `content-review.md`. Reread the relevant source text; omit unsupported mechanisms/guarantees rather than attaching a nearby citation. Inspect all bundled symptom-to-cause language and UI labels, but limit edits to welfare/diagnostic certainty, selected safety parity and directly related outcome guarantees. Additional materially different findings return to the owner rather than becoming unrelated copy cleanup.

Minimum R-2 ledger rows: `behaviour-alone.urgent`; `care-care-coat.professional`; `behaviour-reactivity.now`; `behaviour-traffic.now`; `behaviour-bolting.urgent/now`. Include other causal assertions only with exact evidence. Care nails must say stopping practice is not deferring necessary veterinary care. Do not invent home first-aid steps, doses, sedation plans or waiting periods.

### 2. Use content-owned exercise safety rather than clinical branches in UI

Add a small optional bilingual `safety` text to the catalogue-entry content model and exercise validator. Absence remains valid for existing exercises; presence requires nonempty PL and EN and rejects null/missing-locale/malformed values. Reuse `Localized<String>` and existing locale/string checks. No DB migration or change to step/scoring types is needed; update explicit initializers/fixtures without broad refactors.

Populate the field on `drop`, `handling` and `wait`. Render the selected exercise's warning before actionable step instructions on every step/re-entry, outside collapsed disclosures. Keep exercise-specific medical/training content in JSON, not hardcoded exercise-ID switches in SwiftUI. This optional root field is smaller and more reliable than duplicating a warning in every step note or trusting the description hidden in a disclosure.

- Drop: safe training objects only, never return a dangerous find, no force/test of guarding; professional red-flag referral and immediate veterinary contact for suspected dangerous ingestion/choking, not more practice.
- Handling: voluntary contact, stop at withdrawal/pain; sudden changes and bite-risk situations require appropriate professional assessment rather than harder practice.
- Wait: brief optional practice, meet basic needs regardless of success; frustration ends bowl practice and the meal is provided, not repeatedly withheld. Preserve five-rep scoring and unfinished-set semantics; a safety message never fabricates a completion.

### 3. Small shared notice, explicit coverage

Reuse existing native card/text styling for one presentation-only educational-scope notice. Shared copy lives in the String Catalog; the existing care/puppy key can remain in use rather than needlessly renaming it. A general statement never replaces specific stop/referral content.

| Surface | Planned scope notice | Specific safety |
| --- | --- | --- |
| About | Clear educational/not diagnosis or treatment statement and limits | Necessary/urgent professional care not delayed |
| Care catalogue + all 7 care detail screens | Retain current visible disclaimer | Correct urgent/professional/stage text; no medical-delay ban |
| Puppy hub + all 5 guides | Retain current visible disclaimer | Existing urgent/professional information, corrected only if ledger justifies |
| All 14 problem detail screens | Add shared scope notice before actionable guidance | Keep urgent first among protocol sections; no new lockout |
| All exercise session screens | Shared short scope notice before instructions | Content-owned `safety` on drop/handling/wait for every step, including resumed sets |
| All 6 nosework detail screens | Shared short scope notice before activity instructions | Retain existing activity-specific supervision/stop wording |
| Public page | Separate bilingual educational/safety section | Not a waiver, clinical service or substitute for individual professional advice |

No alerts on every tap, forced acknowledgment, stored reading state or mandatory consultation gate. Notices do not add writes or a network dependency. Exercise opening retains existing lazy-initialization behavior; do not misdescribe opening a never-used exercise as completely write-free. Partial/choice-pending sessions must remain stable while reading notices.

### 4. Identity and privacy require facts, not legal boilerplate

Use the owner-confirmed full identity in the local app/site draft: `ChattyTech Solutions - Mateusz Krupa`, Swiss sole proprietorship; keep the approved public email. Do not infer address, phone, registration identifiers or provider facts. Publication of changed identity/site remains separately authorized; store legal declarations and account metadata are not edited here.

Keep fact collection in `privacy-facts.md`, not public TODOs. Confirm hosting/email service roles, processing and access countries/subprocessors, actual technical logs/retention/deletion practices and support/claims-retention criteria. Existing cookie-free static-site behavior is preserved; verify the truth of existing assertions rather than inventing replacement practices. Do not reset logs, erase mail or delete app data to match drafted promises.

Draft Swiss FADP transparency/rights and applicable GDPR disclosures against official FDPIC/UODO guidance. Categories of recipients can be appropriate; do not assert naming every provider is always mandatory. Actual destination states/transfers and meaningful retention periods or criteria need verification. Controller contacts, jurisdictional applicability and any representative obligation remain questions for owner/counsel where uncertain, not invented declarations. Do not assert GDPR consent, portability, representatives or DPO requirements indiscriminately.

Separate the offline app, voluntary email support, website requests and Apple-operated services. A no-data-collected app statement does not imply the website/mail process no personal data. New public privacy wording must contain no unverified assurances, empty placeholders, liability exclusions or professional endorsement. Preserve Delete App vs Offload App and system-backup caveats.

The known-fact app/content work can proceed after approval while privacy facts are pending. R-6/R-7 are not complete, and the public policy is not deployment-ready, until their separate facts/review tasks pass. If facts are still unknown, leave the public file unchanged rather than inserting speculative compliance copy; a non-published proposal can live in change artifacts.

## Delegation Plan

1. Planner: this change's OpenSpec artifacts/evidence/fact checklist only. Independent reviewer: read-only plan review; owner selects any new review-driven corrections and approves implementation.
2. One implementer owns sequential content/model/validator, shared notice/UI, locale catalogue, publisher/site draft and tests/checksum updates. These areas share files, so parallel writing would be unsafe and add overhead. No subagent recursion.
3. Independent reviewer examines scoped final diff, content evidence, tests and privacy facts; no implementation delegation by the reviewer. No parallel agents are needed for tiny edits.

## Risks / Trade-offs

- [Tentative wording sounds like tentative referral] → Hedge the cause, never the need for urgent help; test both independently in PL/EN.
- [Warnings overwhelm phone training] → One compact scope notice and only relevant specific warning, no modal or duplicate warning per repetition; inspect phone-sized PL/EN states.
- [Schema extension breaks older content or fixtures] → Optional field; test absence and invalid present values, existing loader plus risk-exercise coverage. No blanket error suppression.
- [Selected disclaimer mistaken for a liability shield] → Explicitly avoid immunity/waiver promises and leave professional legal assessment outside technical completion.
- [Unknown provider facts lead to invented policy] → Fact gate before public-file changes/deployment; keep unresolved rows visible in tasks.
- [Dirty pre-existing release/care work overwritten] → Record before hashes/current scope; do not regenerate frozen baselines or alter unrelated changes.

## Migration Plan

No persisted schema/data migration. Preserve raw reps, history, progress, dog isolation, incomplete and pending-choice state. Only changed current content checksum entries are refreshed, with the complete registered-key/byte ledger verified. No historical migration fixtures are rebaselined.

After local implementation/review, any archive/upload and public-page deployment require separate authorization. A later binary needs a fresh App Store Connect build number; this change does not silently reuse/overwrite build 9. If a correction needs revision, revise forward without resetting user data. No production rollback/deployment is attempted by this proposal.

## Open Questions

- Verified business/contact particulars beyond the confirmed full name/email; no private-address publication assumed.
- Actual hosting/mail providers, locations/access, transfer safeguards where applicable, log and support retention practices.
- Owner/counsel confirmation of legal applicability/wording where needed. A technical review cannot certify full Swiss/EU compliance or professional veterinary endorsement.
- Separate owner permission for live website identity/policy updates and later TestFlight/App Store distribution.
