import XCTest
@testable import Pettrainer

/// The runtime table must see the same strings Apple compiled into the
/// per-language .lproj files — that is the whole contract of the in-app
/// language switch.
final class StringsTableTests: XCTestCase {
    func testPolishAndEnglishTablesLoadFromBundle() throws {
        for language in ["pl", "en"] {
            XCTAssertFalse(StringsTable.string("session.hit", language: language).isEmpty)
            XCTAssertNotEqual(StringsTable.string("session.hit", language: language), "session.hit",
                              "no compiled table found for \(language)")
        }
    }

    func testKnownTranslationsResolvePerLanguage() {
        XCTAssertEqual(StringsTable.string("session.hit", language: "pl"), "Zaliczone")
        XCTAssertEqual(StringsTable.string("session.hit", language: "en"), "Got it")
        XCTAssertEqual(StringsTable.string("verdict.push.label", language: "pl"),
                       "Podnieś poprzeczkę")
    }

    func testExerciseOverviewAndSafetyDisclosureLabelsResolveInBothLocales() {
        let expected: [String: (pl: String, en: String)] = [
            "session.overviewTitle": ("Jak przebiega ćwiczenie?", "How this exercise works"),
            "session.safetyDetails": ("Szczegóły bezpieczeństwa", "Safety details"),
            "session.safetyDetailsCollapsed": ("Zwinięte", "Collapsed"),
            "session.safetyDetailsExpanded": ("Rozwinięte", "Expanded"),
            "safety.noticeCompact": ("Wskazówki edukacyjne, nie opieka weterynaryjna.",
                                     "Educational guidance, not veterinary care."),
        ]
        for (key, value) in expected {
            XCTAssertEqual(StringsTable.string(key, language: "pl"), value.pl, key)
            XCTAssertEqual(StringsTable.string(key, language: "en"), value.en, key)
        }
    }

    func testFormatKeysCarryPositionalPlaceholders() {
        // The %@/%lld contract fmt() depends on for both languages.
        let rungs = StringsTable.string("session.rungs", language: "pl")
        XCTAssertTrue(rungs.contains("%1$lld") && rungs.contains("%2$lld"), rungs)
        XCTAssertTrue(StringsTable.string("session.rungs", language: "en")
            .contains("%1$lld"))
    }

    func testCareKeysResolveWithTheirInterpolation() {
        // Reviewer 5.1: at least one pinned care label per language plus the
        // furthest-tried placeholder shape, so the catalogue strings cannot
        // silently drop out of the compiled tables.
        XCTAssertEqual(StringsTable.string("care.title", language: "pl"), "Pielęgnacja")
        XCTAssertEqual(StringsTable.string("care.title", language: "en"), "Hygiene care")
        let furthest = StringsTable.string("care.furthestTried", language: "pl")
        XCTAssertTrue(furthest.contains("%1$lld") && furthest.contains("%2$lld"), furthest)
        XCTAssertTrue(StringsTable.string("care.furthestTried", language: "en")
            .contains("%1$lld/%2$lld"))
    }

    func testUnknownKeyFallsBackToTheKeyItself() {
        XCTAssertEqual(StringsTable.string("no.such.key", language: "pl"), "no.such.key")
    }

    // MARK: Audit 1 — the About surface

    func testAboutKeysResolveInBothShippedLanguages() {
        // About is a privacy surface: an untranslated key would show the key
        // text itself to the owner, so every one of these must exist in both
        // shipped languages.
        let keys = ["about.title", "about.intro", "about.dataTitle", "about.dataBody",
                    "about.noneTitle", "about.noneBody", "about.removeTitle", "about.removeBody",
                    "about.contactTitle", "about.publisherLabel", "about.policyLink",
                    "about.supportLink", "about.externalNote"]
        for key in keys {
            for language in ["pl", "en"] {
                let value = StringsTable.string(key, language: language)
                XCTAssertNotEqual(value, key, "\(key) is missing from the \(language) table")
                XCTAssertFalse(value.isEmpty, "\(key) is empty in \(language)")
            }
        }
    }

