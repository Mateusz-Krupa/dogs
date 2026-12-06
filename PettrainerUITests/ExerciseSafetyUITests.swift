import XCTest

/// clarify-training-safety-and-privacy (task 5.4) — point-of-use safety on the
/// phone.
///
/// What is asserted is visibility and order, not scoring: the exercise-owned
/// warning and the shared scope notice must be readable above the first
/// instruction on direct entry, and again when the same set is opened a second
/// time (the resumed case, which is where a description hidden in a disclosure
/// used to disappear). No Got it/Missed control is ever tapped, so no verdict,
/// position or rep is produced by these tests.
final class ExerciseSafetyUITests: XCTestCase {
    /// First lookup after a fresh install needs the catalogue-load budget (PIT-003).
    private let coldLaunch: TimeInterval = 30
    private let timeout: TimeInterval = 8

    // MARK: Helpers

    private func makeApp(lang: String, dbName: String) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchEnvironment = ["PETTRAINER_DB_NAME": dbName]
        app.launchArguments = ["-app.language", "system", "-AppleLanguages", "(\(lang))"]
        return app
    }

    private func attach(_ label: String, _ app: XCUIApplication) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.lifetime = .keepAlways
        attachment.name = label
        add(attachment)
    }

    /// Plain `Text` carries a label, not an identifier; container views carry
    /// the identifier (PIT-003).
    private func text(_ needle: String, in app: XCUIApplication) -> XCUIElement {
        app.staticTexts.matching(NSPredicate(format: "label CONTAINS[cd] %@", needle)).firstMatch
    }

