import XCTest

/// Zurich goals mark ordinary practice exercise cards; there is no separate
/// course explainer, checklist or pass state in the UI.
final class ZurichPracticeUITests: XCTestCase {
    private func launch(_ language: String, large: Bool = false) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchEnvironment = ["PETTRAINER_DB_NAME": "uitest-zurich-marker-\(UUID().uuidString).sqlite"]
        // Select the app's own override; launch-time AppleLanguages is removed
        // by LanguageStore.reconcileOnLaunch and would leave System unchanged.
        app.launchArguments = ["-app.language", language]
        if large {
            app.launchArguments += ["-UIPreferredContentSizeCategoryName",
                                   "UICTContentSizeCategoryAccessibilityL"]
        }
        app.launch()
        return app
    }

    func testRequiredGoalPreparationMarkersAreOnExerciseCardsInBothLanguages() {
        for (language, accessible) in [
            ("pl", "Ćwiczenie przygotowujące do wymaganego celu kursu w Zurychu"),
            ("en", "Practice for a required Zurich course goal"),
        ] {
            let app = launch(language)
            let card = app.buttons["exercise-link-name"]
            XCTAssertTrue(card.waitForExistence(timeout: 30), "\(language): catalogue exercise missing")
            XCTAssertTrue(UITestScroll.fullyVisible(card, in: app), "\(language): marked card unreachable")
            XCTAssertTrue(card.label.contains(accessible),
                          "\(language): marker lacks accessible meaning: \(card.label)")
            let shot = XCTAttachment(screenshot: app.screenshot())
            shot.name = "zurich-required-exercise-\(language)"
            shot.lifetime = .keepAlways
            add(shot)
            XCTAssertFalse(app.buttons["zurich-practice-link"].exists,
                           "the separate course explainer was intentionally removed")
            app.terminate()
        }
    }

    func testRequiredExerciseMarkerRemainsReachableAtAccessibilityLargeText() {
        for language in ["pl", "en"] {
            let app = launch(language, large: true)
            let card = app.buttons["exercise-link-name"]
            XCTAssertTrue(card.waitForExistence(timeout: 30))
            XCTAssertTrue(UITestScroll.fullyVisible(card, in: app), "\(language): marker not scrollable")
            XCTAssertTrue(card.label.contains(language == "pl"
                ? "Ćwiczenie przygotowujące do wymaganego celu kursu w Zurychu"
                : "Practice for a required Zurich course goal"))
            app.terminate()
        }
    }
}
