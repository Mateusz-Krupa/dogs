## Why

The pre-release audit found safety-critical PL/EN differences, symptom wording that can sound like a diagnosis, a nail-care warning that can discourage necessary veterinary care, and incomplete publisher/privacy disclosures. The owner selected audit findings R-1–R-7 and explicitly required tentative wording such as “to może być lęk separacyjny”, not an app-issued diagnosis.

## What Changes

- R-1: clarify that stopping cooperative-care practice never means delaying necessary veterinary assessment or treatment.
- R-2: align the selected PL/EN safety discrepancies and review symptom-to-cause statements in shipped content/UI; use tentative attribution and professional assessment without weakening urgent referrals.
- R-3: make educational/non-veterinary scope consistently discoverable in About, problem cards, exercises and nosework, retaining existing care/puppy notices; add a distinct public safety section, not a liability waiver disguised as privacy information.
- R-4: provide non-collapsed, point-of-use safety on standalone drop/handling routes, including every step/re-entry; never rely on a previously opened puppy guide.
- R-5: make bowl practice optional and keep food, water, toileting and rest unconditional.
- R-6: prepare consistent local publisher identification using the owner-confirmed full name; verify missing business/contact facts separately before any public deployment.
- R-7: clarify Swiss privacy rights and applicable EU disclosures using verified hosting/email facts and meaningful retention criteria. Unknown providers, countries, retention and contact details remain explicit work blockers, never fabricated public text.

## Capabilities

### New Capabilities

- `training-safety-boundaries`: bilingual non-diagnostic advice, no delay to necessary care, safe direct-entry training and consistent educational-scope notices.
- `publisher-privacy-transparency`: verified controller identity, separate public safety information, and fact-backed app/website/email privacy disclosures.

### Modified Capabilities

None. These cross-cutting follow-up requirements supplement `approved-bilingual-copy`, puppy guidance, and the active release/care changes without rewriting their historic audit ledgers or duplicating their specifications.

## Impact

- Bundled training JSON, `Localizable.xcstrings`, About/problem/session/nosework UI, a small shared notice view, and content model/validator only where needed for exercise-owned safety text.
- `PublicConfig.swift`, `site/index.html`, and relevant content/schema/locale/UI tests and current content checksums. No domain, DB, scoring, stable-ID or progression changes.
- Existing unfinished release/care/migration work and unrelated dirty files must be preserved. This change does not archive or reopen their deferred tasks.
- Non-goals: legal certification, professional endorsement, clinical protocols, insurance/company formation, payments, store metadata/country settings, live website deployment, archive/upload, App Review, commits or pushes.
- Implementation requires independent plan review and owner approval. Shipping bundled corrections requires a later new binary; editing the website cannot change TestFlight build 9.
