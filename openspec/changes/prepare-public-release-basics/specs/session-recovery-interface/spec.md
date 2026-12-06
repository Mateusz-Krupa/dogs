## ADDED Requirements

### Requirement: Usable abandonment outcome

Successful abandonment SHALL retain the incomplete set and raw reps, produce no completed verdict or progression/mastery change, and dismiss the exercise to the catalogue. Failed abandonment SHALL leave the active set usable and show localized recovery rather than silently navigating or displaying controls tied to an abandoned set.

#### Scenario: Abandon and train again
- **WHEN** the owner abandons a set with one to four reps, reopens the same exercise and records a rep
- **THEN** the previous set remains abandoned with identical raw reps, the reopened active set starts at zero reps at the unchanged position and records exactly one new rep successfully.

#### Scenario: Abandonment fails
- **WHEN** the abandonment write fails
- **THEN** the current active set/reps remain visible and unchanged, the owner sees localized retry/back actions and a successful explicit retry dismisses only after commit.

### Requirement: Visible session loading and operation failures

Session loading SHALL expose loading, ready and failed states. A failed load SHALL show localized Retry and Back rather than a blank persistent screen. A failed persisted-position lookup SHALL propagate before any resumable-set lookup/creation, without substituting step 1 or the starting environment; legitimate first-open initialization SHALL remain in the existing repository policy. Failed rep, undo, abandonment and owner-choice operations SHALL report localized recovery regardless of whether a verdict card exists; acknowledged UI state SHALL reflect committed storage only. Error feedback SHALL NOT introduce punitive rep signals or erase data.

#### Scenario: Failed load and retry
- **WHEN** opening an exercise fails, then the same load is explicitly retried after the failure is removed
- **THEN** the owner first sees an actionable error, then the existing partial or completed-awaiting-choice set resumes with identical raw reps and without duplicated sessions or choices caused by the retry.

#### Scenario: Failed rep or undo during a partial set
- **WHEN** a rep or undo transaction fails before a verdict is available
- **THEN** an error/recovery action is visible, the counter and stored reps retain their committed values and explicit retry applies only the intended operation once.

#### Scenario: Position read fails with advanced progress and a pending set
- **WHEN** the owner has an advanced persisted step/environment and an existing partial or choice-pending set, and its position read is made to fail
- **THEN** loading shows actionable error/retry/back without training controls, resumable-set lookup/creation is not called, all existing session/history/context rows remain unchanged, and retry after removing the fault resumes the exact saved position and pending set.

#### Scenario: Position read fails with advanced progress and no pending set
- **WHEN** the owner has an advanced persisted step/environment but no pending set, and its position read is made to fail
- **THEN** loading fails without creating any fallback-context session or changing stored progress, and retry after removing the fault initializes only the normal active set at the exact saved position, not step 1 or the starting environment.

#### Scenario: Choice committed but follow-up read fails
- **WHEN** an owner choice commits but reading the resulting position or opening its active set fails
- **THEN** the UI offers state reload rather than presenting stale actionable controls or replaying the committed choice, and recovery reveals exactly the committed position with no additional advancement or duplicate choice.

#### Scenario: Choice transaction fails before commit
- **WHEN** an actual transaction for a pending owner choice is rejected in a synthetic SQLite fixture
- **THEN** the action reports failure, keeps the choice pending without entering committed-state reload recovery, preserves raw rows/position/context/mastery and other dogs, and an explicit retry after removing the rejection records exactly one choice and one intended progression move without changing historical reps.

#### Scenario: Preserve unrelated contexts
- **WHEN** failure/retry/abandonment recovery runs for one dog, exercise and environment
- **THEN** other dogs/contexts and participation history remain unchanged; five-rep verdicts stay derived from raw reps with 5/5 push, 3–4/5 stick, 0–2/5 drop, cancelled reps counted as failure and no completed verdict for an unfinished set.

### Requirement: Debug launch faults use explicitly isolated test storage

Environment-driven session faults SHALL exist only in Debug and SHALL require an explicit safe `uitest-*.sqlite` basename, not the normal database, an absent/empty selector or any path/traversal/whitespace selector. An explicit constructor databaseURL override SHALL disable environment-driven fault arming rather than allow an unrelated environment selector to authorize faults on the effective store. Direct typed unit-test arming on synthetic databases SHALL remain available; validating launch configuration SHALL NOT open the default owner database.

#### Scenario: Fault-only or invalid launch configuration
- **WHEN** a launch fault is specified without a validated isolated test filename, with an unknown fault value or with a constructor databaseURL override
- **THEN** no environment fault is armed and validation requires no access to the default owner database.

#### Scenario: Valid isolated UI launch
- **WHEN** a Debug UI test explicitly selects a safe `uitest-*.sqlite` basename, no constructor URL override and a known fault
- **THEN** its configured one-shot fault still reaches the intended recovery branch and retry, while Release contains no environment fault-arming path.