private func labelled(_ texts: [String], in app: XCUIApplication,
                          element: XCUIElement.ElementType = .button) -> XCUIElement {
        let predicate = NSPredicate(
            format: texts.map { _ in "label CONTAINS[cd] %@" }.joined(separator: " OR "),
            argumentArray: texts)
        return app.descendants(matching: element).matching(predicate).firstMatch
    }

    private func element(_ id: String, in app: XCUIApplication) -> XCUIElement {
        app.descendants(matching: .any).matching(identifier: id).firstMatch
    }

    private func expect(_ element: XCUIElement, _ message: String,
                        timeout: TimeInterval = 8, file: StaticString = #filePath,
                        line: UInt = #line) {
        XCTAssertTrue(element.waitForExistence(timeout: timeout), message, file: file, line: line)
    }

    private func openExercise(_ id: String, in app: XCUIApplication) {
        let card = app.buttons["exercise-link-\(id)"]
        expect(card, "exercise card \(id) missing", timeout: coldLaunch)
        for _ in 0..<20 {
            guard card.exists else { return }
            if card.frame.minY >= 0, card.frame.maxY <= app.frame.height - 140 { break }
            app.swipeUp()
        }
        XCTAssertTrue(card.isHittable, "exercise card \(id) never became hittable")
        card.tap()
    }

    // MARK: Drop — direct entry and re-entry

    func testDropCarriesItsSafetyWarningBeforeTheInstructionInEnglish() {
        let app = makeApp(lang: "en", dbName: "uitest-safety-drop-en-\(UUID().uuidString).sqlite")
        app.launch()
        openExercise("drop", in: app)

        let safety = element("exercise-safety", in: app)
        expect(safety, "content-owned drop warning missing on direct entry")
        expect(text("never return something the dog picked up", in: app),
               "drop warning loses the never-return rule")
        expect(text("contact your veterinarian immediately", in: app),
               "drop warning loses the immediate veterinary contact")
        expect(text("neither diagnoses nor treats", in: app),
               "shared scope notice missing from the session")

        let instruction = text("You trade, you do not take", in: app)
        expect(instruction, "first drop instruction missing")
        XCTAssertLessThan(safety.frame.minY, instruction.frame.minY,
                          "the warning must sit above the actionable instruction")
        attach("session-drop-english-direct", app)
        app.terminate()
    }

    func testDropWarningIsStillThereWhenTheSameSetIsReopened() {
        // The same database name is the resume path: the set already exists, so
        // the second open exercises a resumed step, not a fresh one.
        let dbName = "uitest-safety-drop-resume-\(UUID().uuidString).sqlite"
        let first = makeApp(lang: "en", dbName: dbName)
        first.launch()
        openExercise("drop", in: first)
        expect(element("exercise-safety", in: first), "warning missing on first open")
        first.terminate()

        let app = makeApp(lang: "en", dbName: dbName)
        app.launch()
        openExercise("drop", in: app)
        expect(element("exercise-safety", in: app),
               "warning lost on the resumed set — the point of the content-owned field")
        expect(text("neither diagnoses nor treats", in: app),
               "scope notice lost on the resumed set")
        // Reading a notice must not create a rep: the counter stays at zero.
        expect(labelled(["Rep 0 of 5", "Powtórzenie 0 z 5"], in: app, element: .staticText),
               "reading the safety notice changed the rep counter")
        attach("session-drop-english-resumed", app)
        app.terminate()
    }

    func testDropCarriesItsSafetyWarningBeforeTheInstructionInPolish() {
        let app = makeApp(lang: "pl", dbName: "uitest-safety-drop-pl-\(UUID().uuidString).sqlite")
        app.launch()
        openExercise("drop", in: app)

        let safety = element("exercise-safety", in: app)
        expect(safety, "polska treść bezpieczeństwa nie wyświetla się przy bezpośrednim wejściu")
        expect(text("nigdy nie oddawaj", in: app), "brak zasady nigdy nie oddawaj znaleziska")
        expect(text("natychmiast skontaktuj się z lekarzem weterynarii", in: app),
               "brak natychmiastowego kontaktu z weterynarzem")
        expect(text("nie stawiają diagnozy", in: app), "brak wspólnego komunikatu o zakresie")
        let instruction = text("Handlujesz, nie zabierasz", in: app)
        expect(instruction, "pierwsze polecenie się nie wyświetla")
        XCTAssertLessThan(safety.frame.minY, instruction.frame.minY,
                          "ostrzeżenie musi być przed poleceniem")
        attach("session-drop-polski-bezposrednio", app)
        app.terminate()
    }

    // MARK: Handling and wait — the other two risk exercises

    func testHandlingWarnsAboutPainAndSuddenChangeInBothLanguages() {
        for (lang, needle, scope) in [("en", "withdrawal, stiffening or pain ends the contact",
                                       "neither diagnoses nor treats"),
                                      ("pl", "wycofanie, sztywnienie lub ból oznaczają koniec kontaktu",
                                       "nie stawiają diagnozy")] {
            let app = makeApp(lang: lang,
                              dbName: "uitest-safety-handling-\(lang)-\(UUID().uuidString).sqlite")
            app.launch()
            openExercise("handling", in: app)
            expect(text(needle, in: app), "(\(lang)) handling warning missing: \(needle)")
            expect(text(scope, in: app), "(\(lang)) scope notice missing from handling")
            attach("session-handling-\(lang)", app)
            app.terminate()
        }
    }

    func testWaitKeepsTheMealUnconditionalOnScreen() {
        let app = makeApp(lang: "en", dbName: "uitest-safety-wait-en-\(UUID().uuidString).sqlite")
        app.launch()
        openExercise("wait", in: app)
        expect(element("exercise-safety", in: app), "wait warning missing")
        expect(text("never earned with a cue and never withheld", in: app),
               "wait warning loses the unconditional-basic-needs rule")
        attach("session-wait-english", app)
        app.terminate()
    }

    /// A non-risk exercise shows the shared scope line and no invented warning:
    /// the card is content-driven, not an exercise-id branch in the view.
    func testExerciseWithoutSafetyContentShowsOnlyTheSharedNotice() {
        let app = makeApp(lang: "en", dbName: "uitest-safety-sit-en-\(UUID().uuidString).sqlite")
        app.launch()
        openExercise("sit", in: app)
        expect(text("neither diagnoses nor treats", in: app),
               "shared scope notice missing from a plain exercise")
        XCTAssertFalse(element("exercise-safety", in: app).exists,
                       "a warning appeared for an exercise that carries none")
        app.terminate()
    }

    // MARK: Problem card and scent game

    func testProblemCardShowsScopeNoticeBeforeTheProtocol() {
        let app = makeApp(lang: "en", dbName: "uitest-safety-problem-en-\(UUID().uuidString).sqlite")
        app.launch()
        let card = app.buttons["problem-link-alone"]
        expect(card, "alone card missing", timeout: coldLaunch)
        for _ in 0..<20 {
            guard card.exists else { break }
            if card.frame.minY >= 0, card.frame.maxY <= app.frame.height - 140 { break }
            app.swipeUp()
        }
        XCTAssertTrue(card.isHittable, "alone card never became hittable")
        card.tap()

        let notice = element("safety-notice", in: app)
        expect(notice, "scope notice missing from the problem detail")
        expect(text("neither diagnoses nor treats", in: app), "scope notice copy missing")
        let stop = text("this pattern may indicate", in: app)
        expect(stop, "the urgent stop section is missing or lost its hedge")
        XCTAssertLessThan(notice.frame.minY, stop.frame.minY,
                          "the protocol must still be readable after the notice")
        attach("problem-alone-english", app)
        app.terminate()
    }

    func testNoseworkShowsScopeNoticeBeforeTheActivityInstructions() {
        let app = makeApp(lang: "pl", dbName: "uitest-safety-nosework-pl-\(UUID().uuidString).sqlite")
        app.launch()
        let link = app.buttons["nosework-link-cups"]
        expect(link, "zabawa cups nie ma w katalogu", timeout: coldLaunch)
        for _ in 0..<20 {
            guard link.exists else { break }
            if link.frame.minY >= 0, link.frame.maxY <= app.frame.height - 140 { break }
            app.swipeUp()
        }
        XCTAssertTrue(link.isHittable, "zabawa cups nigdy nie stała się dostępna")
        link.tap()

        let notice = element("safety-notice", in: app)
        expect(notice, "komunikat o zakresie nie pojawia się w zabawach węchowych")
        expect(text("nie stawiają diagnozy", in: app), "brak treści komunikatu o zakresie")
        XCTAssertTrue(text("nie oceniamy powtórzeń", in: app).exists,
                      "istniejący komunikat o braku oceniania zniknął")
        attach("nosework-cups-polski", app)
        app.terminate()
    }
}
