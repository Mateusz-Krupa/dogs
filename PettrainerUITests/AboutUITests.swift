import XCTest

/// Audit 1 — the in-app privacy/support surface.
///
/// What is asserted here is the owner-facing promise: the approved publisher
/// and contact are readable in the language the owner chose, the destinations
/// are labelled as external, the entry stays reachable when training storage
/// never opened, and the globe menu is still *only* the language switch.
/// Whether the external page is actually reachable is a separate, later check
/// (publication is deferred), so no test in this class taps an external link.
final class AboutUITests: XCTestCase {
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

    private func text(_ needle: String, in app: XCUIApplication) -> XCUIElement {
        app.staticTexts.matching(NSPredicate(format: "label CONTAINS[cd] %@", needle)).firstMatch
    }

    private func element(_ id: String, in app: XCUIApplication) -> XCUIElement {
        app.descendants(matching: .any).matching(identifier: id).firstMatch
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

    /// Opens About from the catalogue toolbar.
    private func openAbout(_ app: XCUIApplication) {
        expect(app.buttons["exercise-link-sit"], "catalogue did not load", timeout: coldLaunch)
        let about = element("about-link", in: app)
        expect(about, "About entry missing from the catalogue toolbar")
        about.tap()
    }

    // MARK: Both languages, from the catalogue

    func testAboutReadsOfflineInEnglish() {
        let app = makeApp(lang: "en", dbName: "uitest-about-en-\(UUID().uuidString).sqlite")
        app.launch()
        openAbout(app)

        expect(text("About", in: app), "About title missing")
        expect(text("ChattyTech Solutions - Mateusz Krupa", in: app), "approved publisher missing")
        expect(text("info@chatty-pal.com", in: app), "approved contact missing")
        expect(text("Data in the app", in: app), "local-data section missing")
        expect(text("Storage and removal", in: app), "removal section missing")
        // R-3: both iOS options, named.
        expect(text("Delete App", in: app), "Delete App wording missing")
        expect(text("Offload App", in: app), "Offload App wording missing")
        expect(element("about-policy-link", in: app), "policy link missing")
        expect(element("about-support-link", in: app), "support link missing")
        attach("about-english", app)

        XCTAssertTrue(tap(app.navigationBars.buttons.firstMatch), "cannot leave About")
        expect(app.buttons["exercise-link-sit"], "returning from About lost the catalogue")
        app.terminate()
    }

    func testAboutReadsOfflineInPolish() {
        let app = makeApp(lang: "pl", dbName: "uitest-about-pl-\(UUID().uuidString).sqlite")
        app.launch()
        openAbout(app)

        expect(text("O aplikacji", in: app), "polski tytuł ekranu")
        expect(text("ChattyTech Solutions - Mateusz Krupa", in: app), "zatwierdzony wydawca")
        expect(text("info@chatty-pal.com", in: app), "zatwierdzony kontakt")
        expect(text("Dane w aplikacji", in: app), "sekcja o danych lokalnych")
        expect(text("Przechowywanie i usuwanie", in: app), "sekcja o usuwaniu")
        // R-3 in Polish, with the iOS names both ways.
        expect(text("Usuń aplikację", in: app), "przycisk Usuń aplikację")
        expect(text("Odinstaluj aplikację", in: app), "przycisk Odinstaluj aplikację")
        expect(text("otwiera się w przeglądarce", in: app),
               "odnośnik nie jest oznaczony jako zewnętrzny")
        attach("about-polski", app)

        XCTAssertTrue(tap(app.navigationBars.buttons.firstMatch), "cannot leave About")
        expect(app.buttons["exercise-link-sit"], "powrót z About zgubił katalog")
        app.terminate()
    }

    // MARK: Support survives broken storage

    func testAboutIsReachableWhenStorageNeverOpened() {
        // A database name whose parent folder does not exist cannot open; this
        // is the same real boot failure the storage-recovery screen shows, and
        // About must stay available without opening or resetting anything.
        let app = makeApp(lang: "pl", dbName: "about-missing-folder/x.sqlite")
        app.launch()
        expect(text("Coś poszło nie tak", in: app), "storage recovery screen missing",
               timeout: coldLaunch)
        expect(text("Spróbuj ponownie", in: app), "retry missing from storage recovery")

        let about = element("storage-about-link", in: app)
        expect(about, "About entry missing from the storage-recovery shell")
        about.tap()
        expect(text("ChattyTech Solutions - Mateusz Krupa", in: app), "publisher missing under storage recovery")
        expect(text("info@chatty-pal.com", in: app), "contact missing under storage recovery")
        expect(text("O aplikacji", in: app), "About title missing under storage recovery")
        attach("about-under-storage-recovery-pl", app)
        app.terminate()
    }

    // MARK: The globe menu stays language-only

    func testLanguageMenuStillOffersNothingButLanguages() {
        let app = makeApp(lang: "en", dbName: "uitest-about-menu-\(UUID().uuidString).sqlite")
        app.launch()
        expect(app.buttons["exercise-link-sit"], "catalogue did not load", timeout: coldLaunch)
        let globe = app.buttons.matching(
            NSPredicate(format: "label CONTAINS[cd] %@", "Language")).firstMatch
        expect(globe, "language menu missing")

        // Differential check instead of a fragile container path: whatever the
        // menu adds to the button set must be a language option. An About or
        // privacy entry appearing here would show up as a new label, while the
        // toolbar's own About item is already present before the tap and so
        // cancels out — which is exactly the separation the owner asked for.
        let before = Set(app.buttons.allElementsBoundByIndex.map { $0.label })
        globe.tap()
        expect(app.buttons.matching(
            NSPredicate(format: "label CONTAINS[cd] %@", "Polski")).firstMatch,
            "Polski option never appeared")
        Thread.sleep(forTimeInterval: 1)
        let after = Set(app.buttons.allElementsBoundByIndex.map { $0.label })
        let added = after.subtracting(before)

        let languageOptions = ["Match system", "Polski", "English"]
        for label in added {
            XCTAssertTrue(languageOptions.contains(label),
                          "the globe menu added '\(label)' — it must stay language-only")
        }
        XCTAssertEqual(Set(languageOptions), added,
                       "the globe menu no longer offers exactly the three language choices")
        attach("language-menu-unchanged", app)
        app.terminate()
    }
}
