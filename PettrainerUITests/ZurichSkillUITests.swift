import XCTest

/// Batch B: six freely accessible skill-gap exercises, PL/EN point-of-use
/// welfare, and a real interrupted set. Screenshots are review evidence only.
final class ZurichSkillUITests: XCTestCase {
    private let rows: [(id: String, count: Int, pl: String, en: String)] = [
        ("play-end", 5, "spokojny koniec zabawy", "end play calmly"),
        ("stay-60", 5, "zostań przez minutę", "stay for a minute"),
        ("recall-15m", 5, "przywołanie z 15 metrów", "recall from 15 metres"),
        ("side-switch", 6, "zmień stronę", "switch sides"),
        ("loose-lead-50m", 5, "50 metrów na luźnej smyczy", "50 metres on a slack lead"),
        ("muzzle-10s", 4, "pysk w kagańcu przez 10 sekund", "nose in the muzzle for 10 seconds"),
    ]

    private func launch(_ lang: String, db: String) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchEnvironment = ["PETTRAINER_DB_NAME": db]
        app.launchArguments = ["-app.language", "system", "-AppleLanguages", "(\(lang))"]
        app.launch()
        return app
    }

    private func labelled(_ fragment: String, in app: XCUIApplication) -> XCUIElement {
        app.staticTexts.matching(NSPredicate(format: "label CONTAINS[cd] %@", fragment)).firstMatch
    }

    private func screenshot(_ name: String, in app: XCUIApplication) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }

    func testAllSixAreReachableWithOwnSafetyInBothLanguages() {
        for lang in ["pl", "en"] {
            let app = launch(lang, db: "uitest-zurich-b-\(lang)-\(UUID().uuidString).sqlite")
            for row in rows {
                let link = app.buttons["exercise-link-\(row.id)"]
                XCTAssertTrue(link.waitForExistence(timeout: 30), "\(lang) \(row.id) not in catalogue")
                XCTAssertTrue(UITestScroll.fullyVisible(link, in: app),
                              "\(lang) \(row.id) catalogue row unreachable")
                link.tap()
                XCTAssertTrue(labelled(lang == "pl" ? row.pl : row.en, in: app)
                    .waitForExistence(timeout: 10), "\(lang) \(row.id) name missing")
                // The shared scope notice also names a veterinarian: the
                // referral must belong to this exercise's own safety card.
                let safety = app.descendants(matching: .any).matching(NSPredicate(
                    format: "identifier == 'exercise-safety' AND label CONTAINS[cd] %@",
                    lang == "pl" ? "weterynari" : "veterinarian")).firstMatch
                XCTAssertTrue(safety.waitForExistence(timeout: 5),
                              "\(lang) \(row.id) missing its own veterinary referral")
                XCTAssertTrue(labelled(lang == "pl" ? "Powtórzenie 0 z 5" : "Rep 0 of 5", in: app)
                    .exists, "\(lang) \(row.id) is not an ordinary five-rep set")
                screenshot("zurich-b-\(lang)-\(row.id)", in: app)
                app.navigationBars.buttons.firstMatch.tap()
            }
            app.terminate()
        }
    }

    func testInterruptedMuzzleDurationSetResumesWithoutVerdict() {
        let db = "uitest-zurich-b-resume-\(UUID().uuidString).sqlite"
        let app = launch("en", db: db)
        let link = app.buttons["exercise-link-muzzle-10s"]
        XCTAssertTrue(link.waitForExistence(timeout: 30))
        XCTAssertTrue(UITestScroll.fullyVisible(link, in: app))
        link.tap()
        for _ in 0..<2 {
            let hit = app.buttons.matching(NSPredicate(format: "label CONTAINS[cd] %@", "Got it"))
                .firstMatch
            XCTAssertTrue(hit.waitForExistence(timeout: 8))
            hit.tap()
        }
        XCTAssertTrue(labelled("Rep 2 of 5", in: app).exists)
        app.terminate()
        app.launch()
        let again = app.buttons["exercise-link-muzzle-10s"]
        XCTAssertTrue(again.waitForExistence(timeout: 30))
        XCTAssertTrue(UITestScroll.fullyVisible(again, in: app))
        again.tap()
        XCTAssertTrue(labelled("Rep 2 of 5", in: app).waitForExistence(timeout: 8))
        let safety = app.descendants(matching: .any).matching(NSPredicate(
            format: "identifier == 'exercise-safety' AND label CONTAINS[cd] %@",
            "veterinarian")).firstMatch
        XCTAssertTrue(safety.exists)
        let hit = app.buttons.matching(NSPredicate(format: "label CONTAINS[cd] %@", "Got it"))
            .firstMatch
        XCTAssertTrue(hit.exists, "two reps must still show the active set controls")
        app.terminate()
    }
}
