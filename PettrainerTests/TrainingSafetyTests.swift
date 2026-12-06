import XCTest
@testable import Pettrainer

/// clarify-training-safety-and-privacy: welfare acceptance for the corrected
/// advice. Each meaning is asserted per locale — a positive assertion of the
/// hedged or bounded clause and a negative assertion banning the categorical or
/// care-delaying wording it replaced — because a single combined check once let
/// a definitive Polish sentence ship next to a hedged English one (CONV-004).
/// Referral strength is asserted separately from causal uncertainty: hedging a
/// cause must never soften the instruction to get help.
final class TrainingSafetyTests: XCTestCase {
    private static let content = try! ContentLoader.load(bundle: .main)

    private func issue(_ id: String) -> BehaviourIssue { Self.content.behaviourIssue(id: id)! }
    private func routine(_ id: String) -> CareRoutine { Self.content.careRoutine(id: id)! }
    /// Every exercise that carries point-of-use risk or cooperation guidance:
    /// the three original risk exercises plus all additive skill ladders.
    static let safetyCarrierIds = ["drop", "handling", "wait", "touch", "u-turn", "back-up",
                                    "muzzle", "chin-rest", "spin", "weave", "tidy-toys",
                                    "paw-target", "play-end", "stay-60", "recall-15m",
                                    "side-switch", "loose-lead-50m", "muzzle-10s", "pass-person",
                                    "pass-seated-dog", "pass-jogger", "greeting-calm",
                                    "pass-moving-group"]

    private func exercise(_ id: String) -> CatalogueEntry { Self.content.exercise(id: id)! }

    // MARK: R-2 — a symptom suggests, a professional decides

    func testAloneCardHedgesTheCauseInBothLocales() {
        let card = issue("alone")
        XCTAssertTrue(card.urgent.pl.contains("mogą wskazywać"),
                      "PL must attribute the signs tentatively: \(card.urgent.pl)")
        XCTAssertTrue(card.urgent.en.lowercased().contains("may indicate"),
                      "EN must attribute the signs tentatively: \(card.urgent.en)")
    }

    func testAloneCardNeverStatesTheDiagnosisItReplaces() {
        let card = issue("alone")
        for banned in ["to jest lęk separacyjny", "to panika separacyjna"] {
            XCTAssertFalse(card.urgent.pl.lowercased().contains(banned),
                           "PL diagnosis survived: \(banned)")
        }
        for banned in ["that is separation panic", "this app cannot fix it",
                       "medication is often the floor"] {
            XCTAssertFalse(card.urgent.en.lowercased().contains(banned),
                           "EN diagnosis or clinical claim survived: \(banned)")
        }
    }

    /// The other half of the rule: the referral itself stays imperative.
    func testAloneReferralStaysFirmWhileTheCauseIsHedged() {
        let card = issue("alone")
        XCTAssertTrue(card.urgent.pl.contains("Nie próbuj rozwiązywać go ćwiczeniami z aplikacji"),
                      "PL must still close the app-training path (urgent)")
        XCTAssertTrue(card.urgent.pl.contains("lekarzem weterynarii")
                        && card.urgent.pl.contains("behawiorystą"),
                      "PL must route to both professions: \(card.urgent.pl)")
        XCTAssertTrue(card.urgent.en.lowercased().contains("contact your veterinarian")
                        && card.urgent.en.lowercased().contains("behaviour professional"),
                      "EN must route to both professions: \(card.urgent.en)")
    }

    func testTradeMistakeStillNamesGuardingAsASignal() {
        let trade = Self.content.mistakes(for: "drop")[0]
        XCTAssertTrue(trade.en.why.lowercased().contains("can be resource guarding"),
                      "EN must hedge the cause: \(trade.en.why)")
        XCTAssertFalse(trade.en.why.lowercased().contains("that is resource guarding"),
                       "EN verdict survived: \(trade.en.why)")
        // PL was already tentative; the wording must not have drifted.
        XCTAssertTrue(trade.pl.why.lowercased().contains("sygnał pilnowania"),
                      "PL must keep its tentative framing: \(trade.pl.why)")
        XCTAssertTrue(trade.pl.fix.contains("behawioryst") && trade.en.fix.lowercased()
            .contains("behaviour professional"), "guarding must route to a professional")
    }

    func testBedStopLineDescribesASignNotACertificate() {
        let card = issue("bed")
        XCTAssertTrue(card.urgent.en.lowercased().contains("a sign of escalating resource guarding"),
                      "EN must hedge the label: \(card.urgent.en)")
        XCTAssertTrue(card.urgent.en.lowercased().contains("call a behaviour professional"),
                      "hedging must not soften the referral: \(card.urgent.en)")
    }

    // MARK: R-1 — training never delays necessary care

