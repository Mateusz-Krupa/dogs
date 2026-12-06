import XCTest

/// Audits 2 and 3 — the behaviour the owner actually gets back.
///
/// The earlier visual audit only *attached* a screenshot after abandonment, so
/// a stranded screen could still be green. These tests assert what happens
/// next: the screen, the counter, and the one mutation a retry is allowed to
/// make. Element identity comes from stable accessibility identifiers where
/// they exist and from label containment for localized copy (plain `Text` has
/// no identifier), per the suite's established helpers.
///
/// Storage faults are armed through the Debug-only `PETTRAINER_FAULT` launch
/// environment — one fault per launch, so the retry afterwards reaches real
/// storage. Every run uses its own isolated database name.
final class SessionRecoveryUITests: XCTestCase {
    /// First lookup after a fresh install needs the catalogue-load budget (PIT-003).
    private let coldLaunch: TimeInterval = 30
    private let timeout: TimeInterval = 8

    // MARK: Helpers

    private func makeApp(lang: String, dbName: String, fault: String? = nil) -> XCUIApplication {
        let app = XCUIApplication()
        var env = ["PETTRAINER_DB_NAME": dbName]
        if let fault { env["PETTRAINER_FAULT"] = fault }
        app.launchEnvironment = env
        app.launchArguments = ["-app.language", "system", "-AppleLanguages", "(\(lang))"]
        return app
    }

