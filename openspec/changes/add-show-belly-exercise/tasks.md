## 1. Review and approval gates

- [x] 1.1 Obtain independent read-only `reviewer` review of proposal/design/spec/tasks/sources against current native code and welfare rules. Present stable numbered findings, record the result in notes.md, and apply only user-selected changes.
- [x] 1.2 Obtain explicit implementation approval; hand off through `/opsx-apply add-show-belly-exercise` selecting Flash Next. Artifact completion is not approval and the planner does not implement.

## 2. Delegation Plan and integration ownership

- [ ] 2.1 One Flash Next implementation owner checks status and retrieves memory, records its scoped file list, and confirms the existing safety-field/validator/UI contract and shared-file ownership with `clarify-training-safety-and-privacy`. Sequence drafts → review → resources/diagrams → tests; no overlapping parallel writes, nested agents or unrelated fixes.
- [ ] 2.2 Return changed files, exact checks/results and blockers; record non-obvious choices and source limitations in notes.md. Leave each task unchecked until its checks pass. Planner/reviewer remain GPT-6.1 Sol; do not silently substitute models.

## 3. Source-backed bilingual copy

- [x] 3.1 Reread supporting passages from sources.md; write full original six-rung PL/EN exercise and troubleshooting drafts to content-review.md, with field-to-source mapping and explicit brief-exposure adaptation. Include visible safety, safe reward delivery, preferred side, short practice/early stop, no force/handling/full roll/hold, pain/sudden-change and bite-risk referrals, tentative possible causes and matched per-locale criteria.
- [ ] 3.2 Independent read-only reviewer checks the complete paired drafts for practical feasibility and welfare before bundled prose is written. Present stable numbered findings, obtain the user's selection, apply only selected fixes, and obtain approval of the resulting copy. Do not describe editorial review as veterinary approval.

## 4. Additive exercise and diagrams

- [ ] 4.1 Add approved exercises-belly-up.json and mistakes-belly-up.json, append CatalogueManifest registrations, preserve old relative order/bytes, and add only their computed ContentChecksums entries with actual hashes recorded in content-review.md. Reuse current safety, category, prerequisite and gear fields; no schema/domain/data implementation edits.
- [ ] 4.2 Add side-lying/belly-up poses and one belly-up lure motion to Vocabulary and native illustration files; add the exercise motion binding and LureStages boundaries 3/5. Match six pose/stage/voice states, reuse fade decisions and preserve all existing mappings. Verify bundle/Xcode registrations; no new framework/screens or hardcoded UI strings.

## 5. Focused verification

- [ ] 5.1 Extend ContentLoaderTests and focused new BellyUpContentTests as useful: exact appended order, valid new resources, six ordinals/criteria, advisory `down`, paired safety/troubleshooting/stop clauses, full registered-key/checksum equality and unchanged old resources. Extend IllustrationContractTests for both pose renders, marks parsing, new binding and each rung's pose/food/arrow/voice contract. Do not refresh unrelated or frozen baselines.
- [ ] 5.2 Add a focused additive-seed test using existing SQLite test patterns: old inventory store with two dogs/multiple contexts/partial and pending-choice sets → seed full inventory twice → reopen → exact old training-row/ID preservation, additive content only and unchanged schema. Verify the new exercise's progress isolation and harder-environment policy using existing repository/domain APIs; do not invent a second policy in tests.
- [ ] 5.3 Verify a simulator UDID, then run targeted `xcodebuild -project Pettrainer.xcodeproj -scheme Pettrainer -destination 'platform=iOS Simulator,id=<verified UDID>' -only-testing:PettrainerTests/ContentLoaderTests -only-testing:PettrainerTests/ContentValidatorTests -only-testing:PettrainerTests/IllustrationContractTests -only-testing:PettrainerTests/BellyUpContentTests -only-testing:PettrainerTests/<actual additive-seed test class> -only-testing:PettrainerTests/VerdictRulesTests -only-testing:PettrainerTests/SetStateTests -only-testing:PettrainerTests/ProgressionTests CODE_SIGNING_ALLOWED=NO test`. Record actual selectors/results; cover 0–5 hits, cancellation/incomplete sets with existing domain tests. This is one integration check, not a full-suite rerun per copy tweak.
- [ ] 5.4 Inspect actual phone-sized PL/EN catalogue → exercise → troubleshooting and all six diagrams, including fresh entry without prerequisite mastery, resumed later-step safety, long text/enlarged text reachability, partial-set exit/re-entry and choice-pending preservation. Check bundled content/navigation with connectivity disabled where available; report any unperformed offline/device/accessibility checks rather than infer them from screenshots.
- [ ] 5.5 Run `openspec validate add-show-belly-exercise --strict`; report scoped diffs, exact unit/UI/manual results and any pre-existing unrelated failures. No release/archive/upload or physical-device/update-preservation success claim without actual authorization/evidence.

## 6. Final review and later archive

- [ ] 6.1 Obtain independent final read-only reviewer assessment of scoped content/code diff, PL/EN source ledger, diagrams, history preservation and checks. Present stable numbered findings; implement only user-selected corrections through the implementation route and rerun affected checks.
- [ ] 6.2 Give a concise implementation/verification handoff with outstanding blockers. Before any separately requested archive, write learnings.md, assess retrieved-memory impact and propose durable operations; obtain memory approval before category/index changes, then use CLI validation/spec-sync/archive as described in workflow.md. Never archive by manually moving the directory.