    func testNailsWarningDistinguishesPracticeFromNecessaryCare() {
        let nails = routine("care-nails")
        XCTAssertTrue(nails.urgent.pl.contains("nie oznacza odwleczenia koniecznej opieki"),
                      "PL must separate stopping practice from postponing care: \(nails.urgent.pl)")
        XCTAssertTrue(nails.urgent.en.lowercased().contains("not a reason to postpone care"),
                      "EN must separate stopping practice from postponing care: \(nails.urgent.en)")
        XCTAssertTrue(nails.urgent.pl.contains("zamiast czekać na ukończenie treningu"),
                      "PL must forbid waiting on training completion (PL)")
        XCTAssertTrue(nails.urgent.en.lowercased()
            .contains("instead of waiting for the cooperative-care training to be finished"),
                      "EN must forbid waiting on training completion (EN)")
    }

    func testNailsWarningNoLongerBansProfessionalHelp() {
        let nails = routine("care-nails")
        XCTAssertFalse(nails.urgent.pl.contains("nie prosimy nikogo"),
                       "PL blanket ban survived: \(nails.urgent.pl)")
        XCTAssertFalse(nails.urgent.en.lowercased().contains("do not ask anyone"),
                       "EN blanket ban survived: \(nails.urgent.en)")
        // What stays prohibited is the forced trim, not the professional.
        XCTAssertTrue(nails.urgent.pl.contains("na siłę")
                        && nails.urgent.en.lowercased().contains("forced"),
                      "the no-force rule must remain explicit in both locales")
    }

    // MARK: R-2 — the selected safety boundaries agree in both languages

    func testCoatReferralSeparatesGroomerFromVeterinarianInBothLocales() {
        let coat = routine("care-coat")
        XCTAssertTrue(coat.professional.pl.contains("groomera"), "routine mats → groomer (PL)")
        XCTAssertTrue(coat.professional.pl.contains("najpierw skonsultuj się z lekarzem weterynarii"),
                      "pain, changed or unknown skin → veterinarian first (PL)")
        XCTAssertTrue(coat.professional.en.lowercased().contains("groomer's job"),
                      "routine mats → groomer (EN)")
        XCTAssertTrue(coat.professional.en.lowercased().contains("see your veterinarian first"),
                      "pain, changed or unknown skin → veterinarian first (EN)")
        XCTAssertFalse(coat.professional.en.lowercased().contains("a groomer or a veterinarian"),
                       "EN must not offer the two as interchangeable")
    }

    func testMuzzleAdviceCarriesFittingAndHabituationInBothLocales() {
        let card = issue("reactivity")
        let pl = card.now.pl[3]
        let en = card.now.en[3]
        XCTAssertTrue(pl.contains("dobrze dopasowany kaganiec koszykowy"),
                      "PL muzzle line must name a properly fitted basket muzzle: \(pl)")
        XCTAssertTrue(pl.contains("spokojne przyzwyczajenie"),
                      "PL muzzle line must include calm habituation: \(pl)")
        XCTAssertTrue(pl.contains("skontaktuj się z behawiorystą"),
                      "PL muzzle line must keep the referral: \(pl)")
        XCTAssertTrue(en.lowercased().contains("properly fitted basket muzzle"),
                      "EN muzzle line must name a properly fitted basket muzzle: \(en)")
        XCTAssertTrue(en.lowercased().contains("teaching the dog to wear it calmly"),
                      "EN muzzle line must include habituation, not just equipment: \(en)")
        XCTAssertTrue(en.lowercased().contains("behaviour professional"),
                      "EN muzzle line must keep the referral: \(en)")
        XCTAssertFalse(en.lowercased().contains("at the first hint of a teeth-snap"),
                       "EN must not prescribe muzzling at the first hint: \(en)")
    }

    func testTrafficTransportStaysGradualInBothLocales() {
        let card = issue("traffic")
        XCTAssertTrue(card.now.pl[1].contains("stopniowo"), "PL transport introduction is gradual")
        XCTAssertTrue(card.now.en[1].lowercased().contains("gradually"),
                      "EN transport introduction is gradual: \(card.now.en[1])")
        XCTAssertTrue(card.now.en[1].lowercased().contains("choose another way to travel"),
                      "EN keeps the retreat-to-another-option step: \(card.now.en[1])")
    }

    func testVisualBarrierNeverReplacesDistanceInBothLocales() {
        let card = issue("traffic")
        XCTAssertTrue(card.now.pl[2].contains("Osłona nie zastępuje odległości"),
                      "PL must keep the shield-versus-distance rule")
        XCTAssertTrue(card.now.en[2].lowercased().contains("a barrier never replaces the distance"),
                      "EN must keep the shield-versus-distance rule: \(card.now.en[2])")
        XCTAssertFalse(card.now.en[2].lowercased().contains("without physical distance"),
                       "EN must not claim a barrier substitutes for distance")
    }

