import XCTest

/// add-practical-care-and-trick-exercises (tasks 4.4 and 6.3) — every landed
/// exercise as an owner actually meets it on a phone-sized
/// simulator, in both shipping languages.
///
/// Which requirement each test proves:
/// - catalogue entry with no prerequisite copy in the way ⇒ “Nine additive
///   freely accessible exercises”: implementation batches are not access gates
///   and recommended prerequisites stay advisory (never lock content).
/// - the content-owned warning plus the shared scope notice on entry ⇒
///   “Voluntary practice and point-of-use welfare”, rendered by
///   `ExerciseSafetyCard`/`SafetyNotice` per clarify-training-safety-and-privacy.
/// - localized gear pills on the `u-turn` and `muzzle` screens ⇒ “Diagrams and equipment
///   agree with the exact rung”.
/// - a two-rep set that returns at two reps, same step, no verdict ⇒ “Offline
///   additive upgrade and interruption safety”; an unfinished set is never a
///   completed five-repetition set (AGENTS.md product invariant).
/// - the screenshot pass produces the pictures a human inspects at phone size;
///   it asserts only that each state is reachable, because a picture of a
///   blank screen would otherwise still be green.
///
/// Every expectation is copy the app itself ships: exercise names and warning
/// fragments come from the bundled content JSON, UI labels from
/// `Resources/Localizable.xcstrings` (`gear.*`, `session.*`). The suite runs
/// out of process and must not import app types, so those values are repeated
/// here as literals the way the neighbouring UI tests repeat them.
final class ExpandedExerciseUITests: XCTestCase {
    /// First lookup after a fresh install needs the catalogue-load budget (PIT-003).
    private let coldLaunch: TimeInterval = 30
    private let timeout: TimeInterval = 8
    /// Five repetitions per set is a product rule; a literal because the UI
    /// target cannot import `TrainingRules`.
    private let setSize = 5

    // MARK: Fixtures

    /// One batch-one exercise: stable id, ladder length from its content file,
    /// and the localized catalogue name.
    private struct NewExercise {
        let id: String
        let steps: Int
        let nameEN: String
        let namePL: String

        func name(_ lang: String) -> String { lang == "pl" ? namePL : nameEN }
    }

    /// Presence is what is asserted, so this list order carries no claim about
    /// the catalogue's own order.
    private let exercises: [NewExercise] = [
        NewExercise(id: "touch", steps: 4, nameEN: "hand touch", namePL: "dotknij dłoni"),
        NewExercise(id: "u-turn", steps: 5, nameEN: "turn with me", namePL: "zawróć ze mną"),
        NewExercise(id: "back-up", steps: 5, nameEN: "back up", namePL: "cofnij"),
        NewExercise(id: "muzzle", steps: 10, nameEN: "voluntary muzzle training",
                    namePL: "dobrowolny kaganiec"),
        NewExercise(id: "chin-rest", steps: 6, nameEN: "chin rest", namePL: "oparcie brody"),
        NewExercise(id: "spin", steps: 10, nameEN: "left and right spin",
                    namePL: "obrót w lewo i prawo"),
        NewExercise(id: "weave", steps: 6, nameEN: "leg weave", namePL: "slalom między nogami"),
        NewExercise(id: "tidy-toys", steps: 6, nameEN: "tidy your toys", namePL: "schowaj zabawkę"),
        NewExercise(id: "paw-target", steps: 4, nameEN: "paw target", namePL: "dotknij celu łapą"),
    ]

    private let languages = ["en", "pl"]

    /// Prerequisites are advisory: an exercise that declares one may show the
    /// "goes easier once" hint on its card, but must still open straight into a set.
    /// Every other new exercise declares nothing, so the hint may not appear at all.
    private let advisoryPrerequisiteIds: Set<String> = ["tidy-toys"]

    /// Reviewed fragments of the batch-one warnings: the voluntary-stop rule and
    /// the veterinary referral. “kończą tę próbę” / “end this attempt” appear in
    /// no other exercise's copy, so they name this warning group and nothing
    /// else on screen; the fragments are pieces, not whole paragraphs.
    private func warningFragments(_ lang: String) -> [String] {
        lang == "pl" ? ["kończą tę próbę", "weterynari"] : ["end this attempt", "veterinarian"]
    }

