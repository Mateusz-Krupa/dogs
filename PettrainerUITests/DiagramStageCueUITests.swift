import XCTest

/// Audit 4, the visual half.
///
/// `IllustrationContractTests` pins the rendering *decision* the view consumes;
/// this class produces the pictures that decision paints. Two ladders are
/// walked on purpose:
///
/// - `sit` — all ten steps use the `.up` food motion, with lure until step 5,
///   empty-hand for steps 6–8 and verbal from step 9. Before the fix, steps 6
///   and 9 still painted a filled treat, so the artwork contradicted the copy
///   on the very screen that teaches the fade.
/// - `wait` — its step 4 is the `bowl` motion, an object dot that must stay
///   visible whatever the stage does to food.
///
/// A screenshot cannot be asserted for pixels, so every stage is also proven
/// reachable through the step counter and a real completed set; an unreachable
/// stage fails the test rather than yielding a missing picture.
final class DiagramStageCueUITests: XCTestCase {
    private let timeout: TimeInterval = 30
    private let setSize = 5

    private func makeApp(dbName: String) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchEnvironment = ["PETTRAINER_DB_NAME": dbName]
        app.launchArguments = ["-app.language", "system", "-AppleLanguages", "(en)"]
        return app
    }

    private func attach(_ label: String, _ app: XCUIApplication) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.lifetime = .keepAlways
        attachment.name = label
        add(attachment)
    }

    private func button(_ texts: [String], in app: XCUIApplication) -> XCUIElement {
        app.buttons.matching(NSPredicate(
            format: texts.map { _ in "label CONTAINS[cd] %@" }.joined(separator: " OR "),
            argumentArray: texts)).firstMatch
    }

    private func tap(_ element: XCUIElement, _ what: String) {
        XCTAssertTrue(element.waitForExistence(timeout: 8), "\(what) not found")
        XCTAssertTrue(element.isHittable, "\(what) not hittable")
        element.tap()
    }

    private func expectStep(_ step: Int, of total: Int, in app: XCUIApplication) {
        let meta = app.staticTexts.matching(NSPredicate(
            format: "label CONTAINS[cd] %@", "step \(step)/\(total)")).firstMatch
        XCTAssertTrue(meta.waitForExistence(timeout: 8),
                      "the bar never showed step \(step)/\(total)")
    }

    /// Five hits, then the suggested harder choice. False when the harder
    /// choice is unavailable, which the caller asserts rather than skipping.
    private func advanceOneStep(in app: XCUIApplication) -> Bool {
        for _ in 0..<setSize { tap(button(["Got it"], in: app), "hit control") }
        XCTAssertTrue(app.staticTexts.matching(NSPredicate(
                        format: "label CONTAINS[cd] %@", "Push")).firstMatch
                        .waitForExistence(timeout: 8),
                      "the completed set showed no verdict")
        let harder = button(["Next step", "Następny krok"], in: app)
        guard harder.waitForExistence(timeout: 5), harder.isHittable else { return false }
        harder.tap()
        return true
    }

    /// Walks `exercise` from step 1 to `targetStep`, then returns.
    private func walk(to targetStep: Int, exercise: String, total: Int,
                      stageNames: [Int: String], in app: XCUIApplication) {
        let card = app.buttons["exercise-link-\(exercise)"]
        XCTAssertTrue(card.waitForExistence(timeout: timeout), "\(exercise) card missing")
        card.tap()
        expectStep(1, of: total, in: app)
        attach(String(format: "stage-01-%@-step1-%@", exercise, stageNames[1] ?? "start"), app)
        var step = 2
        while step <= targetStep {
            XCTAssertTrue(advanceOneStep(in: app), "could not leave step \(step - 1) of \(exercise)")
            expectStep(step, of: total, in: app)
            attach(String(format: "stage-%02d-%@-step%d-%@", step, exercise, step,
                          stageNames[step] ?? "step"), app)
            step += 1
        }
        XCTAssertTrue(app.navigationBars.buttons.firstMatch.waitForExistence(timeout: 5),
                      "cannot leave \(exercise)")
        app.navigationBars.buttons.firstMatch.tap()
    }

    func testSitLadderFadesTheTreatThroughEmptyHandAndVerbal() {
        let app = makeApp(dbName: "uitest-diagram-sit-\(UUID().uuidString).sqlite")
        app.launch()
        // 1–5 lure, 6–8 empty-hand, 9–10 verbal (LureStages: lureUntil 5, handUntil 8).
        walk(to: 9, exercise: "sit", total: 10, stageNames: [
            1: "lure", 5: "lure-last", 6: "EMPTY-HAND-fixed", 7: "empty-hand",
            8: "empty-hand-last", 9: "VERBAL-no-food-dot",
        ], in: app)
        app.terminate()
    }

    func testBowlObjectDotSurvivesTheStageFade() {
        let app = makeApp(dbName: "uitest-diagram-wait-\(UUID().uuidString).sqlite")
        app.launch()
        // `wait` never fades its lure (no boundary entry), and step 4 is the
        // bowl: an object, not food.
        walk(to: 4, exercise: "wait", total: 4, stageNames: [
            1: "door-object", 4: "BOWL-object-dot",
        ], in: app)
        app.terminate()
    }
}