    func testTrackingIsNeverPresentedAsContainmentInBothLocales() {
        let card = issue("bolting")
        XCTAssertTrue(card.urgent.pl.contains("nie zapobiega ucieczce"),
                      "PL must keep tracking separate from prevention")
        XCTAssertTrue(card.urgent.en.lowercased().contains("does not stop an escape"),
                      "EN must keep tracking separate from prevention: \(card.urgent.en)")
        XCTAssertTrue(card.now.pl[3].contains("nie trzyma go w domu i nie zastąpi bariery"),
                      "PL step must not list GPS as physical security")
        XCTAssertTrue(card.now.en[3].lowercased().contains("does not keep the dog in"),
                      "EN step must not list GPS as physical security: \(card.now.en[3])")
    }

    // MARK: R-5 — basic needs stay unconditional

    func testWaitSafetyKeepsBasicNeedsUnconditionalInBothLocales() {
        let safety = try! XCTUnwrap(exercise("wait").safety)
        XCTAssertTrue(safety.pl.contains("nie są nagradzane wykonaniem komendy ani nie są wstrzymywane"),
                      "PL must rule out earning or withholding basic needs: \(safety.pl)")
        XCTAssertTrue(safety.en.lowercased().contains("never earned with a cue and never withheld"),
                      "EN must rule out earning or withholding basic needs: \(safety.en)")
        XCTAssertTrue(safety.pl.contains("Przerwana seria pozostaje nieukończona"),
                      "PL must keep the unfinished-set meaning: \(safety.pl)")
        XCTAssertTrue(safety.en.lowercased().contains("a stopped set stays unfinished"),
                      "EN must keep the unfinished-set meaning: \(safety.en)")
    }

    func testBowlStepNoteServesTheMealWhateverTheSetScored() {
        let step = exercise("wait").steps[3]
        XCTAssertTrue(step.pl.note!.contains("Miskę podajesz psu zawsze"),
                      "PL bowl note must always give the meal: \(step.pl.note!)")
        XCTAssertTrue(step.en.note!.lowercased().contains("give the meal"),
                      "EN bowl note must always give the meal: \(step.en.note!)")
        XCTAssertFalse(step.pl.note!.contains("dostęp zdobywa się"),
                       "PL wording that makes the meal conditional survived")
        XCTAssertFalse(step.en.note!.lowercased().contains("access is earned"),
                       "EN wording that makes the meal conditional survived")
        // The scored criterion itself is untouched by the safety correction.
        XCTAssertEqual(step.pl.criterion, "Miska dotyka podłogi, a pies nie rusza się, dopóki nie pozwolisz.")
        XCTAssertEqual(step.en.criterion,
                       "The bowl reaches the floor and the dog does not move until released.")
    }

    // MARK: R-4 — content-owned safety on the sensitive exercises

    func testDropSafetyCoversEveryBoundaryInBothLocales() {
        let safety = try! XCTUnwrap(exercise("drop").safety)
        let cases: [(text: String, needles: [String], locale: String)] = [
            (safety.pl, ["bezpieczną zabawkę", "nigdy nie oddawaj",
                         "nie sprawdzaj, czy pies zacznie je pilnować",
                         "natychmiast skontaktuj się z lekarzem weterynarii", "behawioryst"], "PL"),
            (safety.en.lowercased(), ["safe toy", "never return something the dog picked up",
                                      "never test whether the dog will guard",
                                      "contact your veterinarian immediately",
                                      "behaviour professional"], "EN"),
        ]
        for item in cases {
            for needle in item.needles {
                XCTAssertTrue(item.text.contains(needle),
                              "\(item.locale) drop safety loses '\(needle)': \(item.text)")
            }
        }
    }

    func testHandlingSafetyStopsAtPainAndRoutesRedFlagsInBothLocales() {
        let safety = try! XCTUnwrap(exercise("handling").safety)
        XCTAssertTrue(safety.pl.contains("wycofanie, sztywnienie lub ból oznaczają koniec kontaktu"),
                      "PL must stop at withdrawal or pain: \(safety.pl)")
        XCTAssertTrue(safety.en.lowercased().contains("withdrawal, stiffening or pain ends the contact"),
                      "EN must stop at withdrawal or pain: \(safety.en)")
        XCTAssertTrue(safety.pl.contains("Nagła zmiana zachowania") && safety.pl.contains("lekarza"),
                      "PL sudden change routes to the veterinarian first: \(safety.pl)")
        XCTAssertTrue(safety.en.lowercased().contains("a sudden behaviour change"),
                      "EN sudden change routes to the veterinarian first: \(safety.en)")
        XCTAssertTrue(safety.pl.contains("historia pogryzienia") && safety.pl.contains("behawiorysty"),
                      "PL bite history needs a professional assessment: \(safety.pl)")
        XCTAssertTrue(safety.en.lowercased().contains("bite history"),
                      "EN bite history needs a professional assessment: \(safety.en)")
        // The wrong answer to a red flag must be named as wrong in both locales.
        XCTAssertTrue(safety.pl.contains("nie mocniejszego treningu"), "PL: \(safety.pl)")
        XCTAssertTrue(safety.en.lowercased().contains("not harder training"), "EN: \(safety.en)")
    }