    /// The one piece of lock-shaped copy the app owns: the advisory prerequisite
    /// hint on a catalogue card (`catalogue.prereqHint`). Batch-one entries
    /// declare `requires: []`, so it must never appear on their cards or on the
    /// screen reached from them.
    private func prereqHint(_ lang: String) -> String {
        lang == "pl" ? "Łatwiej pójdzie" : "Goes easier once"
    }

    /// `Localizable.xcstrings` values for the `u-turn` gear row (`treats`,
    /// `lead`) and its section title.
    private func gearTitle(_ lang: String) -> String {
        lang == "pl" ? "Czego potrzebujesz" : "What you need"
    }

    private func gearTreats(_ lang: String) -> String {
        lang == "pl" ? "Smakołyki" : "Treats"
    }

    private func gearLead(_ lang: String) -> String {
        lang == "pl" ? "Smycz" : "Lead"
    }

    /// The one gear id batch two adds, exactly as `Localizable.xcstrings` ships it.
    /// The one gear id batch three adds, exactly as `Localizable.xcstrings` ships it.
    private func gearFlatTarget(_ lang: String) -> String {
        lang == "pl" ? "Płaski cel" : "Flat target"
    }

    private func gearBasketMuzzle(_ lang: String) -> String {
        lang == "pl" ? "Kaganiec koszykowy" : "Basket muzzle"
    }

    // MARK: Helpers

