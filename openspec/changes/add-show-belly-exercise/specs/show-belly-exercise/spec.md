## ADDED Requirements

### Requirement: Belly-up is a distinct freely accessible bilingual exercise
The app SHALL add stable exercise ID `belly-up`, named “pokaż brzuszek” in PL and “show your belly” in EN, after existing exercises in the existing advanced category. Its `down` prerequisite SHALL be advisory only. The exercise and troubleshooting SHALL be available offline without an account or network request, retaining existing relative catalogue order and ordinary exercise navigation.

#### Scenario: No prerequisite mastery and no connectivity
- **WHEN** an owner without mastered `down` opens the new entry without connectivity
- **THEN** the normal exercise opens with complete selected-language instructions and troubleshooting, not a lock or network dependency

#### Scenario: Language changes
- **WHEN** the owner switches PL/EN and reopens the exercise
- **THEN** name, description, setup, repetitions, criteria, safety and troubleshooting use the selected language with equivalent behaviour and welfare boundaries, not raw localization keys

### Requirement: Six voluntary rungs end in a brief belly reveal on cue
The exercise SHALL teach six consecutive rungs: weight shift from down, side-lying, brief belly-up with a lure, the same with an empty-hand gesture, word-pause-gesture, then word alone within three seconds. Every rung SHALL have observable paired-language success criteria. Belly-up SHALL mean belly facing upward, not chest to floor or merely side-lying. A full roll to the opposite side and a timed back hold MUST NOT be required. Rewards SHALL be delivered after the dog can return comfortably to side/down for eating, without restraint. Failure SHALL lead to a silent reset/easier next attempt, never an error marker.

#### Scenario: Dog reaches the belly-up target but does not roll through
- **WHEN** a dog voluntarily shows the belly upward briefly on the appropriate cue or lure for its current rung
- **THEN** the criterion is satisfied without demanding the opposite side, prolonged stillness, belly contact or examination

#### Scenario: Final rung still needs a gesture
- **WHEN** the dog does not reveal its belly to the single spoken cue alone within three seconds but follows a later gesture
- **THEN** that attempt does not satisfy the final criterion and the guidance returns to an easier successful version without punitive feedback

### Requirement: Visible welfare guidance protects voluntary participation
Exercise-owned PL/EN safety SHALL be visible before actionable instructions on every rung and resumed entry. Copy SHALL require comfortable soft nonslip ground and sufficient space; prohibit pushing/flipping/holding the dog or pulling paws; allow withdrawal at any time; stop for fear, tension or discomfort; and route suspected pain/sudden movement change to a veterinarian. Bite-history aggression and escalating guarding SHALL route to a vet/certified behaviourist instead of DIY practice. Content MUST NOT equate belly exposure with consent to touch, trust, submission or emotional calm, or recommend practice near other dogs. Access SHALL remain unrestricted.

#### Scenario: Dog freezes, withdraws or seems uncomfortable mid-set
- **WHEN** these signs occur during a partial set
- **THEN** the visible guidance says to stop and allow withdrawal, seek appropriate professional help for red flags, and never force a fifth repetition or fabricate a completed set

#### Scenario: Direct re-entry at a later rung
- **WHEN** the owner resumes rung 6 without reading the description or opening troubleshooting
- **THEN** the same exercise-specific stop/no-force/referral boundary is visible before the actionable instruction in PL and EN

### Requirement: New diagrams match the trained position and cue stage
Native diagrams SHALL distinguish ordinary down, side-lying and belly-up. Rungs 1–3 SHALL show the food-led stage, rungs 4–5 the empty-hand stage, and rung 6 the verbal stage. A voice mark SHALL appear on rung 5 and rung 6 but not rungs 1–4. Lure markers/arrows SHALL follow existing fade policy, without a contact/force symbol; existing pose and motion bindings SHALL be preserved.

#### Scenario: Owner reaches empty-hand and word-only rungs
- **WHEN** diagrams for rungs 4, 5 and 6 render
- **THEN** 4–5 show no filled food dot, 6 shows no lure dot/arrow, 5–6 show voice, and the belly-up pose remains identifiable at phone size

### Requirement: Source and locale review precedes bundled content
Before writing new bundled prose, the change SHALL record complete original PL/EN drafts, field-to-source mapping and an explicit limitation that source articles describe a full roll while this product stops at brief belly exposure. An independent reviewer SHALL assess welfare, practical clarity, paired criteria and both languages. Findings SHALL have stable IDs; only user-selected corrections SHALL be applied and resulting copy SHALL receive user approval before bundling. The current checksum ledger SHALL include precisely the new registered resources without refreshing unrelated or frozen baselines.

#### Scenario: Source does not support a draft claim
- **WHEN** a draft attributes trust, clinical benefit or guaranteed physical suitability to belly exposure without supporting evidence
- **THEN** that claim remains blocked from bundling pending source-backed revision and approval, not presented as professional endorsement

### Requirement: Additive content preserves history and existing training rules
The new exercise SHALL use current seeding and domain/session policies without schema changes. Existing raw reps, sessions, choices, positions, earned mastery and stable IDs SHALL survive seed/reseed and reopen, including incomplete and completed-awaiting-choice sets. Mastery SHALL remain per dog × exercise × environment. A completed set SHALL contain exactly five reps: 5/5 push, 3–4/5 stick, 0–2/5 drop; cancelled reps SHALL be failures, incomplete sets SHALL have no completed verdict, and verdicts MUST NOT be persisted. Harder-environment entry SHALL reuse existing domain policy.

#### Scenario: Upgrade by adding bundled content
- **WHEN** a store with two dogs, several exercises/environments, a partial set and a completed pending-choice set is seeded with the new content twice and reopened
- **THEN** only additive content rows and their normal advisory edges are introduced, all existing training rows/IDs remain identical, and there is no schema change or duplicated seed identity

#### Scenario: New exercise is trained in separate contexts
- **WHEN** reps are recorded for one dog in `belly-up` in one environment
- **THEN** existing `down` progress, another dog's progress and other environments' earned mastery remain unchanged, and environment changes follow the existing domain policy

#### Scenario: Complete, cancelled and incomplete outcomes
- **WHEN** existing domain tests evaluate all hit counts 0–5, cancelled reps and interrupted 0–4-rep sets with the new content integrated
- **THEN** exactly 5/5 yields push, 3–4 stick, 0–2 drop, cancellations count as failures and unfinished sets remain incomplete with raw reps preserved
