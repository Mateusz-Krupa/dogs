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

    private func launch(_ lang: String, db: String, largeText: Bool = false) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchEnvironment = ["PETTRAINER_DB_NAME": db]
        app.launchArguments = ["-app.language", lang]
        if largeText {
            app.launchArguments += ["-UIPreferredContentSizeCategoryName",
                                   "UICTContentSizeCategoryAccessibilityL"]
        }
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
                    format: "identifier == 'exercise-safety-summary' AND label CONTAINS[cd] %@",
                    lang == "pl" ? "weterynarz" : "veterinarian")).firstMatch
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
            format: "identifier == 'exercise-safety-summary' AND label CONTAINS[cd] %@",
            "veterinarian")).firstMatch
        XCTAssertTrue(safety.exists)
        let hit = app.buttons.matching(NSPredicate(format: "label CONTAINS[cd] %@", "Got it"))
            .firstMatch
        XCTAssertTrue(hit.exists, "two reps must still show the active set controls")
        app.terminate()
    }

    func testOverviewAndSafetyDetailsWorkInPolishAndEnglish() {
        let cases: [(language: String, overview: String, detail: String, collapsed: String,
                     expanded: String)] = [
            ("pl", "Zacznij z jedną osobą w otwartej przestrzeni", "przypadkowy tłum", "Zwinięte", "Rozwinięte"),
            ("en", "Start with one helper in an open space", "unsuspecting crowd", "Collapsed", "Expanded"),
        ]
        for item in cases {
            let app = launch(item.language,
                             db: "uitest-zurich-overview-\(item.language)-\(UUID().uuidString).sqlite")
            let link = app.buttons["exercise-link-pass-moving-group"]
            XCTAssertTrue(link.waitForExistence(timeout: 30), "\(item.language): group exercise missing")
            XCTAssertTrue(UITestScroll.fullyVisible(link, in: app),
                          "\(item.language): group exercise cannot be reached")
            link.tap()

            let overview = app.descendants(matching: .any).matching(NSPredicate(
                format: "identifier == 'exercise-overview' AND label CONTAINS[cd] %@",
                item.overview)).firstMatch
            XCTAssertTrue(overview.waitForExistence(timeout: 10),
                          "\(item.language): full-exercise overview missing")
            let summary = app.descendants(matching: .any).matching(NSPredicate(
                format: "identifier == 'exercise-safety-summary' AND label CONTAINS[cd] %@",
                item.language == "pl" ? "weterynarz" : "veterinarian")).firstMatch
            XCTAssertTrue(summary.waitForExistence(timeout: 8),
                          "\(item.language): visible vet-first summary missing")

            let details = app.buttons[item.language == "pl" ? "Szczegóły bezpieczeństwa" : "Safety details"]
            XCTAssertTrue(details.waitForExistence(timeout: 8))
            XCTAssertGreaterThanOrEqual(details.frame.height, 44,
                                        "safety-details touch target must be at least 44pt")
            XCTAssertTrue((details.value as? String)?.contains(item.collapsed) == true,
                          "\(item.language): disclosure state not exposed")
            screenshot("zurich-overview-safety-collapsed-\(item.language)", in: app)
            details.tap()
            XCTAssertTrue((details.value as? String)?.contains(item.expanded) == true,
                          "\(item.language): expanded state not exposed")
            let fullText = app.descendants(matching: .any).matching(NSPredicate(
                format: "identifier == 'exercise-safety-details' AND label CONTAINS[cd] %@",
                item.detail)).firstMatch
            XCTAssertTrue(fullText.waitForExistence(timeout: 5),
                          "\(item.language): full safety detail not available in one tap")
            XCTAssertTrue(labelled(item.language == "pl" ? "Powtórzenie 0 z 5" : "Rep 0 of 5", in: app)
                .exists, "opening safety details must not record a rep")
            screenshot("zurich-overview-safety-\(item.language)", in: app)
            app.terminate()
        }
    }

    func testOverviewAndFullSafetyRemainReachableAtAccessibilityLargeText() {
        let app = launch("en", db: "uitest-zurich-overview-large-\(UUID().uuidString).sqlite",
                         largeText: true)
        let link = app.buttons["exercise-link-pass-moving-group"]
        XCTAssertTrue(link.waitForExistence(timeout: 30))
        XCTAssertTrue(UITestScroll.fullyVisible(link, in: app))
        link.tap()
        let overview = app.descendants(matching: .any).matching(NSPredicate(
            format: "identifier == 'exercise-overview' AND label CONTAINS[cd] %@",
            "Start with one helper in an open space")).firstMatch
        XCTAssertTrue(overview.waitForExistence(timeout: 10))
        XCTAssertTrue(UITestScroll.fullyVisible(overview, in: app))
        let summary = app.descendants(matching: .any).matching(NSPredicate(
            format: "label CONTAINS[cd] %@", "lane narrowing")).firstMatch
        XCTAssertTrue(summary.waitForExistence(timeout: 8))
        XCTAssertTrue(UITestScroll.fullyVisible(summary, in: app))
        let details = app.buttons["Safety details"]
        XCTAssertTrue(details.waitForExistence(timeout: 8))
        XCTAssertTrue(UITestScroll.fullyVisible(details, in: app))
        details.tap()
        let fullText = app.descendants(matching: .any).matching(NSPredicate(
            format: "identifier == 'exercise-safety-details' AND label CONTAINS[cd] %@",
            "unsuspecting crowd")).firstMatch
        XCTAssertTrue(fullText.waitForExistence(timeout: 5))
        XCTAssertTrue(UITestScroll.fullyVisible(fullText, in: app))
        XCTAssertTrue(labelled("Rep 0 of 5", in: app).exists)
        screenshot("zurich-overview-safety-en-accessibility-L", in: app)
        app.terminate()
    }
}
