import XCTest
@testable import Pettrainer

/// The added exercises as a storage event: newer catalogue IDs arrive in an app
/// that already holds an owner's history. Every check runs against a real
/// temporary SQLite file, because what is being tested is a data promise: an
/// upgrade may add content rows and nothing else, opening a new exercise may
/// write only the rows an old exercise would have written, and the new exercises
/// are scored by the thresholds the old ones already use. Verdicts are never
/// stored, so each expectation is re-derived from the domain types rather than
/// restated here as a local 5/5 constant.
@MainActor
final class ExpandedExerciseIsolationTests: XCTestCase {
    private static let content = try! ContentLoader.load(bundle: .main)
    private static let newExerciseIds = ["touch", "u-turn", "back-up", "muzzle", "chin-rest",
        "spin", "weave", "tidy-toys", "paw-target",
        "play-end", "stay-60", "recall-15m", "side-switch", "loose-lead-50m", "muzzle-10s",
        "pass-person", "pass-seated-dog", "pass-jogger", "greeting-calm", "pass-moving-group"]
    /// Where the owner's progress lives: none of it may move on its own.
    private static let scoredTables = ["dog", "session", "rep", "session_choice",
                                       "position", "context_progress", "mastery"]

    private var directory: URL!
    private var url: URL!
    private var dogId: String { ProgressRepository.defaultDogId }