    private func attach(_ label: String, _ app: XCUIApplication) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.lifetime = .keepAlways
        attachment.name = label
        add(attachment)
    }

    private func labelled(_ texts: [String], in app: XCUIApplication,
                          element: XCUIElement.ElementType = .button) -> XCUIElement {
        let predicate = NSPredicate(
            format: texts.map { _ in "label CONTAINS[cd] %@" }.joined(separator: " OR "),
            argumentArray: texts)
        return app.descendants(matching: element).matching(predicate).firstMatch
    }

    private func identifier(_ id: String, in app: XCUIApplication,
                            element: XCUIElement.ElementType = .button) -> XCUIElement {
        app.descendants(matching: element).matching(identifier: id).firstMatch
    }

    @discardableResult
    private func tap(_ element: XCUIElement, timeout: TimeInterval = 6) -> Bool {
        guard element.waitForExistence(timeout: timeout), element.isHittable else { return false }
        element.tap()
        return true
    }

    private func expect(_ element: XCUIElement, _ message: String,
                        timeout: TimeInterval = 8, file: StaticString = #filePath,
                        line: UInt = #line) {
        XCTAssertTrue(element.waitForExistence(timeout: timeout), message, file: file, line: line)
    }

    private func scrollIntoView(_ element: XCUIElement, in app: XCUIApplication, margin: CGFloat = 140) {
        for _ in 0..<20 {
            guard element.exists else { return }
            let frame = element.frame
            if frame.minY >= 0, frame.maxY <= app.frame.height - margin { return }
            if frame.maxY > app.frame.height - margin { app.swipeUp() } else { app.swipeDown() }
        }
    }

    private func openExercise(_ id: String, in app: XCUIApplication) {
        let card = app.buttons["exercise-link-\(id)"]
        expect(card, "exercise card \(id) missing", timeout: coldLaunch)
        scrollIntoView(card, in: app)
        XCTAssertTrue(card.isHittable, "exercise card \(id) never became hittable")
        card.tap()
    }

    /// The pips row and its counter are one combined element.
    private func expectCounter(_ value: String, in app: XCUIApplication,
                               file: StaticString = #filePath, line: UInt = #line) {
        let counter = labelled(["Rep \(value)", "Powtórzenie \(value)"], in: app, element: .staticText)
        XCTAssertTrue(counter.waitForExistence(timeout: timeout),
                      "counter never showed '\(value)'", file: file, line: line)
    }

    private func expectStep(_ value: String, in app: XCUIApplication,
                            file: StaticString = #filePath, line: UInt = #line) {
        let meta = labelled(["step \(value)", "krok \(value)"], in: app, element: .staticText)
        XCTAssertTrue(meta.waitForExistence(timeout: timeout),
                      "the bar never showed '\(value)'", file: file, line: line)
    }

    private func tapHit(_ app: XCUIApplication, _ times: Int) {
        for _ in 0..<times {
            XCTAssertTrue(tap(labelled(["Got it", "Zaliczone"], in: app)), "hit control not tappable")
        }
    }

    /// True when the catalogue root is on screen: the exercise cards are there
    /// and no dock control exists.
    private func assertAtCatalogueRoot(_ app: XCUIApplication, _ context: String,
                                       file: StaticString = #filePath, line: UInt = #line) {
        let card = app.buttons["exercise-link-sit"]
        XCTAssertTrue(card.waitForExistence(timeout: timeout),
                      "\(context): never returned to the catalogue", file: file, line: line)
        XCTAssertFalse(labelled(["Got it", "Zaliczone"], in: app).exists,
                       "\(context): the exercise dock is still on screen", file: file, line: line)
    }

    // MARK: Audit 2 — abandonment is a usable outcome

    func testAbandonReturnsToCatalogueAndReopensAtZeroThenRecords() {
        let db = "uitest-recover-abandon-\(UUID().uuidString).sqlite"
        var app = makeApp(lang: "en", dbName: db)
        app.launch()
        openExercise("sit", in: app)
        tapHit(app, 2)
        expectCounter("2 of 5", in: app)
        attach("a1-two-reps-before-abandon", app)

        XCTAssertTrue(tap(identifier("session-abandon", in: app)), "abandon control missing")
        app.terminate()

        // A committed abandonment must have taken the owner to the catalogue,
        // so a relaunch is the honest test of the reopened state, not of a
        // stale screen: 0 of 5 at the same position.
        app = makeApp(lang: "en", dbName: db)
        app.launch()
        openExercise("sit", in: app)
        expectCounter("0 of 5", in: app)
        XCTAssertFalse(labelled(["Rep 2 of 5"], in: app, element: .staticText).exists,
                       "the abandoned set's reps resurfaced in the reopened set")
        attach("a2-reopened-at-zero", app)

        // …and the reopened set really records.
        tapHit(app, 1)
        expectCounter("1 of 5", in: app)
        attach("a3-new-rep-recorded", app)
        app.terminate()
    }

    func testAbandonLeavesExerciseForCatalogueInPlace() {
        // The same contract inside one session: the screen must not stay put
        // showing an abandoned set (the pre-fix stranded state).
        let app = makeApp(lang: "pl", dbName: "uitest-recover-stay-\(UUID().uuidString).sqlite")
        app.launch()
        openExercise("sit", in: app)
        tapHit(app, 3)
        expectCounter("3 z 5", in: app)
        XCTAssertTrue(tap(identifier("session-abandon", in: app)), "abandon control missing")
        assertAtCatalogueRoot(app, "abandon in-session")
        attach("a4-after-abandon-catalogue-pl", app)
        app.terminate()
    }

    func testAbandonFromGuideEntryReachesCatalogueNotTheGuide() throws {
        // CONV-002: guidance links keep the ordinary lazy-open semantics, and
        // a committed abandonment must clear the whole stack.
        let db = "uitest-recover-guide-\(UUID().uuidString).sqlite"
        let app = makeApp(lang: "en", dbName: db)
        app.launch()
        expect(app.buttons["puppy-link"], "puppy hub entry missing", timeout: coldLaunch)
        app.buttons["puppy-link"].tap()
        let guide = app.buttons["puppy-guide-link-puppy-first-exercises"]
        expect(guide, "first-exercises guide row missing")
        scrollIntoView(guide, in: app)
        guide.tap()
        let practice = app.buttons["puppy-practice-link-look"]
        expect(practice, "guide practice chip for `look` missing")
        scrollIntoView(practice, in: app)
        practice.tap()

        tapHit(app, 1)
        expectCounter("1 of 5", in: app)
        XCTAssertTrue(tap(identifier("session-abandon", in: app)), "abandon control missing")

        // Catalogue root, not the guide underneath the exercise.
        assertAtCatalogueRoot(app, "abandon from guide")
        XCTAssertFalse(app.buttons["puppy-guide-link-puppy-first-exercises"].exists,
                       "the guide screen is still on screen behind the catalogue")
        attach("a5-abandon-from-guide-to-catalogue", app)
        app.terminate()
    }

    // MARK: Audit 3 — visible loading and operation failures

    func testLoadFailureOffersRetryAndBackAndNeverShowsTrainingControls() {
        let db = "uitest-recover-load-\(UUID().uuidString).sqlite"
        var app = makeApp(lang: "pl", dbName: db)
        app.launch()
        // Seed a real partial set while storage is healthy.
        openExercise("sit", in: app)
        tapHit(app, 2)
        expectCounter("2 z 5", in: app)
        app.terminate()

        app = makeApp(lang: "pl", dbName: db, fault: "position-read")
        app.launch()
        openExercise("sit", in: app)
        expect(identifier("session-load-error", in: app, element: .staticText),
               "the failed load showed no localized error")
        expect(identifier("session-load-retry", in: app), "retry control missing")
        expect(identifier("session-load-back", in: app), "back control missing")
        // R-1: no actionable training controls while the position is unknown.
        XCTAssertFalse(labelled(["Zaliczone", "Niezaliczone"], in: app).exists,
                       "rep controls were offered after a failed position read")
        XCTAssertFalse(labelled(["Porzuć serię"], in: app).exists,
                       "abandon was offered after a failed position read")
        attach("b1-load-failure-pl", app)

        XCTAssertTrue(tap(identifier("session-load-retry", in: app)), "retry not tappable")
        expectCounter("2 z 5", in: app)
        XCTAssertFalse(identifier("session-load-error", in: app, element: .staticText).exists,
                       "the error stayed on screen after a successful retry")
        attach("b2-load-retry-resumed-pl", app)
        app.terminate()
    }

    func testFailedRepKeepsTheCounterAndRetryRecordsExactlyOnce() {
        let app = makeApp(lang: "en", dbName: "uitest-recover-rep-\(UUID().uuidString).sqlite",
                          fault: "rep-write")
        app.launch()
        openExercise("sit", in: app)

        XCTAssertTrue(tap(labelled(["Got it"], in: app)), "hit control not tappable")
        expect(identifier("session-operation-failed", in: app, element: .staticText),
               "a failed rep showed no visible recovery message")
        expectCounter("0 of 5", in: app)
        attach("b3-failed-rep-visible", app)

        XCTAssertTrue(tap(labelled(["Got it"], in: app)), "retry tap missed")
        expectCounter("1 of 5", in: app)
        XCTAssertFalse(identifier("session-operation-failed", in: app, element: .staticText).exists,
                       "the failure message survived the successful retry")
        attach("b4-retry-recorded-one-rep", app)
        app.terminate()
    }

    func testCommittedChoiceWithFailedFollowUpOffersReloadOnly() {
        let app = makeApp(lang: "en", dbName: "uitest-recover-choice-\(UUID().uuidString).sqlite",
                          fault: "choice-follow-up")
        app.launch()
        openExercise("sit", in: app)
        tapHit(app, 5)
        XCTAssertTrue(tap(labelled(["Next step"], in: app)), "push choice missing after 5/5")

        // The choice is committed: the dock offers a reload and nothing else.
        expect(identifier("session-reload-state", in: app), "reload recovery control missing")
        XCTAssertFalse(labelled(["Got it", "Missed"], in: app).exists,
                       "stale record controls survived a committed choice")
        XCTAssertFalse(labelled(["Next step"], in: app).exists,
                       "the choice was offered again after it had committed")
        attach("b5-committed-choice-reload-state", app)

        XCTAssertTrue(tap(identifier("session-reload-state", in: app)), "reload not tappable")
        expectStep("2/10", in: app)
        expectCounter("0 of 5", in: app)
        XCTAssertFalse(identifier("session-reload-state", in: app).exists,
                       "the reload card survived a successful reload")
        XCTAssertTrue(tap(labelled(["Got it"], in: app)), "the recovered set cannot record")
        expectCounter("1 of 5", in: app)
        attach("b6-after-reload-committed-position", app)
        app.terminate()
    }
}
