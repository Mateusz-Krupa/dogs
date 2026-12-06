import XCTest
@testable import Pettrainer

/// Reading legal goals never creates training state. Following a practice link
/// uses the same lazy session factory as the ordinary catalogue route.
@MainActor
final class ZurichGoalsIsolationTests: XCTestCase {
    private var directory: URL!
    private var url: URL!

    override func setUpWithError() throws {
        directory = FileManager.default.temporaryDirectory
            .appendingPathComponent("pettrainer-zurich-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        url = directory.appendingPathComponent("training.sqlite")
    }

    override func tearDown() {
        try? FileManager.default.removeItem(at: directory)
        super.tearDown()
    }

    private func trainingRows() throws -> [String: [[String: SQLiteDatabase.Value]]] {
        let content = try ContentLoader.load(bundle: .main)
        let db = try AppDatabase.open(url: url, content: content)
        var result: [String: [[String: SQLiteDatabase.Value]]] = [:]
        for table in ["dog", "position", "session", "rep", "session_choice",
                      "context_progress", "mastery"] {
            result[table] = try db.query("SELECT * FROM \(table) ORDER BY rowid")
        }
        return result
    }

    func testGuideReadIsWriteFreeAndPracticeLinkUsesNormalLazySession() throws {
        let model = AppModel(bundle: .main, databaseURL: url)
        XCTAssertEqual(model.state, .ready)
        let before = try trainingRows()
        let goals = try XCTUnwrap(model.content.zurichGoals)
        XCTAssertEqual(goals.goals.count, 16)
        XCTAssertEqual(try trainingRows(), before,
                       "reading the goal list wrote a training row")

        let goal = try XCTUnwrap(goals.goals.first { $0.code == "1.1.1" })
        XCTAssertEqual(goal.exerciseIds.first, "name")
        let session = try model.makeSessionModel(exerciseId: "name")
        XCTAssertEqual(session.reps, [])
        XCTAssertNil(session.verdict)
        let after = try trainingRows()
        XCTAssertEqual(after["position"]!.count, before["position"]!.count + 1)
        XCTAssertEqual(after["session"]!.count, before["session"]!.count + 1)
        for table in ["rep", "session_choice", "context_progress", "mastery"] {
            XCTAssertEqual(after[table], before[table], "opening a link wrote \(table)")
        }
        let reopened = try model.makeSessionModel(exerciseId: "name")
        XCTAssertEqual(reopened.stored.sessionId, session.stored.sessionId)
        XCTAssertEqual(try trainingRows(), after,
                       "re-entering a link duplicated the empty set")
    }
}
