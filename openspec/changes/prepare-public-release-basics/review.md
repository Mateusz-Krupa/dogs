# Independent preimplementation review — 2026-11-01

Reviewer: configured read-only `reviewer`, `openai/gpt-6.1-sol`, session `ses_e68c0a865ffeb5xk0ngPmuhOqZ`, launched through `opencode run --agent reviewer --format json` after malformed direct-tool invocations failed before review started. No model/provider substitution or reasoning variant was requested.

Outcome: **two blocking plan gaps and two optional improvements**. Findings below are recorded for owner selection, not approved corrections or implementation authorization.

## R-1 — Medium/blocker: Propagate position-read failure before opening a session

Affected: design recovery decisions, task 3.1, session-recovery-interface load-failure acceptance. Source: `Pettrainer/App/AppModel.swift:149–155`.

The existing factory substitutes step 1 / starting environment when the position read fails, then still calls `resumableSet`. With advanced persisted progress this can mismatch displayed instructions/pending set or create a session in a fabricated fallback context. An error-returning factory alone does not explicitly prohibit that internal fallback.

Requested correction: require the position error to propagate before `resumableSet` is called. Add an advanced-position fault test asserting actionable failure, no training controls/new session/history changes, and exact persisted position/pending-set recovery after retry. Keep legitimate first-open initialization in the repository policy.

## R-2 — Medium/blocker: Define renewal-safe rollback after certificate issuance

Affected: deployment implementation/rollback and task 6.5.

Disabling the new vhost after issuance while retaining its webroot certificate lineage removes the challenge route needed for scheduled renewal. The certificate-specific deploy hook's disposition is also undefined.

Requested correction: distinguish pre-issuance rollback from post-issuance rollback. Choose an explicit safe state, such as an owned HTTP challenge-only vhost with the page unavailable and verified renewal routing, or separately authorized supported target-lineage cleanup. Record lineage, route and hook state. Do not disable the shared scheduler, alter unrelated renewals or manually manipulate private keys.

## R-3 — Low/optional: Explain Delete App versus Offload App

Affected: `public-copy.md`, PL/EN storage/deletion paragraphs.

“Through device settings” is ambiguous: iOS Offload App preserves documents/data. Requested correction: name Delete App / Usuń aplikację as removal, distinguish offloading, retain the existing backup caveat.

## R-4 — Low/optional: Mark earlier hosting uncertainty as historical

Affected: notes.md scope history.

Earlier text said hosting/canonical URLs remained unresolved despite later resolution. Requested correction: mark the earlier state superseded rather than deleting provenance.

Orchestrator disposition: notes.md was independently clarified during the read-only review, before this finding was returned; the current sentence already says the choices were subsequently resolved and points to discovery below. This was not a selected review-driven fix. No further R-4 change has been applied.

## Other reviewed areas

No additional findings for selected audits 1–4, preserved five-rep/domain rules, retained raw/context history, no expected SQL migration, committed-choice reload rather than replay, diagram seven-motion/three-stage coverage, PL/EN alignment, principal privacy disclosures versus inspected code, or isolated vhost/webroot issuance and syntax-before-reload strategy.

## Verification attribution

Reviewer inspected all change artifacts/delta specs and relevant current session, repository, storage, illustration, privacy and project source; retrieved memory and local conventions. It did not edit, delegate, use SSH, read secrets, build/test, validate via CLI or inspect browser/simulator states. DNS/server/certificate evidence was supplied by the orchestrator, not independently verified. Prior 87-unit/4-UI audit results are baseline evidence only.

## Owner selection and artifact corrections

The owner selected **R-1–R-3** and explained that SSH requires switching VPN, deferring the connection/publication until later. The selected corrections were applied to planning/public-copy artifacts only:

- **R-1:** design, session-recovery spec and task 3.1 now prohibit fallback after a failed position read, require propagation before resumable-set access, and cover advanced saved progress both with and without a pending set. Application code and tests have not yet been changed or run for this correction.
- **R-2:** deployment/design/task 6.5 now distinguish pre-issuance rollback from a post-issuance challenge-only HTTP state. The latter retains the target lineage/webroot and valid scoped hook, requires challenge-route and existing-site checks, and records scheduler/dry-run evidence without touching shared renewals. This has not been executed remotely.
- **R-3:** both public-copy languages and the privacy spec now explicitly distinguish Delete App / Usuń aplikację from Offload App / Odinstaluj aplikację and retain the system-backup limitation.
- **R-4:** no additional change; the historical note had independently been clarified before the review result was returned.

The owner subsequently explicitly approved implementing the corrected plan/public page locally (“tak dawaj”), with VPN/SSH/publication deferred. No independent re-review after artifact corrections or completed application/site implementation/deployment is implied by this approval.