    override func setUpWithError() throws {
        directory = FileManager.default.temporaryDirectory
            .appendingPathComponent("pettrainer-b1-iso-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        url = directory.appendingPathComponent("batch-one.sqlite")
        try seedPreBatchOneHistory()
    }

    override func tearDown() {
        try? FileManager.default.removeItem(at: directory)
        super.tearDown()
    }

    // MARK: Fixture

    /// The state a returning owner really has, built only from exercises that
    /// shipped before batch one: a partial `sit` set, a completed `look` set whose
    /// owner choice was applied, a completed `leave` set still awaiting its
    /// choice, and a second dog holding mastery on a non-starting environment. Any
    /// write that strays out of (dog Ã exercise Ã environment) shows up as a diff.
    private func seedPreBatchOneHistory() throws {
        let db = try AppDatabase.open(url: url, content: Self.content)
        let progress = ProgressRepository(db: db)
        _ = try progress.ensureDefaultDog()
        let sessions = SessionRepository(db: db, progress: progress)
        func openSet(_ dog: String, _ exerciseId: String) throws -> StoredSet {
            try sessions.resumableSet(dogId: dog, exerciseId: exerciseId, environmentId: "quiet-room",
                                      stepId: ContentSeeder.stepId(exerciseId: exerciseId, ordinal: 1))
        }

        var sit = try openSet(dogId, "sit")
        sit = try sessions.recordRep(.hit, sessionId: sit.sessionId)
        _ = try sessions.recordRep(.miss, sessionId: sit.sessionId)

        var look = try openSet(dogId, "look")
        for _ in 0..<TrainingRules.setSize {
            look = try sessions.recordRep(.hit, sessionId: look.sessionId)
        }
        let applied = try progress.applyOwnerChoice(
            sessionId: look.sessionId, dogId: dogId, exerciseId: "look", delta: 1,
            stepCount: Self.content.exercise(id: "look")!.steps.count,
            ladder: Self.content.environmentLadder, startingEnvironmentId: "quiet-room")
        XCTAssertTrue(applied, "fixture choice was unexpectedly rejected")

        var leave = try openSet(dogId, "leave")
        for _ in 0..<TrainingRules.setSize {
            leave = try sessions.recordRep(.hit, sessionId: leave.sessionId)
        }

        try db.run("INSERT INTO dog VALUES ('dog-b','B',NULL,'2026-01-01T00:00:00Z');")
        try progress.earnMasteryPush(dogId: "dog-b", exerciseId: "sit",
                                     environmentId: "own-garden-quiet", stepOrdinal: 1)
        _ = try progress.position(dogId: "dog-b", exerciseId: "come",
                                  startingEnvironmentId: "quiet-room")
    }

    // MARK: Raw dumps

    /// Every scored and content row, rendered exactly and ordered by rowid — a
    /// delta anywhere shows up as a diff, not a lucky count match. Opens the file
    /// *without* seeding: a dump that reseeded would repair the very drift it is
    /// meant to catch.
    private func rawDump() throws -> [String: [String]] {
        let db = try SQLiteDatabase(url: url)
        _ = try MigrationRunner.runMigrations(on: db)
        var out: [String: [String]] = [:]
        for table in Self.scoredTables + ["exercise", "step"] {
            let rows = try db.query("SELECT * FROM \(table) ORDER BY rowid")
            out[table] = rows.map { row in
                row.keys.sorted().map { key in
                    let value: String
                    switch row[key] {
                    case .text(let text)?: value = text
                    case .integer(let number)?: value = String(number)
                    case .real(let double)?: value = String(double)
                    case .null?: value = "<null>"
                    case .none: value = "<absent>"
                    }
                    return "\(key)=\(value)"
                }.joined(separator: "|")
            }
        }
        out["schema"] = try db.query("PRAGMA user_version").flatMap { row in
            row.keys.map { "\($0)=\(String(describing: row[$0]))" }
        }
        return out
    }

    /// Rows of one table that belong to a single exercise.
    private func rows(_ dump: [String: [String]], _ table: String, exerciseId: String) -> [String] {
        (dump[table] ?? []).filter {
            $0.contains("exercise_id=\(exerciseId)") || $0.contains("step_id=\(exerciseId)#")
        }
    }

    /// The raw reps behind one exercise, as exact rows: a `rep` row carries only a
    /// session id, so the exercise is reachable only through the join.
    private func repRows(_ db: SQLiteDatabase, exerciseId: String) throws -> [String] {
        let rows = try db.query("""
        SELECT st.id AS step_id, r.ordinal AS ordinal, r.outcome AS outcome
        FROM rep r
        JOIN session s ON s.id = r.session_id
        JOIN step st ON st.id = s.step_id
        WHERE st.exercise_id = ?
        ORDER BY s.rowid, r.ordinal;
        """, [.text(exerciseId)])
        return rows.map { row in
            ["step_id", "ordinal", "outcome"].compactMap { key -> String? in
                guard let value = row[key] else { return nil }
                switch value {
                case .text(let text): return "\(key)=\(text)"
                case .integer(let number): return "\(key)=\(number)"
                case .real(let double): return "\(key)=\(double)"
                case .null: return "\(key)=<null>"
                }
            }.joined(separator: "|")
        }
    }

    /// The same content rows as they looked before these additive exercise batches.
    private func rowsWithoutBatchOne(_ dump: [String: [String]], _ table: String) -> [String] {
        (dump[table] ?? []).filter { row in
            let fields = row.split(separator: "|").map(String.init)
            return !Self.newExerciseIds.contains { id in
                fields.contains("id=\(id)") || fields.contains("exercise_id=\(id)")
                    || fields.contains { $0.hasPrefix("step_id=\(id)#") }
            }
        }
    }

    // MARK: 1. Offline upgrade

    /// An install that predates the additive exercises must gain them on its next
    /// launch and lose nothing else: no rep rewritten, no position moved, no schema
    /// bump — and re-seeding may not accumulate rows on later launches.
    func testReseedAfterUpgradeAddsTheNewExercisesAndPreservesHistory() throws {
        let before = try rawDump()
        XCTAssertFalse((before["session"] ?? []).isEmpty, "the fixture must exist")
        XCTAssertEqual(before["dog"]?.count, 2, "the fixture must hold two dogs")
        XCTAssertGreaterThanOrEqual(before["context_progress"]?.count ?? 0, 1,
                                    "the fixture must hold a non-starting environment")

        // Simulate the database of an install that never saw batch one.
        let db = try SQLiteDatabase(url: url)
        _ = try MigrationRunner.runMigrations(on: db)
        for id in Self.newExerciseIds {
            try db.run("DELETE FROM exercise_prerequisite WHERE exercise_id = ? OR requires_id = ?;",
                       [.text(id), .text(id)])
            try db.run("DELETE FROM exercise_name WHERE exercise_id = ?;", [.text(id)])
            try db.run("DELETE FROM step WHERE exercise_id = ?;", [.text(id)])
            try db.run("DELETE FROM exercise WHERE id = ?;", [.text(id)])
        }

        // Removing content must not touch a byte of progress: a cascade that looks
        // convenient here is exactly what would destroy the owner's history.
        let downgraded = try rawDump()
        for table in Self.scoredTables {
            XCTAssertEqual(downgraded[table], before[table],
                           "deleting batch-one content rows moved \(table)")
        }
        XCTAssertEqual(downgraded["exercise"], rowsWithoutBatchOne(before, "exercise"))
        XCTAssertEqual(downgraded["step"], rowsWithoutBatchOne(before, "step"))

        // The next launch of the newer app: open → migrate → seed.
        let upgraded = try AppDatabase.open(url: url, content: Self.content)
        let reseeded = try rawDump()
        XCTAssertEqual(reseeded, before, "reseeding after an upgrade moved an existing row")
        for id in Self.newExerciseIds {
            XCTAssertEqual(reseeded["exercise"]?.filter {
                $0.split(separator: "|").map(String.init).contains("id=\(id)")
            }.count, 1,
                           "\(id) did not come back in `exercise`")
            // Step identity is `<exerciseId>#<ordinal>`; the ladder must come back
            // rung by rung or a stored `step_id` points at the wrong instruction.
            let steps = try upgraded.query(
                "SELECT id FROM step WHERE exercise_id = ? ORDER BY ordinal;", [.text(id)])
            XCTAssertEqual(
                steps.compactMap { row -> String? in
                    if case .text(let value)? = row["id"] { return value }
                    return nil
                },
                (1...Self.content.exercise(id: id)!.steps.count)
                    .map { ContentSeeder.stepId(exerciseId: id, ordinal: $0) },
                "\(id) steps did not come back in ordinal order")
        }

        // Seeding is idempotent: relaunches may not accumulate content rows.
        _ = try AppDatabase.open(url: url, content: Self.content)
        let secondLaunch = try rawDump()
        XCTAssertEqual(secondLaunch, reseeded, "a relaunch changed storage: seeding is not idempotent")
        _ = try AppDatabase.open(url: url, content: Self.content)
        XCTAssertEqual(try rawDump(), secondLaunch, "a third relaunch changed storage")
    }

    // MARK: 2. Lazy initialization

    /// Opening a never-seen exercise writes exactly the ordinary lazy rows — one
    /// position at step 1 in the starting environment plus one empty set — the same
    /// footprint every other exercise has (CONV-002).
    func testOpeningNewExerciseWritesOnlyItsLazyRows() throws {
        let model = AppModel(bundle: .main, databaseURL: url)
        XCTAssertEqual(model.state, .ready)
        let before = try rawDump()
        XCTAssertNil(model.positions["back-up"], "the fixture must leave the new exercise untouched")

        let set = try model.makeSessionModel(exerciseId: "back-up")
        try model.reload()
        XCTAssertEqual(set.position, Position(stepOrdinal: 1, environmentId: "quiet-room"))
        XCTAssertEqual(set.reps, [], "a first visit may not invent repetitions")
        XCTAssertEqual(model.positions["back-up"],
                       Position(stepOrdinal: 1, environmentId: "quiet-room"))

        let opened = try rawDump()
        XCTAssertEqual(opened["session"]?.count, (before["session"]?.count ?? 0) + 1,
                       "opening a fresh exercise must create exactly one empty set")
        XCTAssertEqual(opened["rep"], before["rep"], "opening an exercise recorded a rep")
        for table in ["mastery", "context_progress", "session_choice", "dog", "schema",
                      "exercise", "step"] {
            XCTAssertEqual(opened[table], before[table], "opening a fresh exercise moved \(table)")
        }
        XCTAssertEqual(opened["position"]?.count, (before["position"]?.count ?? 0) + 1,
                       "exactly one position row may appear, for the current dog")
        XCTAssertTrue((opened["position"] ?? []).contains {
            $0.contains("dog_id=\(dogId)|") && $0.contains("exercise_id=back-up|")
                && $0.contains("step_ordinal=1|") && $0.contains("environment_id=quiet-room|")
        }, "the new position row is not step 1 in the starting environment")

        _ = try model.makeSessionModel(exerciseId: "back-up")
        try model.reload()
        XCTAssertEqual(try rawDump(), opened, "a second open duplicated the pending set")
    }

    // MARK: 3. Verdict thresholds

    /// A `back-up` set earns nothing special: the verdict derived from its raw reps
    /// is the band the domain already assigns, with `push` reserved for a full set
    /// of hits, an unfinished set silent, and an abandoned one never scoring.
    func testVerdictsForNewExercisesUseTheExistingThresholds() throws {
        let db = try AppDatabase.open(url: url, content: Self.content)
        let progress = ProgressRepository(db: db)
        let sessions = SessionRepository(db: db, progress: progress)
        let stepId = ContentSeeder.stepId(exerciseId: "back-up", ordinal: 1)
        var pushedHitCounts: [Int] = []

        for hits in 0...TrainingRules.setSize {
            let outcomes = Array(repeating: RepOutcome.hit, count: hits)
                + Array(repeating: .miss, count: TrainingRules.setSize - hits)
            // The choice clears the completed set so the next round is a real set.
            let set = try completeSet(sessions, progress, dogId: dogId, exerciseId: "back-up",
                                      stepId: stepId, outcomes: outcomes, choiceDelta: 0)
            // Expectation taken from the domain's own verdict rule, not a local
            // restatement of its thresholds.
            let expected = try VerdictRules.verdictForSet(outcomes)
            XCTAssertEqual(set.reps, outcomes, "\(hits)/\(TrainingRules.setSize): raw reps drifted")
            XCTAssertEqual(set.verdict, expected,
                           "\(hits)/\(TrainingRules.setSize) derived an unexpected verdict")
            XCTAssertEqual(try sessions.set(sessionId: set.sessionId).verdict, expected,
                           "the verdict must survive as a derivation of stored rows")
            if set.verdict == .push { pushedHitCounts.append(hits) }
        }
        XCTAssertEqual(pushedHitCounts, [TrainingRules.setSize],
                       "push is reserved for a full set of hits")

        // Four hits and a cancelled fifth: a cancelled rep is a failure, so this is
        // `stick` — the widely copied 80% rule would call it `push`.
        let cancelled = try completeSet(sessions, progress, dogId: dogId, exerciseId: "back-up",
                                        stepId: stepId,
                                        outcomes: [.hit, .hit, .hit, .hit, .cancelled],
                                        choiceDelta: 0)
        XCTAssertEqual(cancelled.verdict, .stick)
        XCTAssertNotEqual(cancelled.verdict, .push,
                          "a cancelled repetition must never read as a push")

        // An unfinished set is not a completed five-repetition set: no verdict.
        var partial = try sessions.resumableSet(dogId: dogId, exerciseId: "back-up",
                                                environmentId: "quiet-room", stepId: stepId)
        for _ in 0..<(TrainingRules.setSize - 1) {
            partial = try sessions.recordRep(.hit, sessionId: partial.sessionId)
        }
        XCTAssertEqual(partial.reps.count, TrainingRules.setSize - 1)
        XCTAssertEqual(partial.lifecycle, .active)
        XCTAssertNil(partial.verdict, "a set below the full size may not carry a verdict")

        // Abandonment keeps the raw rows and still earns no verdict.
        let abandoned = try sessions.abandon(sessionId: partial.sessionId)
        XCTAssertEqual(abandoned.lifecycle, .abandoned)
        XCTAssertNil(abandoned.verdict, "an abandoned set never earns a completed verdict")
        XCTAssertEqual(abandoned.reps, Array(repeating: RepOutcome.hit,
                                            count: TrainingRules.setSize - 1),
                       "abandonment must retain the raw reps")

        // …and they are still there after the file is opened again.
        let reopened = try AppDatabase.open(url: url, content: Self.content)
        let reread = try SessionRepository(db: reopened, progress: ProgressRepository(db: reopened))
            .set(sessionId: abandoned.sessionId)
        XCTAssertEqual(reread.reps, abandoned.reps, "reopening lost the raw reps")
        XCTAssertNil(reread.verdict, "a reopened abandoned set must not score")
    }

    // MARK: 4. Isolation by dog and environment

    /// A push on a new exercise belongs to one dog in one place. Nothing may leak to
    /// the other dog, to another exercise, or to an environment the owner has not
    /// earned — and entering a harder place must be the existing environment-
    /// regression rule, not a batch-one rule of its own.
    func testNewExerciseProgressIsIsolatedByDogAndEnvironment() throws {
        let db = try AppDatabase.open(url: url, content: Self.content)
        let progress = ProgressRepository(db: db)
        let sessions = SessionRepository(db: db, progress: progress)
        _ = try progress.position(dogId: "dog-b", exerciseId: "back-up",
                                  startingEnvironmentId: "quiet-room")
        let before = try rawDump()
        let lookMasteryBefore = try progress.mastery(dogId: dogId)["look"]
        XCTAssertNotNil(lookMasteryBefore, "the fixture must hold scored `look` progress")
        var rawRepsBefore: [(exerciseId: String, reps: [String])] = []
        for exerciseId in ["sit", "look", "leave"] {
            rawRepsBefore.append((exerciseId, try repRows(db, exerciseId: exerciseId)))
        }
        XCTAssertFalse(rawRepsBefore.contains { $0.reps.isEmpty },
                       "the fixture must hold raw reps for the older exercises")

        _ = try completeSet(sessions, progress, dogId: dogId, exerciseId: "back-up",
                            stepId: ContentSeeder.stepId(exerciseId: "back-up", ordinal: 1),
                            outcomes: Array(repeating: RepOutcome.hit, count: TrainingRules.setSize),
                            choiceDelta: 1)

        let after = try rawDump()
        // The other dog's `back-up` stays where its own first visit left it.
        XCTAssertEqual(try progress.position(dogId: "dog-b", exerciseId: "back-up",
                                             startingEnvironmentId: "quiet-room"),
                       Position(stepOrdinal: 1, environmentId: "quiet-room"))
        XCTAssertEqual(rows(after, "position", exerciseId: "back-up").filter { $0.contains("dog_id=dog-b|") },
                       rows(before, "position", exerciseId: "back-up").filter { $0.contains("dog_id=dog-b|") },
                       "another dog's back-up position moved")
        XCTAssertNil(try progress.mastery(dogId: "dog-b")["back-up"],
                     "a push on one dog must never earn mastery for another")
        // The other exercises of the same dog are untouched.
        for exerciseId in ["sit", "look", "leave"] {
            for table in ["position", "context_progress", "mastery", "session"] {
                XCTAssertEqual(rows(after, table, exerciseId: exerciseId),
                               rows(before, table, exerciseId: exerciseId),
                               "\(exerciseId) moved in \(table) while back-up was trained")
            }
        }
        for snapshot in rawRepsBefore {
            XCTAssertEqual(try repRows(db, exerciseId: snapshot.exerciseId), snapshot.reps,
                           "training back-up rewrote \(snapshot.exerciseId)'s raw history")
        }
        XCTAssertEqual(try progress.mastery(dogId: dogId)["look"], lookMasteryBefore,
                       "the default dog's look mastery moved while back-up was trained")
        XCTAssertEqual(try progress.mastery(dogId: "dog-b")["sit"]?["own-garden-quiet"], 1,
                       "another dog's mastery in its own environment moved")

        // Climb the quiet-room ladder and roll over into the next environment,
        // through the same owner choice the set screen uses.
        let stepCount = Self.content.exercise(id: "back-up")!.steps.count
        let ladder = Self.content.environmentLadder
        var position = try progress.position(dogId: dogId, exerciseId: "back-up",
                                             startingEnvironmentId: "quiet-room")
        let firstRungOfTheClimb = position.stepOrdinal
        var moves = 0
        while position.environmentId == "quiet-room", moves <= stepCount {
            _ = try completeSet(sessions, progress, dogId: dogId, exerciseId: "back-up",
                                stepId: ContentSeeder.stepId(exerciseId: "back-up",
                                                             ordinal: position.stepOrdinal),
                                outcomes: Array(repeating: .hit, count: TrainingRules.setSize),
                                choiceDelta: 1)
            position = try progress.position(dogId: dogId, exerciseId: "back-up",
                                             startingEnvironmentId: "quiet-room")
            moves += 1
        }
        // One push per rung still standing, and the roll-over itself is the last.
        XCTAssertEqual(moves, stepCount - firstRungOfTheClimb + 1,
                       "the ladder moved with a different number of pushes than it has rungs")
        XCTAssertEqual(position.environmentId,
                       try XCTUnwrap(Progression.nextEnvironment("quiet-room", ladder: ladder)),
                       "the move did not land on the next rung of the existing ladder")
        XCTAssertEqual(position.stepOrdinal,
                       try Progression.stepAfterEnvironmentChange(stepCount: stepCount),
                       "the harder environment produced a step no existing rule explains")
    }

    // MARK: 5. Interruption

    /// Two reps recorded and the phone killed: the same set comes back with the same
    /// two raw rows, no second set, no silently completed five. The failed-write
    /// half reuses the existing one-shot `SessionFault` seam.
    func testInterruptedTwoRepSetResumesWithoutDuplication() throws {
        let db = try AppDatabase.open(url: url, content: Self.content)
        let progress = ProgressRepository(db: db)
        let sessions = SessionRepository(db: db, progress: progress)
        let stepId = ContentSeeder.stepId(exerciseId: "u-turn", ordinal: 1)
        var set = try sessions.resumableSet(dogId: dogId, exerciseId: "u-turn",
                                            environmentId: "quiet-room", stepId: stepId)
        set = try sessions.recordRep(.hit, sessionId: set.sessionId)
        set = try sessions.recordRep(.miss, sessionId: set.sessionId)
        let before = try rawDump()
        XCTAssertEqual(before["session"]?.filter { $0.contains("step_id=u-turn#1") }.count, 1,
                       "the fixture must hold exactly one u-turn set")

        // Kill/relaunch: a fresh open of the same file, then resume.
        let reopened = try AppDatabase.open(url: url, content: Self.content)
        let resumed = try SessionRepository(db: reopened, progress: ProgressRepository(db: reopened))
            .resumableSet(dogId: dogId, exerciseId: "u-turn", environmentId: "quiet-room", stepId: stepId)
        XCTAssertEqual(resumed.sessionId, set.sessionId, "relaunch opened a different set")
        XCTAssertEqual(resumed.reps, [.hit, .miss], "relaunch lost or duplicated a raw rep")
        XCTAssertEqual(resumed.lifecycle, .active, "two reps must not auto-complete a set")
        XCTAssertNil(resumed.verdict)
        XCTAssertEqual(try rawDump(), before, "reopening the same file wrote rows of its own")

        // A failed rep write: nothing commits, and the owner's retry adds exactly
        // the one intended repetition.
        let model = AppModel(bundle: .main, databaseURL: url)
        XCTAssertEqual(model.state, .ready)
        let screen = try model.makeSessionModel(exerciseId: "u-turn")
        XCTAssertEqual(screen.reps, [.hit, .miss], "the screen must resume the committed reps")
        let beforeFailure = try rawDump()

        model.armSessionFaultForTests(.repWrite)
        XCTAssertEqual(screen.record(.hit), .failed, "an armed fault must fail the write")
        XCTAssertEqual(screen.reps, [.hit, .miss], "the counter may not advance past committed storage")
        XCTAssertEqual(try rawDump(), beforeFailure, "a failed rep write reached storage")

        XCTAssertEqual(screen.record(.hit), .committed, "the retry must reach the real repository")
        let afterRetry = try rawDump()
        XCTAssertEqual(afterRetry["rep"]?.count, (beforeFailure["rep"]?.count ?? 0) + 1,
                       "the retry applied only the intended repetition")
        XCTAssertEqual(afterRetry["session"]?.count, beforeFailure["session"]?.count,
                       "a retry may not open a second set")
    }

    // MARK: Helpers

    /// Records a full set through the repository path the set screen itself uses
    /// and, when `choiceDelta` is given, applies the owner's choice so the
    /// completed set stops being the resumable one.
    @discardableResult
    private func completeSet(_ sessions: SessionRepository, _ progress: ProgressRepository,
                             dogId: String, exerciseId: String, stepId: String,
                             outcomes: [RepOutcome], choiceDelta: Int?) throws -> StoredSet {
        precondition(outcomes.count == TrainingRules.setSize, "a scored set is a full set")
        var set = try sessions.resumableSet(dogId: dogId, exerciseId: exerciseId,
                                            environmentId: "quiet-room", stepId: stepId)
        for outcome in outcomes {
            set = try sessions.recordRep(outcome, sessionId: set.sessionId)
        }
        XCTAssertEqual(set.lifecycle, .completed, "a full set must complete atomically")
        if let delta = choiceDelta {
            let applied = try progress.applyOwnerChoice(
                sessionId: set.sessionId, dogId: dogId, exerciseId: exerciseId, delta: delta,
                stepCount: Self.content.exercise(id: exerciseId)!.steps.count,
                ladder: Self.content.environmentLadder, startingEnvironmentId: "quiet-room")
            XCTAssertTrue(applied, "test fixture choice was unexpectedly duplicated")
        }
        return set
    }

    // MARK: 6. Batch-by-batch reseed (task 6.1)

    /// Real owners receive these exercises one release at a time: an install that
    /// already holds batch one may later gain batch three alone. Removing one
    /// batch’s content rows and launching again must restore exactly that batch,
    /// leave the other two byte-for-byte where they were, and never touch a scored
    /// row. Content rows are compared as multisets because restored rows are written
    /// again and may return in a different physical order.
    func testEachBatchReseedsIndependentlyAndLeavesTheRestIntact() throws {
        let batches: [[String]] = [
            ["touch", "u-turn", "back-up"],
            ["muzzle", "chin-rest"],
            ["spin", "weave", "tidy-toys", "paw-target"],
            ["play-end", "stay-60", "recall-15m", "side-switch", "loose-lead-50m", "muzzle-10s"],
        ]
        func contentRows(_ dump: [String: [String]], _ id: String) -> [String] {
            (dump["exercise"] ?? []).filter { $0.contains("id=\(id)|") }
                + (dump["step"] ?? []).filter { $0.contains("exercise_id=\(id)|") }
        }
        let pristine = try rawDump()
        XCTAssertFalse(pristine["exercise"]!.isEmpty, "the fixture must hold content")

        for batch in batches {
            let others = Self.newExerciseIds.filter { !batch.contains($0) }
            let db = try SQLiteDatabase(url: url)
            _ = try MigrationRunner.runMigrations(on: db)
            for id in batch {
                try db.run("DELETE FROM exercise_prerequisite WHERE exercise_id = ? OR requires_id = ?;",
                           [.text(id), .text(id)])
                try db.run("DELETE FROM exercise_name WHERE exercise_id = ?;", [.text(id)])
                try db.run("DELETE FROM step WHERE exercise_id = ?;", [.text(id)])
                try db.run("DELETE FROM exercise WHERE id = ?;", [.text(id)])
            }

            let without = try rawDump()
            for table in Self.scoredTables {
                XCTAssertEqual(without[table], pristine[table],
                               "removing \(batch.joined(separator: ", ")) moved \(table)")
            }
            for id in others {
                XCTAssertEqual(contentRows(without, id), contentRows(pristine, id),
                               "deleting another batch rewrote \(id)’s content rows")
            }
            for id in batch {
                XCTAssertTrue(contentRows(without, id).isEmpty, "\(id) survived its own deletion")
            }

            // The next launch: open → migrate → seed.
            _ = try AppDatabase.open(url: url, content: Self.content)
            let after = try rawDump()
            // Restored rows are new rows: the content tables are compared as sets of
            // exact rows, because physical insertion order is not a promise.
            for table in ["exercise", "step", "schema"] {
                XCTAssertEqual((after[table] ?? []).sorted(), (pristine[table] ?? []).sorted(),
                               "reseeding changed the content of \(table)")
            }
            for table in Self.scoredTables {
                XCTAssertEqual(after[table], pristine[table],
                               "reseeding \(batch.joined(separator: ", ")) scored the owner’s history again")
            }
            for id in Self.newExerciseIds {
                XCTAssertEqual(contentRows(after, id).sorted(), contentRows(pristine, id).sorted(),
                               "\(id) did not return identical content rows")
            }
        }
    }

    // MARK: 7. The new ladders obey the domain progression policy (task 6.2)

    /// `spin` is the longest new ladder and the only one that can reach its top rung
    /// in this change; `weave` starts the drop-at-the-bottom case. Neither may invent
    /// its own offset: the environment roll-over and the step clamp are the existing
    /// rules, applied through the same repository path the set screen uses.
    func testNewLaddersMoveByTheDomainPolicyNotAUILiteral() throws {
        let db = try AppDatabase.open(url: url, content: Self.content)
        let progress = ProgressRepository(db: db)
        let sessions = SessionRepository(db: db, progress: progress)
        let spinSteps = try XCTUnwrap(Self.content.exercise(id: "spin")?.steps.count)
        XCTAssertEqual(spinSteps, 10, "the approved spin ladder has ten rungs")

        // 7.1 Climbing rung by rung with confirmed 5/5 sets: each push advances
        // exactly one step, and the push on the very last rung rolls the dog over to
        // the next environment and back down the step axis — by the domain’s
        // amount, never by an offset invented here.
        for ordinal in 1...(spinSteps - 1) {
            _ = try completeSet(sessions, progress, dogId: dogId, exerciseId: "spin",
                                stepId: ContentSeeder.stepId(exerciseId: "spin", ordinal: ordinal),
                                outcomes: Array(repeating: .hit, count: TrainingRules.setSize),
                                choiceDelta: 1)
            let climbed = try progress.position(dogId: dogId, exerciseId: "spin",
                                               startingEnvironmentId: "quiet-room")
            XCTAssertEqual(climbed, Position(stepOrdinal: ordinal + 1, environmentId: "quiet-room"),
                           "rung \(ordinal) did not advance exactly one step")
        }
        let topStep = ContentSeeder.stepId(exerciseId: "spin", ordinal: spinSteps)
        let top = try completeSet(sessions, progress, dogId: dogId, exerciseId: "spin",
                                  stepId: topStep,
                                  outcomes: Array(repeating: .hit, count: TrainingRules.setSize),
                                  choiceDelta: 1)
        XCTAssertEqual(top.verdict, .push)
        let rolled = try progress.position(dogId: dogId, exerciseId: "spin",
                                           startingEnvironmentId: "quiet-room")
        XCTAssertNotEqual(rolled.environmentId, "quiet-room",
                          "a push at the top rung of a new ladder did not roll over")
        XCTAssertEqual(Self.content.environmentLadder.firstIndex(of: rolled.environmentId),
                       (try XCTUnwrap(Self.content.environmentLadder.firstIndex(of: "quiet-room"))) + 1,
                       "the roll-over skipped an environment rung")
        XCTAssertEqual(rolled.stepOrdinal,
                       try Progression.stepAfterEnvironmentChange(stepCount: spinSteps),
                       "the drop-back after an environment change is not the domain’s rule")
        XCTAssertLessThan(rolled.stepOrdinal, spinSteps,
                          "an environment change may not keep the top rung")

        // 7.2 A drop on the first rung in the starting environment clamps: no step
        // zero, and no silent step sideways into a harder environment.
        let weaveStep = ContentSeeder.stepId(exerciseId: "weave", ordinal: 1)
        _ = try completeSet(sessions, progress, dogId: dogId, exerciseId: "weave",
                            stepId: weaveStep,
                            outcomes: Array(repeating: .miss, count: TrainingRules.setSize),
                            choiceDelta: -1)
        let clamped = try progress.position(dogId: dogId, exerciseId: "weave",
                                            startingEnvironmentId: "quiet-room")
        XCTAssertEqual(clamped, Position(stepOrdinal: 1, environmentId: "quiet-room"),
                       "a drop below the first rung invented a step or an environment")

        // 7.3 Progress stays inside (dog Ã exercise Ã environment): dog B has seen
        // none of this and starts where every unvisited exercise starts.
        let otherDog = try progress.position(dogId: "dog-b", exerciseId: "spin",
                                             startingEnvironmentId: "quiet-room")
        XCTAssertEqual(otherDog, Position(stepOrdinal: 1, environmentId: "quiet-room"),
                       "dog B inherited dog A’s spin progress")

        // 7.4 Verdicts are never stored: the raw rows say only what happened, so
        // the same five reps must keep deriving the same verdict after a relaunch.
        let schema = try SQLiteDatabase(url: url)
        _ = try MigrationRunner.runMigrations(on: schema)
        for table in ["session", "rep", "context_progress", "mastery"] {
            let columns = try schema.query("PRAGMA table_info(\(table))").compactMap { row -> String? in
                if case .text(let name)? = row["name"] { return name }
                return nil
            }
            XCTAssertFalse(columns.contains { $0.contains("verdict") },
                           "\(table) stores a verdict: \(columns)")
        }
        let reopened = try AppDatabase.open(url: url, content: Self.content)
        let revived = try SessionRepository(db: reopened,
                                            progress: ProgressRepository(db: reopened))
            .set(sessionId: top.sessionId)
        XCTAssertEqual(revived.reps, Array(repeating: .hit, count: TrainingRules.setSize))
        XCTAssertEqual(revived.verdict, .push,
                       "the verdict is supposed to be re-derived from raw reps")
    }
}