    /// The warning belongs to the exercise, not to a UI branch. The three risk
    /// exercises introduced it; every exercise added by
    /// `add-practical-care-and-trick-exercises` carries its own welfare boundary
    /// for the same reason (a tool, a body position, a direction or a resource is
    /// in play). Nothing else may load with one, and no carrier may hold a stub.
    func testSafetyTextIsCarriedByTheRiskExercisesAndTheAddedLadders() {
        let riskExercises: Set<String> = ["drop", "handling", "wait"]
        let addedLadders = Set(Self.safetyCarrierIds).subtracting(["drop", "handling", "wait"])
        let carriers = Set(Self.content.catalogue.compactMap { entry in
            entry.safety == nil ? nil : entry.id
        })
        XCTAssertEqual(carriers, riskExercises.union(addedLadders),
                       "the set of exercises that warn the owner changed shape")
        XCTAssertTrue(riskExercises.isSubset(of: carriers),
                       "a risk exercise lost the warning that routed it here")
        for entry in Self.content.catalogue where carriers.contains(entry.id) {
            let safety = entry.safety!
            XCTAssertFalse(safety.pl.trimmingCharacters(in: .whitespaces).isEmpty, entry.id)
            XCTAssertFalse(safety.en.trimmingCharacters(in: .whitespaces).isEmpty, entry.id)
            XCTAssertGreaterThan(safety.pl.count, 120, "\(entry.id): PL warning too thin to be useful")
            XCTAssertGreaterThan(safety.en.count, 100, "\(entry.id): EN warning too thin to be useful")
        }
    }

    /// Point of use: the warning is read from the entry, not from one step, so a
    /// set resumed at any ordinal still reaches it. Duplicating it inside a step
    /// note would break exactly that guarantee, so it is asserted away here.
    func testSafetyTextIsOwnedByTheEntryAndReachableAtEveryStep() throws {
        for id in Self.safetyCarrierIds {
            let entry = exercise(id)
            let safety = try XCTUnwrap(entry.safety)
            for step in entry.steps {
                for copy in [step.pl, step.en] {
                    for line in [copy.instruction, copy.note].compactMap({ $0 }) {
                        XCTAssertFalse(safety.pl.contains(line) || safety.en.contains(line),
                                       "\(id) step \(step.ordinal): warning duplicated in step copy")
                    }
                }
            }
            // The active language picks one side of the pair, like any other
            // bilingual field; both sides survive the loader either way.
            ContentLocale.override = "en"
            XCTAssertEqual(ContentLocale.value(safety), safety.en)
            ContentLocale.override = "pl"
            XCTAssertEqual(ContentLocale.value(safety), safety.pl)
            ContentLocale.override = nil
        }
    }

    // MARK: Scope notice

    func testScopeNoticeKeysResolveInBothShippedLanguages() {
        for key in ["safety.notice", "safety.noticeTitle", "session.safetyTitle",
                    "about.safetyTitle", "about.safetyBody"] {
            for language in ["pl", "en"] {
                let value = StringsTable.string(key, language: language)
                XCTAssertNotEqual(value, key, "\(key) is missing from the \(language) table")
                XCTAssertFalse(value.isEmpty, "\(key) is empty in \(language)")
            }
        }
        let notice = StringsTable.string("safety.notice", language: "en")
        XCTAssertTrue(notice.lowercased().contains("neither diagnoses nor treats"), notice)
        XCTAssertTrue(StringsTable.string("safety.notice", language: "pl")
            .contains("nie stawiają diagnozy"))
        XCTAssertTrue(StringsTable.string("about.safetyBody", language: "en")
            .lowercased().contains("never put off necessary or urgent veterinary help"))
        let polishScope = StringsTable.string("about.safetyBody", language: "pl")
        XCTAssertTrue(polishScope.contains("niczego nie ocenia ani nie leczy"), polishScope)
        XCTAssertTrue(polishScope.contains("Koniecznej lub pilnej pomocy"), polishScope)
    }

    // MARK: R-6 — the confirmed local identity

    func testLocalPublisherIsTheConfirmedFullIdentity() {
        XCTAssertEqual(PublicConfig.approved.publisher, "ChattyTech Solutions - Mateusz Krupa")
        XCTAssertEqual(PublicConfig.approved.supportEmail, "info@chatty-pal.com")
    }
}