    func testAboutCarriesTheDeleteVersusOffloadDistinctionPerLocale() {
        // Reviewer R-3: "through device settings" is not enough — iOS Offload
        // App keeps documents and data, so both locales must name both options.
        let polish = StringsTable.string("about.removeBody", language: "pl")
        for needle in ["Usuń aplikację", "Delete App", "Odinstaluj aplikację", "Offload App",
                       "dokumenty i dane"] {
            XCTAssertTrue(polish.contains(needle), "\(needle) missing from PL: \(polish)")
        }

        let english = StringsTable.string("about.removeBody", language: "en")
        for needle in ["Delete App", "Offload App", "keeps its documents and data"] {
            XCTAssertTrue(english.contains(needle), "\(needle) missing from EN: \(english)")
        }
        // The system-backup caveat survives the clarification in both locales.
        XCTAssertTrue(StringsTable.string("about.removeBody", language: "pl")
            .contains("kopie zapasowe"))
        XCTAssertTrue(english.lowercased().contains("backups"))
    }

    func testAboutDisclosesLocalDataAndOfflineOperationPerLocale() {
        // The same meanings in both languages, not the same sentences.
        XCTAssertTrue(StringsTable.string("about.dataBody", language: "pl").contains("urządzeniu"))
        XCTAssertTrue(StringsTable.string("about.dataBody", language: "en").contains("device"))
        XCTAssertTrue(StringsTable.string("about.noneBody", language: "pl").contains("wydawcy"))
        XCTAssertTrue(StringsTable.string("about.noneBody", language: "en").contains("publisher"))
        XCTAssertTrue(StringsTable.string("about.noneBody", language: "pl").contains("internet"))
        XCTAssertTrue(StringsTable.string("about.noneBody", language: "en").lowercased()
            .contains("internet"))
    }

    func testExternalLinksAreLabelledAsExternalInBothLanguages() {
        // The spec asks for links that are clearly external, and the app never
        // hardcodes the address: it renders configuration next to these labels.
        for key in ["about.policyLink", "about.supportLink"] {
            XCTAssertTrue(StringsTable.string(key, language: "pl").contains("przeglądarce"), key)
            XCTAssertTrue(StringsTable.string(key, language: "en").contains("browser"), key)
        }
        for key in ["about.title", "about.publisherLabel", "about.policyLink"] {
            let value = StringsTable.string(key, language: "en")
            XCTAssertFalse(value.contains("chatty-pal"),
                           "\(key) must not duplicate the configured address: \(value)")
        }
    }

    // MARK: Audits 2 and 3 — visible recovery

    func testRecoveryKeysResolveInBothShippedLanguages() {
        let keys = ["common.reload", "session.loading", "session.loadFailed",
                    "session.recordFailed", "session.undoFailed", "session.abandonFailed",
                    "session.choiceFailed", "session.stateReload", "session.reloadFailed"]
        for key in keys {
            for language in ["pl", "en"] {
                let value = StringsTable.string(key, language: language)
                XCTAssertNotEqual(value, key, "\(key) is missing from the \(language) table")
                XCTAssertFalse(value.isEmpty, "\(key) is empty in \(language)")
            }
        }
    }

    func testOperationFailureCopyNeverSoundsPunitive() {
        // Product rule: a failed repetition resets silently and lowers
        // criteria — no "no!", no blame. Recovery copy states what did not save
        // and that the saved state is intact, in both locales.
        let banned = ["no!", "nie!", "Źle", "źle", "Błąd", "błąd", "Error", "error"]
        for key in ["session.recordFailed", "session.undoFailed", "session.abandonFailed",
                    "session.choiceFailed", "session.loadFailed", "session.stateReload",
                    "session.reloadFailed"] {
            for language in ["pl", "en"] {
                let value = StringsTable.string(key, language: language)
                for word in banned {
                    XCTAssertFalse(value.contains(word),
                                   "\(key) (\(language)) reads as blame: \(value)")
                }
            }
        }
    }

    func testLoadAndChoiceRecoveryCopyStatesTheDataIsIntact() {
        // R-1 and 3.4 promised to the owner in their own words.
        XCTAssertTrue(StringsTable.string("session.loadFailed", language: "en")
            .contains("was not changed"),
                      "a failed load must say the saved data is intact")
        XCTAssertTrue(StringsTable.string("session.loadFailed", language: "pl")
            .contains("nie zostały zmienione"))
        XCTAssertTrue(StringsTable.string("session.stateReload", language: "en")
            .contains("was saved"),
                      "the reload card must name the committed choice")
        XCTAssertTrue(StringsTable.string("session.stateReload", language: "pl")
            .contains("został zapisany"))
        XCTAssertTrue(StringsTable.string("session.reloadFailed", language: "en")
            .contains("applied twice"), "reload must promise no duplicate application")
    }
}
