import XCTest
@testable import Pettrainer

/// Audits 2 and 3 with reviewer R-1: the seam behind the set screen must fail
/// loudly instead of silently. Every case runs against a real temporary SQLite
/// file holding synthetic history — never the owner's database — and compares
/// raw rows around the recovered operation, the evidence standard this
/// repository already uses in `PuppyIsolationTests` and `CareIsolationTests`.
///
/// Faults are the one-shot `SessionFault` seam: the first attempt throws, the
/// owner's explicit retry afterwards reaches the real repository.
@MainActor
final class SessionRecoveryTests: XCTestCase {
    private var directory: URL!
    private var url: URL!

    /// Advanced progress is what makes R-1 dangerous: a fabricated step-1 or
    /// starting-environment fallback would be a real regression, not a
    /// cosmetic one.
    private let advancedEnvironment = "own-garden-quiet"
    private let advancedStep = 4
    private var advancedPosition: Position {
        Position(stepOrdinal: advancedStep, environmentId: advancedEnvironment)
    }

    override func setUpWithError() throws {
        directory = FileManager.default.temporaryDirectory
            .appendingPathComponent("pettrainer-recovery-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        url = directory.appendingPathComponent("recovery.sqlite")
    }

    override func tearDown() {
        try? FileManager.default.removeItem(at: directory)
        super.tearDown()
    }

    // MARK: Fixture

    private func makeModel() throws -> AppModel {
        let model = AppModel(bundle: .main, databaseURL: url)
        XCTAssertEqual(model.state, .ready)
        return model
    }

    /// Writes the history a returning owner really has: the advanced persisted
    /// position for `sit`, optionally a pending set with raw reps at that
    /// position, plus a second dog whose rows must stay byte-identical.
    private func seedHistory(dogId: String, reps: [RepOutcome], awaitingChoice: Bool = false) throws {
        let db = try AppDatabase.open(url: url, content: ContentLoader.load(bundle: .main))
        let progress = ProgressRepository(db: db)
        let sessions = SessionRepository(db: db, progress: progress)
        let stepId = ContentSeeder.stepId(exerciseId: "sit", ordinal: advancedStep)

        try db.run("""
        INSERT INTO position (dog_id, exercise_id, step_ordinal, environment_id, updated_at)
        VALUES (?, 'sit', ?, ?, '2026-01-01T00:00:00Z');
        """, [.text(dogId), .integer(advancedStep), .text(advancedEnvironment)])

        if !reps.isEmpty {
            var set = try sessions.resumableSet(dogId: dogId, exerciseId: "sit",
                                                environmentId: advancedEnvironment, stepId: stepId)
            for outcome in reps {
                set = try sessions.recordRep(outcome, sessionId: set.sessionId)
            }
            if awaitingChoice {
                precondition(set.awaitingChoice, "five reps must leave the set awaiting its choice")
            }
        }

        // A second dog with its own mastery and its own pending exercise: any
        // write that strays out of (dog × exercise × environment) shows up here.
        try db.run("INSERT INTO dog VALUES ('dog-b','B',NULL,'2026-01-01T00:00:00Z');")
        try progress.earnMasteryPush(dogId: "dog-b", exerciseId: "sit",
                                     environmentId: advancedEnvironment, stepOrdinal: advancedStep)
        _ = try sessions.resumableSet(dogId: "dog-b", exerciseId: "look",
                                      environmentId: "quiet-room",
                                      stepId: ContentSeeder.stepId(exerciseId: "look", ordinal: 1))
    }

    // MARK: Raw dumps

    private func rawDump() throws -> [String: [String]] {
        let db = try AppDatabase.open(url: url, content: ContentLoader.load(bundle: .main))
        var out: [String: [String]] = [:]
        for table in ["dog", "session", "rep", "session_choice", "position",
                      "context_progress", "mastery"] {
            let rows = try db.query("SELECT * FROM \(table) ORDER BY rowid")
            out[table] = rows.map { row in
                row.keys.sorted().map { key in
                    switch row[key] {
                    case .text(let text)?: "\(key)=\(text)"
                    case .integer(let number)?: "\(key)=\(number)"
                    case .real(let double)?: "\(key)=\(double)"
                    case .null?: "\(key)=<null>"
                    case .none: "\(key)=<absent>"
                    }
                }.joined(separator: "|")
            }
        }
        return out
    }

    private func count(_ dump: [String: [String]], _ table: String, _ needle: String) -> Int {
        (dump[table] ?? []).filter { $0.contains(needle) }.count
    }

    // MARK: Rejection trigger (F-1)

    /// Makes the *genuine* choice transaction fail the way a real storage
    /// rejection does, instead of skipping it with an injected fault.
    ///
    /// The trigger has to be a normal, file-persistent one: `AppModel` writes on
    /// its own connection, and a `TEMP` trigger exists only on the connection
    /// that created it, so a TEMP trigger would leave the model's transaction
    /// untouched and the test would pass while proving nothing.
    private func rejectChoiceWrites(_ reject: Bool) throws {
        let db = try AppDatabase.open(url: url, content: ContentLoader.load(bundle: .main))
        if reject {
            try db.exec("""
            CREATE TRIGGER pettrainer_test_reject_choice
            BEFORE INSERT ON session_choice
            BEGIN
              SELECT RAISE(ABORT, 'synthetic choice-transaction rejection');
            END;
            """)
        } else {
            try db.exec("DROP TRIGGER pettrainer_test_reject_choice;")
        }
    }

    // MARK: 3.1 — R-1: a failed position read propagates, never falls back

    func testPositionReadFailureWithAPendingSetThrowsAndWritesNothing() throws {
        let model = try makeModel()
        let reps: [RepOutcome] = [.hit, .miss, .hit]
        try seedHistory(dogId: model.dogId, reps: reps)
        let before = try rawDump()
        XCTAssertEqual(count(before, "rep", "outcome=hit"), 2, "fixture must hold raw reps")
        XCTAssertEqual(count(before, "session", "dog_id=\(model.dogId)"), 1,
                       "fixture: exactly one pending set for this dog")

        model.armSessionFaultForTests(.positionRead)
        XCTAssertThrowsError(try model.makeSessionModel(exerciseId: "sit")) { error in
            XCTAssertTrue(error is InjectedSessionFault,
                          "a failed read must surface as a thrown error, got \(error)")
        }
        // R-1: the read failed before `resumableSet`, so no set may be looked
        // up, created or rewritten anywhere.
        XCTAssertEqual(try rawDump(), before,
                       "a failed position read changed stored progress")

        // The retry after the fault resumes the exact saved position and set.
        let session = try model.makeSessionModel(exerciseId: "sit")
        XCTAssertEqual(session.position, advancedPosition)
        XCTAssertEqual(session.reps, reps)
        XCTAssertEqual(session.stored.lifecycle, .active)
        XCTAssertEqual(try rawDump(), before,
                       "retrying the load duplicated or rewrote a session")
    }

    func testPositionReadFailureWithoutAPendingSetSeedsNoFallbackContext() throws {
        let model = try makeModel()
        try seedHistory(dogId: model.dogId, reps: [])
        let before = try rawDump()
        XCTAssertEqual(count(before, "session", "dog_id=\(model.dogId)"), 0,
                       "fixture: no pending set for this dog")

        model.armSessionFaultForTests(.positionRead)
        XCTAssertThrowsError(try model.makeSessionModel(exerciseId: "sit"))
        XCTAssertEqual(try rawDump(), before,
                       "a failed load created a fallback-context session")

        // Retry: exactly the ordinary active set at the SAVED position.
        let session = try model.makeSessionModel(exerciseId: "sit")
        XCTAssertEqual(session.position, advancedPosition,
                       "retry must read the saved step and environment, never step 1 or the start")
        XCTAssertEqual(session.stepId,
                       ContentSeeder.stepId(exerciseId: "sit", ordinal: advancedStep))
        XCTAssertEqual(session.reps, [], "the fresh set starts empty")
        let after = try rawDump()
        XCTAssertEqual(count(after, "session", "dog_id=\(model.dogId)"), 1,
                       "exactly one normal active set may appear, for the current dog")
        for table in ["rep", "session_choice", "position", "context_progress", "mastery"] {
            XCTAssertEqual(after[table], before[table], "the retry moved \(table)")
        }
    }

    func testUnknownExerciseAndClosedStorageFailAsLoadErrors() throws {
        let model = try makeModel()
        XCTAssertThrowsError(try model.makeSessionModel(exerciseId: "no-such-exercise")) { error in
            XCTAssertEqual(error as? SessionFactoryError, .exerciseUnavailable("no-such-exercise"))
        }

        // A database that cannot open is the same contract: a thrown failure
        // the screen can render, never a nil model behind a blank view.
        let blocked = AppModel(bundle: .main,
                               databaseURL: directory.appendingPathComponent("missing/x.sqlite"))
        if case .ready = blocked.state {
            return XCTFail("the fixture was meant to fail storage")
        }
        XCTAssertThrowsError(try blocked.makeSessionModel(exerciseId: "sit")) { error in
            XCTAssertEqual(error as? SessionFactoryError, .storageUnavailable)
        }
    }

    // MARK: 3.2 — abandonment commits before the screen leaves

    func testCommittedAbandonmentKeepsRawHistoryAndReopensAtZeroReps() throws {
        let model = try makeModel()
        try seedHistory(dogId: model.dogId, reps: [.hit, .miss, .hit, .hit])
        let session = try model.makeSessionModel(exerciseId: "sit")
        XCTAssertEqual(session.reps.count, 4)
        let abandonedId = session.stored.sessionId
        let before = try rawDump()

        XCTAssertEqual(session.abandon(), .committed)
        XCTAssertEqual(session.stored.lifecycle, .abandoned)
        XCTAssertNil(session.verdict, "an abandoned set never earns a completed verdict")

        let after = try rawDump()
        XCTAssertEqual(after["rep"], before["rep"], "abandonment must retain the raw reps")
        XCTAssertEqual(after["position"], before["position"], "abandonment moved the position")
        XCTAssertEqual(after["context_progress"], before["context_progress"])
        XCTAssertEqual(after["mastery"], before["mastery"], "abandonment changed mastery")
        XCTAssertEqual(after["session_choice"], before["session_choice"])
        XCTAssertEqual(count(after, "session", "lifecycle=abandoned"), 1)
        XCTAssertTrue((after["session"] ?? []).contains { $0.contains("id=\(abandonedId)")
            && $0.contains("lifecycle=abandoned") }, "the same set must be the abandoned one")

        // Reopening is the ordinary lazy path: a fresh 0/5 set at the same place.
        let reopened = try model.makeSessionModel(exerciseId: "sit")
        XCTAssertEqual(reopened.position, advancedPosition)
        XCTAssertEqual(reopened.reps, [])
        XCTAssertNil(reopened.verdict)

        // …and recording into it really works.
        XCTAssertEqual(reopened.record(.hit), .committed)
        XCTAssertEqual(reopened.reps, [.hit])
        let final = try rawDump()
        XCTAssertEqual(final["rep"]?.count, (before["rep"]?.count ?? 0) + 1,
                       "exactly one new rep row may appear")
        XCTAssertEqual(count(final, "session", "lifecycle=abandoned"), 1,
                       "the abandoned set and its raw reps must still be in history")
    }

    func testFailedAbandonmentKeepsTheActiveSetAndRetryCommitsOnce() throws {
        let model = try makeModel()
        try seedHistory(dogId: model.dogId, reps: [.hit, .miss])
        let session = try model.makeSessionModel(exerciseId: "sit")
        let before = try rawDump()

        model.armSessionFaultForTests(.abandonWrite)
        XCTAssertEqual(session.abandon(), .failed)
        XCTAssertEqual(session.stored.lifecycle, .active,
                       "a failed abandonment must leave the active set usable")
        XCTAssertEqual(session.reps, [.hit, .miss])
        XCTAssertEqual(try rawDump(), before, "a failed abandonment wrote to storage")

        XCTAssertEqual(session.abandon(), .committed, "the explicit retry must commit")
        XCTAssertEqual(session.stored.lifecycle, .abandoned)
        let after = try rawDump()
        XCTAssertEqual(after["rep"], before["rep"], "retry must not add or remove reps")
        XCTAssertEqual(count(after, "session", "lifecycle=abandoned"), 1,
                       "retry may not produce a second abandoned set")
    }

    // MARK: 3.3 — failed rep and undo transactions

    func testFailedRepKeepsTheCommittedCounterAndRetryAppliesOnce() throws {
        let model = try makeModel()
        try seedHistory(dogId: model.dogId, reps: [.hit, .miss])
        let session = try model.makeSessionModel(exerciseId: "sit")
        let before = try rawDump()

        model.armSessionFaultForTests(.repWrite)
        XCTAssertEqual(session.record(.hit), .failed)
        XCTAssertEqual(session.reps, [.hit, .miss], "the counter may not advance past committed storage")
        XCTAssertEqual(try rawDump(), before)

        XCTAssertEqual(session.record(.hit), .committed)
        XCTAssertEqual(session.reps, [.hit, .miss, .hit])
        let after = try rawDump()
        XCTAssertEqual(after["rep"]?.count, (before["rep"]?.count ?? 0) + 1,
                       "the retry applies only the intended repetition")
    }

    func testFailedUndoKeepsRepsAndAFifthRepUndoRetriesCleanly() throws {
        let model = try makeModel()
        try seedHistory(dogId: model.dogId, reps: [.hit, .hit, .hit, .miss])
        let session = try model.makeSessionModel(exerciseId: "sit")
        let before = try rawDump()

        model.armSessionFaultForTests(.undoWrite)
        XCTAssertEqual(session.undo(), .failed)
        XCTAssertEqual(session.reps.count, 4, "a failed undo may not remove a rep")
        XCTAssertEqual(try rawDump(), before)

        XCTAssertEqual(session.undo(), .committed)
        XCTAssertEqual(session.reps, [.hit, .hit, .hit])
        XCTAssertEqual(try rawDump()["rep"]?.count, (before["rep"]?.count ?? 0) - 1)

        // The fifth rep: completion commits, and undoing it reopens the set.
        // 3 reps + hit + miss = 4 successful out of 5, i.e. a stick.
        for outcome in [RepOutcome.hit, .miss] {
            XCTAssertEqual(session.record(outcome), .committed)
        }
        XCTAssertTrue(session.isComplete)
        XCTAssertEqual(session.verdict, .stick, "4 successful reps out of 5 is a stick")
        let complete = try rawDump()
        XCTAssertEqual(count(complete, "session", "lifecycle=completed"), 1)
        XCTAssertEqual(count(complete, "mastery", "dog_id=\(model.dogId)"), 0,
                       "a stick set earns no mastery")

        model.armSessionFaultForTests(.undoWrite)
        XCTAssertEqual(session.undo(), .failed)
        XCTAssertEqual(session.reps.count, 5, "undo of the fifth rep must not half-apply")
        XCTAssertEqual(session.stored.lifecycle, .completed)
        XCTAssertEqual(try rawDump()["rep"], complete["rep"])

        XCTAssertEqual(session.undo(), .committed)
        XCTAssertEqual(session.reps.count, 4)
        XCTAssertEqual(session.stored.lifecycle, .active,
                       "undoing the fifth rep reopens the set, as the repository already promised")
    }

    // MARK: 3.4 — a committed choice with a failed follow-up

    func testCommittedChoiceWithFailedFollowUpReloadsInsteadOfReplaying() throws {
        let model = try makeModel()
        // A complete five-rep set whose owner decision is still pending.
        try seedHistory(dogId: model.dogId, reps: [.hit, .hit, .hit, .miss, .hit],
                        awaitingChoice: true)
        let session = try model.makeSessionModel(exerciseId: "sit")
        XCTAssertTrue(session.awaitingChoice, "fixture must be awaiting the owner's choice")
        let before = try rawDump()
        XCTAssertEqual(before["session_choice"]?.count, 0, "no choice may be pre-applied")

        model.armSessionFaultForTests(.choiceFollowUp)
        XCTAssertEqual(session.choose(-1), .committedNeedsReload)
        XCTAssertTrue(session.needsStateReload,
                      "the screen must move to reload recovery instead of stale controls")

        // The choice is durable, durable exactly once, and nothing else moved.
        var after = try rawDump()
        XCTAssertEqual(after["session_choice"]?.count, 1, "the choice committed exactly once")
        XCTAssertEqual(after["rep"], before["rep"], "a choice never records reps")
        XCTAssertEqual(count(after, "session", "dog_id=\(model.dogId)"),
                       count(before, "session", "dog_id=\(model.dogId)"),
                       "the failed follow-up must not have opened the next set yet")

        // A second tap is a duplicate of a committed choice: reload, never replay.
        XCTAssertEqual(session.choose(-1), .committedNeedsReload)
        after = try rawDump()
        XCTAssertEqual(after["session_choice"]?.count, 1, "the committed choice was replayed")

        // Reload reveals that position, once, with no further advancement.
        XCTAssertEqual(session.reloadState(), .committed)
        XCTAssertFalse(session.needsStateReload)
        let committed = try XCTUnwrap(model.positions["sit"])
        XCTAssertEqual(committed, Position(stepOrdinal: advancedStep - 1,
                                           environmentId: advancedEnvironment),
                       "recovery must reveal exactly the easier step, nothing further")
        XCTAssertEqual(session.position, committed)
        XCTAssertEqual(session.reps, [], "the recovered set is the fresh set at that position")
        let final = try rawDump()
        XCTAssertEqual(final["session_choice"]?.count, 1)
        XCTAssertEqual(count(final, "session", "dog_id=\(model.dogId)"),
                       count(after, "session", "dog_id=\(model.dogId)") + 1,
                       "reload opens exactly the one active set for the new position")
        XCTAssertTrue((final["position"] ?? []).contains { $0.contains("dog_id=\(model.dogId)")
            && $0.contains("exercise_id=sit") && $0.contains("step_ordinal=\(advancedStep - 1)") },
            "the position row must be the committed one, unchanged: \(final["position"] ?? [])")
    }

    func testReloadThatStillFailsKeepsRecoveryOfferedAndStateCommitted() throws {
        let model = try makeModel()
        try seedHistory(dogId: model.dogId, reps: [.hit, .hit, .hit, .miss, .hit],
                        awaitingChoice: true)
        let session = try model.makeSessionModel(exerciseId: "sit")

        // The choice commits; its follow-up read fails → reload recovery.
        model.armSessionFaultForTests(.choiceFollowUp)
        XCTAssertEqual(session.choose(-1), .committedNeedsReload)
        XCTAssertTrue(session.needsStateReload)
        let committedDump = try rawDump()
        XCTAssertEqual(committedDump["session_choice"]?.count, 1,
                       "the choice is durable even while its follow-up failed")
        let expected = Position(stepOrdinal: advancedStep - 1, environmentId: advancedEnvironment)

        // The owner taps Reload and storage still fails: the recovery card
        // stays, and nothing at all is written a second time.
        model.armSessionFaultForTests(.choiceFollowUp)
        XCTAssertEqual(session.reloadState(), .failed)
        XCTAssertTrue(session.needsStateReload, "a failing reload must keep offering recovery")
        XCTAssertEqual(try rawDump(), committedDump, "a failed reload wrote to storage")

        // Storage recovers: the committed position appears, exactly once.
        XCTAssertEqual(session.reloadState(), .committed)
        XCTAssertFalse(session.needsStateReload)
        XCTAssertEqual(session.position, expected, "recovery revealed a different position")
        XCTAssertEqual(model.positions["sit"], expected, "the catalogue must show the same position")
        XCTAssertEqual(try rawDump()["session_choice"]?.count, 1,
                       "reload may not apply the choice again")
    }

    // MARK: F-1 — the choice transaction itself is rejected

    /// Reviewer F-1: the two choice failure modes must stay distinguishable.
    /// Here it is the transaction proper that is refused (a real rollback, not
    /// an injected skip), so the owner gets `.failed` with the choice still
    /// pending — never the reload state that belongs to an already committed
    /// choice — and the retry afterwards applies the one intended move.
    func testRejectedChoiceTransactionKeepsThePendingChoiceAndRetryAppliesOnce() throws {
        let model = try makeModel()
        try seedHistory(dogId: model.dogId, reps: [.hit, .hit, .hit, .miss, .hit],
                        awaitingChoice: true)
        let session = try model.makeSessionModel(exerciseId: "sit")
        XCTAssertTrue(session.awaitingChoice, "fixture must be awaiting the owner's choice")
        let before = try rawDump()
        XCTAssertEqual(before["session_choice"]?.count, 0, "no choice may be pre-applied")

        try rejectChoiceWrites(true)
        XCTAssertEqual(session.choose(-1), .failed,
                       "a rejected choice transaction must report a failed action")
        XCTAssertFalse(session.needsStateReload,
                       "nothing committed, so reload recovery would be the wrong state")
        XCTAssertTrue(session.awaitingChoice, "the choice must stay pending for another try")
        XCTAssertEqual(session.position, advancedPosition,
                       "a rejected choice moved the on-screen position")
        XCTAssertEqual(try rawDump(), before, """
        the rejected transaction left anything behind: position, context, choice, \
        set or rep rows must all be exactly as before the rollback
        """)

        // The owner's explicit retry once the rejection is gone: the one choice,
        // the one intended move, and nothing else.
        try rejectChoiceWrites(false)
        XCTAssertEqual(session.choose(-1), .committed)
        XCTAssertFalse(session.needsStateReload)
        let expected = Position(stepOrdinal: advancedStep - 1, environmentId: advancedEnvironment)
        XCTAssertEqual(session.position, expected, "the retry applied a different move")
        XCTAssertFalse(session.awaitingChoice, "the retried choice closes the finished set")
        XCTAssertEqual(session.reps, [], "the retry opens the fresh set at the new position")

        let after = try rawDump()
        XCTAssertEqual(after["session_choice"]?.count, 1, "the retry may record exactly one choice")
        XCTAssertEqual(after["rep"], before["rep"], "the retry changed historical reps")
        XCTAssertEqual(after["mastery"], before["mastery"], "the retry changed mastery")
        XCTAssertEqual(count(after, "session", "dog_id=\(model.dogId)"),
                       count(before, "session", "dog_id=\(model.dogId)") + 1,
                       "the retry opened exactly one new active set")
        XCTAssertTrue((after["position"] ?? []).contains { $0.contains("dog_id=\(model.dogId)")
            && $0.contains("exercise_id=sit") && $0.contains("step_ordinal=\(advancedStep - 1)") },
            "the committed move must be the position row: \(after["position"] ?? [])")
        XCTAssertEqual(model.positions["sit"], expected, "the catalogue must show the committed step")
        for table in ["session", "mastery"] {
            XCTAssertEqual(after[table]?.filter { $0.contains("dog_id=dog-b") },
                           before[table]?.filter { $0.contains("dog_id=dog-b") },
                           "dog-b's \(table) rows changed while this dog's choice retried")
        }
    }

    // MARK: 3.5 support — isolation across the whole recovery path

    func testRecoveryPathsNeverTouchAnotherDogOrItsContext() throws {
        let model = try makeModel()
        try seedHistory(dogId: model.dogId, reps: [.hit, .miss, .hit])
        let session = try model.makeSessionModel(exerciseId: "sit")
        let before = try rawDump()
        let otherDogRows: (sessions: [String]?, mastery: [String]?) =
            (before["session"]?.filter { $0.contains("dog_id=dog-b") },
             before["mastery"]?.filter { $0.contains("dog_id=dog-b") })

        model.armSessionFaultForTests(.positionRead)
        _ = try? model.makeSessionModel(exerciseId: "sit")   // failed load
        _ = session.record(.hit)                             // committed rep
        model.armSessionFaultForTests(.abandonWrite)
        XCTAssertEqual(session.abandon(), .failed)           // failed operation
        XCTAssertEqual(session.abandon(), .committed)        // committed retry

        let after = try rawDump()
        XCTAssertEqual(after["session"]?.filter { $0.contains("dog_id=dog-b") }, otherDogRows.sessions,
                       "dog-b's sessions changed while dog 1 recovered")
        XCTAssertEqual(after["mastery"]?.filter { $0.contains("dog_id=dog-b") }, otherDogRows.mastery,
                       "dog-b's mastery changed while dog 1 recovered")
        XCTAssertEqual(after["position"]?.filter { !$0.contains("dog_id=\(model.dogId)") },
                       before["position"]?.filter { !$0.contains("dog_id=\(model.dogId)") },
                       "another dog's position moved")
    }
}