    private func makeApp(lang: String, dbName: String,
                        contentSize: String? = nil) -> XCUIApplication {
        let app = XCUIApplication()
        var environment: [String: String] = ["PETTRAINER_DB_NAME": dbName]
        var arguments = ["-app.language", "system", "-AppleLanguages", "(\(lang))"]
        if let contentSize {
            arguments += ["-UIPreferredContentSizeCategoryName", contentSize]
            // The session screen only shows its content-size probe when the launcher
            // asks for it, so an accessibility run can prove what it actually ran at.
            environment["PETTRAINER_TEST_CONTENT_SIZE"] = "1"
        }
        app.launchEnvironment = environment
        app.launchArguments = arguments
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

    /// A whole-label match: `Smycz` must be the gear pill, not a sentence that
    /// happens to mention the lead.
    private func exactLabel(_ value: String, in app: XCUIApplication) -> XCUIElement {
        app.staticTexts.matching(NSPredicate(format: "label ==[cd] %@", value)).firstMatch
    }

    /// Plain `Text` carries a label, not an identifier; container views carry
    /// the identifier (PIT-003).
    private func element(_ id: String, in app: XCUIApplication) -> XCUIElement {
        app.descendants(matching: .any).matching(identifier: id).firstMatch
    }

    private func expect(_ element: XCUIElement, _ message: String,
                        timeout: TimeInterval = 8, file: StaticString = #filePath,
                        line: UInt = #line) {
        XCTAssertTrue(element.waitForExistence(timeout: timeout), message, file: file, line: line)
    }

    @discardableResult
    private func tap(_ element: XCUIElement, timeout: TimeInterval = 6) -> Bool {
        guard element.waitForExistence(timeout: timeout), element.isHittable else { return false }
        element.tap()
        return true
    }

    private func openExercise(_ id: String, in app: XCUIApplication) {
        let card = app.buttons["exercise-link-\(id)"]
        expect(card, "exercise card \(id) missing", timeout: coldLaunch)
        XCTAssertTrue(UITestScroll.fullyVisible(card, in: app),
                      "exercise card \(id) never became visible")
        XCTAssertTrue(card.isHittable, "exercise card \(id) never became hittable")
        card.tap()
    }

    private func leaveToPrevious(_ app: XCUIApplication) {
        let back = app.navigationBars.buttons.firstMatch
        if back.waitForExistence(timeout: 3), back.isHittable {
            back.tap()
            return
        }
        // Edge swipe from the left, the standard interactive-pop gesture.
        let start = app.coordinate(withNormalizedOffset: CGVector(dx: 0.01, dy: 0.5))
        let finish = app.coordinate(withNormalizedOffset: CGVector(dx: 0.9, dy: 0.5))
        start.press(forDuration: 0.05, thenDragTo: finish)
    }

    /// The pips row and its counter are one combined element.
    private func expectCounter(_ value: String, in app: XCUIApplication,
                               file: StaticString = #filePath, line: UInt = #line) {
        let counter = labelled(["Rep \(value)", "Powtórzenie \(value)"], in: app, element: .staticText)
        XCTAssertTrue(counter.waitForExistence(timeout: timeout),
                      "counter never showed '\(value)'", file: file, line: line)
    }

    /// The bar under the title reads `<environment> · step 1/5` (`session.barMeta`).
    private func expectBarStep(_ step: Int, of total: Int, in app: XCUIApplication) {
        expect(labelled(["step \(step)/\(total)", "krok \(step)/\(total)"], in: app,
                        element: .staticText),
               "the bar never showed step \(step)/\(total)")
    }

    /// The session screen is reached when the dock offers its record control and
    /// the shared scope notice is on screen; nothing else can produce both.
    private func expectSessionReached(_ lang: String, in app: XCUIApplication,
                                      file: StaticString = #filePath, line: UInt = #line) {
        let dock = labelled(lang == "pl" ? ["Zaliczone", "Niezaliczone"] : ["Got it", "Missed"], in: app)
        XCTAssertTrue(dock.waitForExistence(timeout: coldLaunch),
                      "no training dock — the screen reached is not a session",
                      file: file, line: line)
        XCTAssertTrue(element("safety-notice", in: app).waitForExistence(timeout: timeout),
                      "the reached screen is not a training step (no scope notice)",
                      file: file, line: line)
    }

    /// Is `text` readable as part of `card`? A card combines its children, so
    /// the exercise name normally lives in the button's own label; plain-text
    /// lookups are the fallback, bounded to the card's own frame so a
    /// neighbouring card can never satisfy the check.
    private func cardShows(_ text: String, on card: XCUIElement, in app: XCUIApplication) -> Bool {
        if card.label.range(of: text, options: [.caseInsensitive, .diacriticInsensitive]) != nil {
            return true
        }
        let cardFrame = card.frame
        guard cardFrame != .zero else { return false }
        return app.staticTexts.matching(NSPredicate(format: "label CONTAINS[cd] %@", text))
            .allElementsBoundByIndex
            .contains { cardFrame.minY <= $0.frame.midY && $0.frame.midY <= cardFrame.maxY }
    }

    /// The fragment must belong to the warning card and not merely live on the
    /// same screen: the shared scope notice names a veterinarian too, so a
    /// screen-wide label search would let that notice answer for the warning.
    /// `SafetyNotices.swift` gives the card the identifier `exercise-safety` and
    /// its paragraph is the element's own accessibility label, so identifier and
    /// label are required in the same query. The failure names every carrier it
    /// did find, which is the diagnostic a geometry guess would only hide.
    private func expectFragment(_ fragment: String, in app: XCUIApplication,
                                _ message: String, file: StaticString = #filePath, line: UInt = #line) {
        let owned = app.descendants(matching: .any).matching(NSPredicate(
            format: "identifier == 'exercise-safety' AND label CONTAINS[cd] %@", fragment)).firstMatch
        if owned.waitForExistence(timeout: timeout) { return }
        let carriers = app.staticTexts.matching(NSPredicate(format: "label CONTAINS[cd] %@", fragment))
            .allElementsBoundByIndex.prefix(3)
            .map { "'\($0.identifier)' → \($0.label.prefix(48))" }
            .joined(separator: " | ")
        XCTFail("\(message) — carriers on screen: [\(carriers)]", file: file, line: line)
    }

    /// The verdict surface: the dock shows either the record controls or the
    /// completed-set verdict card, never both, and the card always carries the
    /// “your call” line with its three choices.
    private func verdictSurfaceVisible(_ lang: String, in app: XCUIApplication) -> Bool {
        let call = lang == "pl" ? ["Twoja decyzja"] : ["Your call"]
        let choices = lang == "pl"
            ? ["Następny krok", "Jeszcze raz to samo", "Łatwiejszy krok", "Łatwiejsze miejsce",
               "Trudniejsze miejsce"]
            : ["Next step", "Same again", "Easier step", "Easier place", "Harder place"]
        return labelled(call, in: app, element: .staticText).exists
            || labelled(choices, in: app, element: .button).exists
    }

    // MARK: 1. Freely reachable in both languages

    func testBatchOneExercisesAppearInPolish() {
        assertCatalogueEntryReachesSession(lang: "pl")
    }

    func testBatchOneExercisesAppearInEnglish() {
        assertCatalogueEntryReachesSession(lang: "en")
    }

    /// Each card is present with its localized name, shows no prerequisite hint,
    /// and tapping it lands straight on the live session screen — the “owner
    /// skips prerequisite and earlier batches” scenario in the catalogue's own
    /// navigation, not in a test-side shortcut.
    private func assertCatalogueEntryReachesSession(lang: String) {
        let app = makeApp(lang: lang, dbName: "uitest-batch1-entry-\(lang)-\(UUID().uuidString).sqlite")
        app.launch()
        for exercise in exercises {
            let card = app.buttons["exercise-link-\(exercise.id)"]
            expect(card, "(\(lang)) \(exercise.id) card is not in the catalogue", timeout: coldLaunch)
            XCTAssertTrue(UITestScroll.fullyVisible(card, in: app),
                          "(\(lang)) \(exercise.id) card never became visible")
            XCTAssertTrue(cardShows(exercise.name(lang), on: card, in: app),
                          "(\(lang)) \(exercise.id) card does not show its name '\(exercise.name(lang))'")
            if !advisoryPrerequisiteIds.contains(exercise.id) {
                XCTAssertFalse(cardShows(prereqHint(lang), on: card, in: app),
                               "(\(lang)) \(exercise.id) carries prerequisite copy it never declared")
            }

            XCTAssertTrue(card.isHittable, "(\(lang)) \(exercise.id) card is not tappable")
            card.tap()
            expectSessionReached(lang, in: app)
            expectBarStep(1, of: exercise.steps, in: app)
            // The advisory sentence may stand on a card that really declares a
            // prerequisite; an actionable gate may not. A tappable hint would be the
            // lock the product invariant forbids.
            XCTAssertFalse(labelled([prereqHint(lang)], in: app, element: .button).exists,
                           "(\(lang)) a prerequisite hint was tappable on (exercise.id)")
            XCTAssertFalse(verdictSurfaceVisible(lang, in: app),
                           "(\(lang)) \(exercise.id) opened onto a completed set")
            attach("batch1-entry-\(lang)-\(exercise.id)", app)
            leaveToPrevious(app)
        }
        app.terminate()
    }

    // MARK: 2. The reviewed warning on entry

    func testSafetyWarningShowsOnEntryInBothLocales() {
        for lang in languages {
            let app = makeApp(lang: lang, dbName: "uitest-batch1-safety-\(lang)-\(UUID().uuidString).sqlite")
            app.launch()
            for exercise in exercises {
                openExercise(exercise.id, in: app)
                let card = element("exercise-safety", in: app)
                expect(card, "(\(lang)) \(exercise.id) shows no content-owned warning",
                       timeout: coldLaunch)
                for fragment in warningFragments(lang) {
                    expectFragment(fragment, in: app,
                                   "(\(lang)) \(exercise.id) warning lost '\(fragment)'")
                }
                // The shared scope notice keeps the identifier
                // `ExerciseSafetyUITests` already asserts on.
                expect(element("safety-notice", in: app),
                       "(\(lang)) \(exercise.id) lost the shared scope notice")
                attach("batch1-safety-\(lang)-\(exercise.id)", app)
                leaveToPrevious(app)
            }
            app.terminate()
        }
    }

    // MARK: 3. Gear row in the current language

    /// The labelled `GearRowView` on the session screen exposes no accessibility
    /// identifier of its own, so the row is proven by the exact localized pill
    /// labels it renders from the String Catalog. Exact equality matters: the
    /// `u-turn` warning mentions the lead in a sentence, and that must not be
    /// what satisfies the check.
    func testGearLabelsAreLocalizedForNewExercises() {
        for lang in languages {
            let app = makeApp(lang: lang, dbName: "uitest-batch1-gear-\(lang)-\(UUID().uuidString).sqlite")
            app.launch()
            openExercise("u-turn", in: app)
            let title = exactLabel(gearTitle(lang), in: app)
            expect(title, "(\(lang)) the gear row title is missing from the u-turn screen",
                   timeout: coldLaunch)
            UITestScroll.fullyVisible(title, in: app)
            for label in [gearTreats(lang), gearLead(lang)] {
                let pill = exactLabel(label, in: app)
                expect(pill, "(\(lang)) gear label '\(label)' is not on the u-turn screen")
                XCTAssertTrue(UITestScroll.fullyVisible(pill, in: app),
                              "(\(lang)) gear label '\(label)' never became visible")
            }
            attach("batch1-gear-\(lang)-u-turn", app)
            leaveToPrevious(app)

            // The tool ladder must name its tool, or an owner starts a set
            // without the one object the rung needs in their hand.
            openExercise("muzzle", in: app)
            for label in [gearTreats(lang), gearBasketMuzzle(lang)] {
                let pill = exactLabel(label, in: app)
                expect(pill, "(\(lang)) gear label '(label)' is not on the muzzle screen")
                XCTAssertTrue(UITestScroll.fullyVisible(pill, in: app),
                              "(\(lang)) gear label '(label)' never became visible")
            }
            XCTAssertFalse(exactLabel(gearLead(lang), in: app).exists,
                           "(\(lang)) the muzzle screen invented a lead pill it never declared")
            attach("batch2-gear-\(lang)-muzzle", app)
            leaveToPrevious(app)

            // The paw ladder is the only exercise that names the flat target, and
            // an owner who cannot read the label will start the set without it.
            openExercise("paw-target", in: app)
            for label in [gearTreats(lang), gearFlatTarget(lang)] {
                let pill = exactLabel(label, in: app)
                expect(pill, "(\(lang)) gear label '(label)' is not on the paw-target screen")
                XCTAssertTrue(UITestScroll.fullyVisible(pill, in: app),
                              "(\(lang)) gear label '(label)' never became visible")
            }
            XCTAssertFalse(exactLabel(gearBasketMuzzle(lang), in: app).exists,
                           "(\(lang)) the paw screen listed a muzzle it never declared")
            attach("batch3-gear-\(lang)-paw-target", app)
            app.terminate()
        }
    }

    // MARK: 4. Interrupted partial set

    /// The same database name is the resume path (the pattern
    /// `SessionRecoveryUITests` uses): two recorded reps must come back as two
    /// reps at step 1, with the dock still in record mode — an unfinished set
    /// never becomes a completed five-repetition set and never earns a verdict.
    func testInterruptedTwoRepSetResumesInEnglish() {
        let db = "uitest-batch1-resume-\(UUID().uuidString).sqlite"
        var app = makeApp(lang: "en", dbName: db)
        app.launch()
        openExercise("u-turn", in: app)
        expectBarStep(1, of: 5, in: app)
        for _ in 0..<2 {
            XCTAssertTrue(tap(labelled(["Got it"], in: app)), "hit control not tappable")
        }
        expectCounter("2 of \(setSize)", in: app)
        attach("batch1-en-u-turn-two-reps", app)
        app.terminate()

        app = makeApp(lang: "en", dbName: db)
        app.launch()
        openExercise("u-turn", in: app)
        expectCounter("2 of \(setSize)", in: app)
        expectBarStep(1, of: 5, in: app)
        XCTAssertFalse(verdictSurfaceVisible("en", in: app),
                       "a two-rep set showed completed-set or verdict UI after resume")
        XCTAssertTrue(tap(labelled(["Got it"], in: app)), "the resumed set cannot record")
        expectCounter("3 of \(setSize)", in: app)
        XCTAssertFalse(verdictSurfaceVisible("en", in: app),
                       "a three-rep set showed completed-set or verdict UI")
        attach("batch1-en-u-turn-resumed-two-reps", app)
        app.terminate()
    }

    // MARK: 5. Screenshots for human review

    /// Reaches every batch-one screen in both languages and attaches one
    /// phone-size picture each, named `batch1-<language>-<exerciseId>`. There is
    /// deliberately no Dynamic Type pass: the app's typography is fixed
    /// `.system(size:)`, so a scaled-text screenshot would overstate what was
    /// checked (PIT-006) and larger text stays a manual review task.
    func testNewExerciseScreenshotsForReview() {
        for lang in languages {
            let app = makeApp(lang: lang, dbName: "uitest-batch1-shots-\(lang)-\(UUID().uuidString).sqlite")
            app.launch()
            for exercise in exercises {
                openExercise(exercise.id, in: app)
                // A state must be proven reachable before it is photographed.
                expectSessionReached(lang, in: app)
                expectBarStep(1, of: exercise.steps, in: app)
                attach("batch1-\(lang)-\(exercise.id)", app)
                leaveToPrevious(app)
            }
            app.terminate()
        }
    }


    // MARK: 5. Batch two — the ladders an owner has to be able to climb

    /// Records `count` successful repetitions on the open set. The control is
    /// re-queried before every tap: after the fifth hit the dock is replaced by
    /// the verdict card, and a stale element would only time out there.
    private func recordHits(_ count: Int, lang: String, in app: XCUIApplication) {
        let hitTexts = lang == "pl" ? ["Zaliczone"] : ["Got it"]
        for index in 0..<count {
            let hit = labelled(hitTexts, in: app)
            XCTAssertTrue(tap(hit, timeout: timeout),
                          "the record control was missing or untappable at rep \(index + 1)")
        }
    }

    /// Five clean reps must end in the "push" verdict, and that verdict's next-step
    /// choice is the only honest way to reach a later rung: a rung nobody can
    /// climb would still screenshot beautifully.
    private func advanceOneRung(lang: String, in app: XCUIApplication) {
        let verdict = labelled(lang == "pl" ? ["Podnie\u{15b} poprzeczk\u{119}"] : ["Push"],
                               in: app, element: .staticText)
        XCTAssertTrue(verdict.waitForExistence(timeout: timeout),
                      "a clean five-repetition set showed no push verdict")
        let next = labelled(lang == "pl" ? ["Nast\u{119}pny krok"] : ["Next step"], in: app)
        XCTAssertTrue(next.waitForExistence(timeout: timeout),
                      "the verdict card offered no next step")
        XCTAssertTrue(tap(next, timeout: timeout), "the next-step choice was not tappable")
    }

    /// Every stage of the tool ladder an owner has to judge before buying it:
    /// the look, the floor approach, food at the opening, the empty basket, the
    /// durations, the unfastened strap and the first fastening — walked rung by rung
    /// by completing real sets, in Polish and in English, each with its own wording
    /// probe and its own screenshots.
    func testMuzzleStrapStagesAreReachableInBothLanguages() {
        for lang in languages {
            let app = makeApp(lang: lang,
                          dbName: "uitest-batch2-walk-\(UUID().uuidString).sqlite")
            app.launch()
            openExercise("muzzle", in: app)
            expectSessionReached(lang, in: app)
            expectBarStep(1, of: 10, in: app)

            // Rungs 1 and 2 are on screen without any work: the look and the floor
            // approach are where an owner decides whether to buy the tool at all.
            attach("batch2-muzzle-rung1-\(lang)", app)
            recordHits(setSize, lang: lang, in: app)
            advanceOneRung(lang: lang, in: app)
            expectBarStep(2, of: 10, in: app)
            attach("batch2-muzzle-rung2-\(lang)", app)

            // Rungs 3 and 4: food at the opening, then nothing preloaded at all.
            recordHits(setSize, lang: lang, in: app)
            advanceOneRung(lang: lang, in: app)
            expectBarStep(3, of: 10, in: app)
            attach("batch2-muzzle-rung3-food-at-opening-\(lang)", app)
            recordHits(setSize, lang: lang, in: app)
            advanceOneRung(lang: lang, in: app)
            expectBarStep(4, of: 10, in: app)
            attach("batch2-muzzle-rung4-empty-basket-\(lang)", app)

            // Rungs 5, 6 and 7 carry the durations and the unfastened strap.
            recordHits(setSize, lang: lang, in: app)
            advanceOneRung(lang: lang, in: app)
            expectBarStep(5, of: 10, in: app)
            recordHits(setSize, lang: lang, in: app)
            advanceOneRung(lang: lang, in: app)
            expectBarStep(6, of: 10, in: app)
            recordHits(setSize, lang: lang, in: app)
            advanceOneRung(lang: lang, in: app)
            expectBarStep(7, of: 10, in: app)
            XCTAssertTrue(labelled([lang == "pl" ? "nic nie jest zapięte" : "nothing is fastened"], in: app, element: .staticText).waitForExistence(
            timeout: timeout), "rung 7 lost the unfastened-strap wording")
            attach("batch2-muzzle-rung7-loose-strap-\(lang)", app)

            // Rung 8 is the first fastening the pictures may show as closed.
            recordHits(setSize, lang: lang, in: app)
            advanceOneRung(lang: lang, in: app)
            expectBarStep(8, of: 10, in: app)
            XCTAssertTrue(labelled([lang == "pl" ? "zapiąć i natychmiast rozpiąć" : "immediately unfastened"], in: app, element: .staticText)
            .waitForExistence(timeout: timeout), "rung 8 lost its fasten-and-undo criterion")
            attach("batch2-muzzle-rung8-fastened-\(lang)", app)
            app.terminate()
        }
    }

    /// The chin ladder in both languages: the guiding hand, the empty guiding hand,
    /// the still palm that carries the criterion once guidance ends, and the first
    /// cued rung with the cue word on screen in the language actually in use.
    func testChinRestLadderReachesTheCuedRungInBothLanguages() {
        for lang in languages {
            let app = makeApp(lang: lang,
                          dbName: "uitest-batch2-chin-\(UUID().uuidString).sqlite")
            app.launch()
            openExercise("chin-rest", in: app)
            expectSessionReached(lang, in: app)
            expectBarStep(1, of: 6, in: app)
            attach("batch2-chin-rung1-\(lang)", app)

            recordHits(setSize, lang: lang, in: app)
            advanceOneRung(lang: lang, in: app)
            expectBarStep(2, of: 6, in: app)
            XCTAssertTrue(labelled([lang == "pl" ? "pusta ręka prowadząca" : "empty guiding hand"], in: app, element: .staticText)
            .waitForExistence(timeout: timeout), "rung 2 lost the empty guiding hand")
            attach("batch2-chin-rung2-empty-hand-\(lang)", app)

            // Rungs 3 and 4: guidance ends, the still palm carries the criterion.
            recordHits(setSize, lang: lang, in: app)
            advanceOneRung(lang: lang, in: app)
            expectBarStep(3, of: 6, in: app)
            recordHits(setSize, lang: lang, in: app)
            advanceOneRung(lang: lang, in: app)
            expectBarStep(4, of: 6, in: app)
            XCTAssertTrue(labelled([lang == "pl" ? "jedną sekundę" : "for one second"], in: app, element: .staticText)
            .waitForExistence(timeout: timeout), "rung 4 lost its one-second criterion")
            attach("batch2-chin-rung4-still-palm-\(lang)", app)

            // Rung 5 is where the cue arrives, so the cue word must be on screen.
            recordHits(setSize, lang: lang, in: app)
            advanceOneRung(lang: lang, in: app)
            expectBarStep(5, of: 6, in: app)
            XCTAssertTrue(labelled([lang == "pl" ? "\u{00ab}broda\u{00bb}" : "chin"], in: app, element: .staticText)
            .waitForExistence(timeout: timeout), "rung 5 never showed the cue word in " + lang)
            XCTAssertFalse(exactLabel(gearBasketMuzzle(lang), in: app).exists,
                       "the chin screen listed a muzzle it does not use")
            attach("batch2-chin-rung5-cued-\(lang)", app)
            app.terminate()
        }
    }

    /// A withdrawn set on the tool ladder: two reps come back as two reps at
    /// rung 1, still in record mode. The dog walking away is a miss, not a
    /// completed set, and the ladder may not quietly advance.
    func testInterruptedMuzzleSetResumesInPolish() {
        let db = "uitest-batch2-resume-\(UUID().uuidString).sqlite"
        var app = makeApp(lang: "pl", dbName: db)
        app.launch()
        openExercise("muzzle", in: app)
        expectBarStep(1, of: 10, in: app)
        recordHits(2, lang: "pl", in: app)
        expectCounter("2 z \(setSize)", in: app)
        attach("batch2-resume-before-leave", app)
        app.terminate()

        app = makeApp(lang: "pl", dbName: db)
        app.launch()
        openExercise("muzzle", in: app)
        expectCounter("2 z \(setSize)", in: app)
        expectBarStep(1, of: 10, in: app)
        XCTAssertFalse(verdictSurfaceVisible("pl", in: app),
                       "two reps became a completed set while the owner was away")
        attach("batch2-resume-after-leave", app)
        app.terminate()
    }



    // MARK: 6. Batch three — directions and floors

    /// Spin teaches two opposite circles, so both directions have to be reachable
    /// and readable on the screen an owner actually trains from: the convention
    /// saying whose left it is, the two partial arcs that are scored as partials,
    /// and the two spoken direction cues. Walked rung by rung by completing real
    /// sets, in Polish and in English.
    func testSpinTeachesBothDirectionsOnScreen() {
        // (rung, its Polish criterion wording, its English criterion wording)
        let probes: [(rung: Int, pl: String, en: String)] = [
            (1, "w lewo wygodny", "partial circle to the left"),
            (3, "w prawo wygodny", "partial circle to the right"),
            (7, "\u{00ab}w lewo\u{00bb}", "\"left\" plus"),
            (8, "\u{00ab}w prawo\u{00bb}", "\"right\" plus"),
        ]
        for lang in languages {
            let app = makeApp(lang: lang,
                              dbName: "uitest-batch3-spin-\(lang)-\(UUID().uuidString).sqlite")
            app.launch()
            openExercise("spin", in: app)
            expectSessionReached(lang, in: app)
            expectBarStep(1, of: 10, in: app)

            // Whose left? The convention belongs on the first training screen,
            // not only in the exercise description a diagram cannot carry either.
            let convention = lang == "pl" ? "strona psa" : "dog's own side"
            XCTAssertTrue(labelled([convention], in: app, element: .staticText)
                              .waitForExistence(timeout: timeout),
                          "(\(lang)) spin rung 1 lost the direction convention")

            for rung in 1...8 {
                if let probe = probes.first(where: { $0.rung == rung }) {
                    let fragment = lang == "pl" ? probe.pl : probe.en
                    XCTAssertTrue(labelled([fragment], in: app, element: .staticText)
                                      .waitForExistence(timeout: timeout),
                                  "(\(lang)) spin rung \(rung) lost '\(fragment)'")
                    attach("batch3-spin-rung\(rung)-\(lang)", app)
                }
                guard rung < 8 else { break }
                recordHits(setSize, lang: lang, in: app)
                advanceOneRung(lang: lang, in: app)
                expectBarStep(rung + 1, of: 10, in: app)
            }
            app.terminate()
        }
    }


    // MARK: 6.5 Accessibility text size (task 6.3)

    /// The new ladders carry the longest sentences the app has shipped, so each one is
    /// opened at an accessibility content size and the controls an owner needs have to
    /// stay hittable and wholly on screen. The session screen sets its type in fixed
    /// points (PIT-006, recorded in `notes.md`), so this pass proves the layout did
    /// not break; it is deliberately not offered as evidence that the screen follows
    /// the owner’s text size, because it does not.
    func testNewExerciseRungsStayOnScreenAtAccessibilityTextSize() {
        // (exercise, rungs, a Polish fragment of rung 1, an English one)
        let rows: [(id: String, total: Int, pl: String, en: String)] = [
            ("muzzle", 10, "nagradzaj samo spojrzenie", "reward the look itself"),
            ("tidy-toys", 6, "nagradzaj samo złapanie", "reward closing the mouth"),
            ("spin", 10, "fragment obrotu w lewo", "partial turn to the left"),
        ]
        for row in rows {
            for lang in languages {
                let app = makeApp(
                    lang: lang,
                    dbName: "uitest-dt-\(row.id)-\(lang)-\(UUID().uuidString).sqlite",
                    contentSize: "UICTContentSizeCategoryAccessibilityM")
                app.launch()
                openExercise(row.id, in: app)
                expectSessionReached(lang, in: app)

                // Before anything is read about layout, the process has to admit
                // which content size it resolved. Without this the pass below could
                // be an ordinary launch wearing an accessibility label.
                let probe = element("content-size-probe", in: app)
                let reported = probe.label + " " + String(describing: probe.value)
                expect(probe, "(\(lang)) \(row.id): no content-size probe on the set screen")
                XCTAssertTrue(reported.contains("AccessibilityM"),
                              "(\(lang)) \(row.id): the app did not launch at Accessibility M, reported "
                                  + reported)

                expectBarStep(1, of: row.total, in: app)

                // The rung’s own sentence has to be readable in full: found as plain
                // static text, and not clipped by the card that holds it.
                let sentence = labelled([lang == "pl" ? row.pl : row.en],
                                        in: app, element: .staticText)
                expect(sentence,
                       "(\(lang)) \(row.id): the rung sentence disappeared at Accessibility M")
                XCTAssertTrue(UITestScroll.fullyVisible(sentence, in: app),
                              "(\(lang)) \(row.id): the rung sentence is clipped at Accessibility M")

                // The two record controls are the only way a repetition is scored, so
                // neither may leave the reachable area.
                for fragment in (lang == "pl" ? ["Zaliczone", "Niezaliczone"]
                                                 : ["Got it", "Missed"]) {
                    let control = labelled([fragment], in: app)
                    expect(control, "(\(lang)) \(row.id): the \(fragment) control is missing")
                    XCTAssertTrue(control.isHittable,
                                  "(\(lang)) \(row.id): the \(fragment) control is out of reach")
                    XCTAssertTrue(control.frame.maxY <= app.frame.maxY,
                                  "(\(lang)) \(row.id): \(fragment) sits below the window")
                }
                attach("a11y-\(row.id)-rung1-\(lang)", app)
                app.terminate()
            }
        }
    }
}
