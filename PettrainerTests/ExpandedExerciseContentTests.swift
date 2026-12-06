import XCTest
@testable import Pettrainer

/// The expanded catalogue (batches one and two): what the shipped copy must *mean*.
///
/// `ContentLoaderTests` pins the structure and the checksum ledger pins the
/// bytes, so this class owns semantics only: the criteria owners score against,
/// the point-of-use welfare routing, hedged causes, and per-locale completeness.
/// Every check runs separately on PL and EN — one combined `&&` pair once let a
/// complete Polish sentence hide an empty English one (CONV-001).
final class ExpandedExerciseContentTests: XCTestCase {
    private static let content = try! ContentLoader.load(bundle: .main)

    /// Every exercise this change added, in catalogue order.
    private static let newExercises = ["touch", "u-turn", "back-up", "muzzle", "chin-rest",
        "spin", "weave", "tidy-toys", "paw-target"]
    /// Batch one only: the two care ladders teach a different difficulty.
    private static let batchOne = ["touch", "u-turn", "back-up"]

    private func entry(_ id: String) -> CatalogueEntry { Self.content.exercise(id: id)! }

    /// Every sentence a step shows the owner, in one locale.
    private func stepLines(_ id: String, _ side: KeyPath<StepSeed, StepCopy>) -> [String] {
        entry(id).steps.flatMap { step in
            let copy = step[keyPath: side]
            return [copy.instruction, copy.criterion, copy.note].compactMap { $0 }
                + (copy.setup ?? []) + (copy.reps ?? [])
        }
    }

    private func allStepCopy(_ step: StepSeed, _ side: KeyPath<StepSeed, StepCopy>) -> StepCopy {
        step[keyPath: side]
    }

    private func cardText(_ card: MistakeEntry) -> String {
        "\(card.symptom) \(card.why) \(card.fix)"
    }

    // MARK: 1. Criteria freeze

    /// The criterion is what the owner scores a rep against, so a wording drift
    /// changes the difficulty of a rung without any validator noticing. Quoted
    /// in full, per locale, in rung order (reviewer request on batch one).
    func testCriteriaMatchTheApprovedCopyInBothLocales() {
        let approved: [(id: String, pl: [String], en: [String])] = [
            ("touch",
             [
                 "Pies dotyka nosem nieruchomej dłoni.",
                 "Pies dotyka nosem pustej dłoni i odbiera nagrodę z drugiej ręki.",
                 "Pies sam robi krok, żeby dotknąć nosem Twojej dłoni.",
                 "Jedno «dotknij» i pokazana dłoń dają jeden kontakt nosem.",
             ],
             [
                 "The dog touches the still palm with their nose.",
                 "The dog touches the empty palm with their nose and takes the reward from your other hand.",
                 "The dog takes a step of their own to touch your palm with their nose.",
                 "One \"touch\" plus the shown palm produces one nose contact.",
             ]),
            ("u-turn",
             [
                 "Pies dobrowolnie zawraca o ćwierć obrotu za dłonią z jedzeniem.",
                 "Pies zawraca o połowę obrotu i patrzy w nowym kierunku.",
                 "Połowa obrotu za pustym gestem, nagroda z drugiej ręki.",
                 "Hasło plus gest dają połowę obrotu.",
                 "Hasło i Twoje obrócenie się dają połowę obrotu plus dwa kroki w nowym kierunku z luźną smyczą.",
             ],
             [
                 "The dog turns a quarter of the way on their own, following the food hand.",
                 "The dog turns halfway and looks in the new direction.",
                 "A half turn to an empty gesture, paid from the other hand.",
                 "The cue plus the gesture produce a half turn.",
                 "The cue plus your own turn produce a half turn and two steps in the new direction with a slack lead.",
             ]),
            ("back-up",
             [
                 "Pies stoi tylnymi łapami na podkładce i nie siada.",
                 "Pies utrzymuje tylne łapy na podkładce, gdy stoisz kilka centymetrów dalej.",
                 "Pies sam cofa tylną łapę na podkładkę.",
                 "Hasło, w razie potrzeby razem z Twoim krokiem do tyłu, daje jedno cofnięcie tylnej łapy.",
                 "Samo «cofnij» daje dwa kroki do tyłu.",
             ],
             [
                 "The dog stands with their hind feet on the mat and does not sit.",
                 "The dog keeps their hind feet on the mat while you stand a few centimetres further away.",
                 "The dog brings a hind foot back onto the mat on their own.",
                 "The cue, with your own step back if needed, produces one backward hind-foot step.",
                 "The cue alone produces two backward steps.",
             ]),
            ("muzzle",
            [
                "Pies dobrowolnie patrzy na pokazany kaganiec.",
                "Pies sam podchodzi do leżącego kagańca i dotyka jego otworu nosem.",
                "Pies wkłada nos w nieruchomy, rozpięty koszyk i sam go wyciąga.",
                "Pies sam wkłada nos do pokazanego pustego kagańca — na razie bez mierzenia czasu.",
                "Pies trzyma nos w kagańcu przez jedną sekundę i sam decyduje o wycofaniu.",
                "Pies trzyma nos w kagańcu przez trzy sekundy i pozostaje spokojny.",
                "Pies trzyma nos w kagańcu i pozostaje spokojny, gdy klamra brzmi z dystansu i gdy luźny pasek dotyka go za uchem — nic nie jest zapięte.",
                "Pies pozwala zapiąć i natychmiast rozpiąć paski przy dobrowolnie włożonym nosie i pozostaje spokojny.",
                "Pies nosi zapięty kaganiec przez trzy sekundy, pozostaje spokojny i sam daje go zdjąć.",
                "Pies robi dwa spokojne kroki za Tobą w zapiętym kagańcu.",
            ],
            [
                "The dog voluntarily looks at the muzzle you show.",
                "The dog approaches the floor muzzle on its own and touches its opening with the nose.",
                "The dog puts its nose into the still, unfastened basket and takes it out again.",
                "The dog puts its nose into the shown empty muzzle on its own — no time measured yet.",
                "The dog keeps its nose in the muzzle for one second and decides when to withdraw.",
                "The dog keeps its nose in the muzzle for three seconds and stays relaxed.",
                "The dog keeps its nose in the muzzle and stays relaxed while the clip sounds at a distance and a loose strap touches behind its ears — nothing is fastened.",
                "The dog allows the straps to be fastened and immediately unfastened with its nose placed voluntarily, and stays calm.",
                "The dog wears the fastened muzzle for three seconds, stays relaxed and allows you to remove it.",
                "The dog takes two calm steps after you wearing the fastened muzzle.",
            ]),
            ("chin-rest",
            [
                "Pies na chwilę opiera brodę o otwartą dłoń.",
                "Pies opiera brodę na nieruchomej dłoni, gdy pusta ręka prowadząca wykonuje ten sam ruch.",
                "Pies kładzie brodę na nieruchomo podanej dłoni.",
                "Pies trzyma brodę na dłoni przez jedną sekundę.",
                "Hasło «broda» plus podanie dłoni dają jedną sekundę kontaktu.",
                "Hasło «broda» plus podanie dłoni dają dwie sekundy kontaktu.",
            ],
            [
                "The dog briefly rests its chin on your open palm.",
                "The dog rests its chin on the still palm while the empty guiding hand makes the same movement.",
                "The dog places its chin on the still presented palm.",
                "The dog keeps its chin on your palm for one second.",
                "The cue \"chin\" plus the palm presentation produces one second of contact.",
                "The cue \"chin\" plus the palm presentation produces two seconds of contact.",
            ]),
            ("spin",
             [
                 "Pies dobrowolnie wykonuje w lewo wygodny dla siebie fragment koła.",
                 "Pies robi jedno pełne, luźne koło w lewo za smakołykiem.",
                 "Pies dobrowolnie wykonuje w prawo wygodny dla siebie fragment koła.",
                 "Pies robi jedno pełne, luźne koło w prawo za smakołykiem.",
                 "Pies robi pełne koło w lewo za pustym gestem.",
                 "Pies robi pełne koło w prawo za pustym gestem.",
                 "Hasło «w lewo» plus gest kierunkowy dają jedno koło w lewo.",
                 "Hasło «w prawo» plus gest kierunkowy dają jedno koło w prawo.",
                 "Samo hasło «w lewo» daje jedno pełne koło w lewo.",
                 "Samo hasło «w prawo» daje jedno pełne koło w prawo.",
             ],
             [
                 "The dog voluntarily moves a comfortable partial circle to the left.",
                 "The dog makes one full, loose circle to the left following the food.",
                 "The dog voluntarily moves a comfortable partial circle to the right.",
                 "The dog makes one full, loose circle to the right following the food.",
                 "The dog makes a full circle to the left to an empty gesture.",
                 "The dog makes a full circle to the right to an empty gesture.",
                 "\"left\" plus the direction gesture produces one circle to the left.",
                 "\"right\" plus the direction gesture produces one circle to the right.",
                 "The cue \"left\" alone produces one full circle to the left.",
                 "The cue \"right\" alone produces one full circle to the right.",
             ]),
            ("weave",
             [
                 "Pies raz przechodzi między Twoimi nieruchomymi nogami.",
                 "Pies obchodzi jedną nogę i wraca przed Ciebie.",
                 "Pies obchodzi drugą nogę i wraca przed Ciebie.",
                 "Pies robi jedną pełną nieruchomą ósemkę za przynętą.",
                 "Pies robi jedną ósemkę za pustym gestem.",
                 "Hasło plus mały gest dają jedną pełną ósemkę.",
             ],
             [
                 "The dog passes once between your stationary legs.",
                 "The dog circles one leg and returns to the front.",
                 "The dog circles the other leg and returns to the front.",
                 "The dog completes one full stationary figure eight with food guidance.",
                 "The dog completes one figure eight to an empty gesture.",
                 "One cue plus small hand signals produces one full figure eight.",
             ]),
            ("tidy-toys",
             [
                 "Pies dobrowolnie chwyta podaną zabawkę.",
                 "Pies sam podnosi zabawkę z podłogi i utrzymuje ją chwilę.",
                 "Pies dobrowolnie podchodzi do otwartego pudełka.",
                 "Pies wypuszcza zabawkę na hasło nad pudełkiem.",
                 "Pies podnosi zabawkę przy pudełku i wypuszcza ją do środka.",
                 "Hasło plus wskazujący gest dają cały ciąg na jeden krok: podnieś, zanieś, upuść.",
             ],
             [
                 "The dog voluntarily mouths the offered toy.",
                 "The dog lifts the toy from the floor by itself and holds it briefly.",
                 "The dog approaches the open box voluntarily.",
                 "The dog releases the toy on the known cue over the box.",
                 "The dog lifts the toy beside the box and drops it inside.",
                 "One cue plus the pointing gesture produces the whole one-step chain: pick up, carry, drop.",
             ]),
            ("paw-target",
             [
                 "Pies sam dotyka łapą celu.",
                 "Pies dotyka łapą celu przeniesionego w inne miejsce.",
                 "Wskazanie plus hasło «łapa» dają jedno dotknięcie celu łapą.",
                 "Hasło «łapa» plus mniejszy gest dają jedno dotknięcie celu z kroku.",
             ],
             [
                 "The dog touches the target with a paw by itself.",
                 "The dog touches the target with a paw after it has been moved.",
                 "The point plus the cue \"paw\" produces one paw contact.",
                 "The cue \"paw\" plus a smaller gesture produces one paw touch from one step away.",
             ]),
        ]

        for exercise in approved {
            let steps = entry(exercise.id).steps
            // Ordinal order is part of the freeze: the same sentences in the
            // wrong order would teach a different ladder.
            XCTAssertEqual(steps.map(\.ordinal), Array(1...steps.count), "\(exercise.id) rung order")
            XCTAssertEqual(steps.map(\.pl.criterion), exercise.pl, "\(exercise.id) PL criteria drifted")
            XCTAssertEqual(steps.map(\.en.criterion), exercise.en, "\(exercise.id) EN criteria drifted")
        }
    }

    // MARK: 2. Point-of-use welfare

    /// One reviewed welfare sentence set per exercise: the immediate-stop
    /// clause, the veterinary-first clause, and (where a red flag is named) the
    /// behaviour-professional clause that must come *after* the vet.
    private struct SafetyCopy {
        let id: String
        let stopPl: String
        let stopEn: String
        let vetPl: String
        let vetEn: String
        let redFlagPl: String?
        let redFlagEn: String?
    }

    private static let safety: [SafetyCopy] = [
        SafetyCopy(
            id: "touch",
            stopPl: "odsunięcie się, sztywnienie albo wahanie kończą tę próbę od razu",
            stopEn: "moving away, stiffening or hesitation end this attempt right away",
            vetPl: "Nagła zmiana zachowania albo ból przy sięganiu do dłoni to najpierw sprawa lekarza weterynarii.",
            vetEn: "A sudden behaviour change or pain when reaching to the hand starts with your veterinarian.",
            redFlagPl: "Warczenie, kłapnięcie zębami albo historia pogryzienia to osobna sprawa: wymaga oceny certyfikowanego behawiorysty, a nie mocniejszego treningu.",
            redFlagEn: "Growling, a teeth-snap or a bite history is a separate matter: it needs a certified behaviour professional's assessment, not harder training."
        ),
        SafetyCopy(
            id: "u-turn",
            stopPl: "Odsunięcie się, zamarznięcie albo wyraźny distress kończą tę próbę",
            stopEn: "Moving away, freezing or clear distress end this attempt",
            vetPl: "Ból albo nagła zmiana zachowania to najpierw lekarz weterynarii.",
            vetEn: "Pain or a sudden behaviour change starts with your veterinarian.",
            redFlagPl: "Warczenie, kłapnięcie zębami albo historia pogryzienia oraz eskalująca obrona zasobów to osobna sprawa: wymaga certyfikowanego behawiorysty.",
            redFlagEn: "Growling, a teeth-snap or a bite history, and escalating resource guarding, are a separate matter: they need a certified behaviour professional."
        ),
        // `back-up`'s only red flag is pain or a sudden change in movement, so
        // its reviewed copy routes to the veterinarian and invents no
        // behaviourist referral; the ordering check below skips when no red-flag
        // clause exists.
        SafetyCopy(
            id: "muzzle",
            stopPl: "Odsunięcie się, sztywnienie, zamarznięcie, pocieranie pyska lub szarpanie kagańca kończą tę próbę",
            stopEn: "Moving away, stiffening, freezing, rubbing at the face or clawing at the muzzle all end this attempt",
            vetPl: "Otarta skóra, ból, niemożność picia lub jedzenia albo nagłe pogorszenie zachowania to najpierw sprawa lekarza weterynarii.",
            vetEn: "Sore skin, pain, inability to eat or drink, or a sudden behaviour change starts with your veterinarian.",
            redFlagPl: "Obrona zasobów, lęk przed dotykiem głowy lub pyska, panika przy kagańcu albo historia pogryzienia zwykle oznaczają, że ta metoda nie jest dla Was odpowiednia — skonsultuj lekarza weterynarii i certyfikowanego behawiorystę.",
            redFlagEn: "Resource guarding, fear of head or face touch, panic at the muzzle, or a bite history usually mean this method is not suitable for you — ask your veterinarian and a certified behaviour professional."
        ),
        SafetyCopy(
            id: "chin-rest",
            stopPl: "uniesienie jej, odsunięcie, sztywnienie albo zamarznięcie kończą tę próbę",
            stopEn: "lifting the chin, moving away, stiffening or freezing end this attempt",
            vetPl: "mogą wskazywać na problem z pyskiem — tu najpierw lekarz weterynarii",
            vetEn: "can point to a mouth problem — start with your veterinarian",
            redFlagPl: "Warczenie, kłapnięcie zębami albo historia pogryzienia wymagają certyfikowanego behawiorysty.",
            redFlagEn: "Growling, a teeth-snap or a bite history needs a certified behaviour professional."
        ),
        SafetyCopy(
            id: "spin",
            stopPl: "Jeśli pies jedynie gubi trasę, bez objawów dyskomfortu, zakończ próbę",
            stopEn: "If the dog only loses the route, without signs of discomfort, end the attempt",
            vetPl: "skonsultuj lekarza weterynarii przed powrotem do niego",
            vetEn: "consult your veterinarian before returning to it",
            redFlagPl: nil,
            redFlagEn: nil
        ),
        SafetyCopy(
            id: "weave",
            stopPl: "Zgubiona trasa albo wahanie bez innych objawów kończą tę próbę",
            stopEn: "A lost route or a hesitation, with no other signs, ends this attempt",
            vetPl: "Potknięcie, sztywnienie albo niechęć do ruchu kończą tę próbę",
            vetEn: "Stumbling, stiffness or reluctance to move end this attempt",
            redFlagPl: nil,
            redFlagEn: nil
        ),
        SafetyCopy(
            id: "tidy-toys",
            stopPl: "kończą tę próbę: zachowaj dystans, zostaw psu jego przedmiot i skończ serię",
            stopEn: "end this attempt: create distance, leave the dog its item and end the set",
            vetPl: "to najpierw sprawa lekarza weterynarii",
            vetEn: "starts with your veterinarian",
            redFlagPl: "Eskalująca obrona zasobów albo historia pogryzienia to osobna sprawa",
            redFlagEn: "Escalating resource guarding or a bite history is a separate matter"
        ),
        SafetyCopy(
            id: "paw-target",
            stopPl: "Odsunięcie się, siadanie, kładzenie albo cofanie kończą tę próbę",
            stopEn: "Moving away, sitting, lying down or stepping back all end this attempt",
            vetPl: "skonsultuj lekarza weterynarii",
            vetEn: "consult your veterinarian",
            redFlagPl: nil,
            redFlagEn: nil
        ),
        SafetyCopy(
            id: "back-up",
            stopPl: "Odsunięcie się, zamarznięcie albo frustracja kończą tę próbę",
            stopEn: "Moving away, freezing or showing frustration end this attempt",
            vetPl: "Sztywnienie, kulawizna, ból albo nagła zmiana w ruchu do tyłu to najpierw sprawa lekarza weterynarii.",
            vetEn: "Stiffness, lameness, pain or a sudden change in moving backwards starts with your veterinarian.",
            redFlagPl: nil,
            redFlagEn: nil
        ),
    ]

    /// The warning is content, shown before every step including a resumed one,
    /// so it must survive in the loaded bundle in both languages.
    func testSafetyCopyStopsTheAttemptAndRoutesToTheVeterinarianInBothLocales() {
        for expected in Self.safety {
            guard let safety = entry(expected.id).safety else {
                XCTFail("\(expected.id): the point-of-use warning is missing")
                continue
            }
            // Locale-independent invariants, checked on every one of the three:
            // the dog's refusal ends the attempt, and pain reaches a vet.
            XCTAssertTrue(safety.pl.contains("kończą tę próbę"), "\(expected.id) PL: \(safety.pl)")
            XCTAssertTrue(safety.pl.contains("weterynari"), "\(expected.id) PL: \(safety.pl)")
            XCTAssertTrue(safety.en.contains("end this attempt"), "\(expected.id) EN: \(safety.en)")
            XCTAssertTrue(safety.en.contains("veterinarian"), "\(expected.id) EN: \(safety.en)")

            // The reviewed clauses themselves, quoted in full per locale.
            XCTAssertTrue(safety.pl.contains(expected.stopPl), "\(expected.id) PL stop clause: \(safety.pl)")
            XCTAssertTrue(safety.pl.contains(expected.vetPl), "\(expected.id) PL veterinary clause: \(safety.pl)")
            XCTAssertTrue(safety.en.contains(expected.stopEn), "\(expected.id) EN stop clause: \(safety.en)")
            XCTAssertTrue(safety.en.contains(expected.vetEn), "\(expected.id) EN veterinary clause: \(safety.en)")
        }
    }

    /// Veterinary first, behaviour professional second — a red flag may not
    /// become the reason to postpone a pain workup. Order is read off the same
    /// loaded string, per locale.
    func testSafetyCopyRoutesPainBeforeRedFlagsInBothLocales() throws {
        for expected in Self.safety {
            let safety = try XCTUnwrap(entry(expected.id).safety)
            guard let redFlagPl = expected.redFlagPl, let redFlagEn = expected.redFlagEn else { continue }

            let plVet = try XCTUnwrap(safety.pl.firstRange(of: expected.vetPl))
            let plRedFlag = try XCTUnwrap(safety.pl.firstRange(of: redFlagPl))
            XCTAssertLessThan(plVet.lowerBound, plRedFlag.lowerBound,
                              "\(expected.id) PL names the bite-history red flag before the vet: \(safety.pl)")
            XCTAssertTrue(safety.pl.contains(redFlagPl), "\(expected.id) PL red-flag clause: \(safety.pl)")

            let enVet = try XCTUnwrap(safety.en.firstRange(of: expected.vetEn))
            let enRedFlag = try XCTUnwrap(safety.en.firstRange(of: redFlagEn))
            XCTAssertLessThan(enVet.lowerBound, enRedFlag.lowerBound,
                              "\(expected.id) EN names the bite-history red flag before the vet: \(safety.en)")
            XCTAssertTrue(safety.en.contains(redFlagEn), "\(expected.id) EN red-flag clause: \(safety.en)")
        }
    }

    // MARK: 3. Hedged causes (CONV-004)

    /// The modality words the reviewed copy actually uses. "Often"/"często" and
    /// "could"/"mógł" hedge a cause exactly like "usually"/"zwykle"; the point
    /// is that a symptom never *establishes* one.
    private static let hedgedPl = ["zwykle", "najczęściej", "najprawdopodobniej", "może", "bywa",
                                   "często", "prawdopodobnie", "mógł", "mogła", "mogły", "mogło"]
    private static let hedgedEn = ["usually", "most often", "likely", "may", "can",
                                   "mostly", "often", "could"]

    /// Causal claims that would read as a diagnosis of the dog rather than of
    /// the setup, banned per locale.
    private static let categoricalPl = ["to znak, że pies", "pies manipuluje", "pies testuje",
                                        "dominacj", "alf"]
    private static let categoricalEn = ["the dog is manipulating", "the dog is testing you",
                                        "dominan", "alpha"]

    func testTroubleshootingCausesStayHedgedInBothLocales() {
        for id in Self.newExercises {
            let cards = Self.content.mistakes(for: id)
            XCTAssertFalse(cards.isEmpty, "\(id): no troubleshooting to check")
            for (index, card) in cards.enumerated() {
                let pl = cardText(card.pl).lowercased()
                let en = cardText(card.en).lowercased()
                XCTAssertFalse(pl.isEmpty, "\(id) card \(index + 1): empty PL card")
                XCTAssertFalse(en.isEmpty, "\(id) card \(index + 1): empty EN card")
                XCTAssertTrue(Self.hedgedPl.contains { card.pl.why.lowercased().contains($0) },
                              "\(id) card \(index + 1) states a cause without hedging (PL): \(card.pl.why)")
                XCTAssertTrue(Self.hedgedEn.contains { card.en.why.lowercased().contains($0) },
                              "\(id) card \(index + 1) states a cause without hedging (EN): \(card.en.why)")
            }
        }
    }

    func testTroubleshootingNeverDiagnosesTheDogInEitherLocale() {
        for id in Self.newExercises {
            for card in Self.content.mistakes(for: id) {
                for banned in Self.categoricalPl {
                    XCTAssertFalse(card.pl.why.lowercased().contains(banned),
                                   "\(id): PL diagnosis survived (\"\(card.pl.why)\"): \(banned)")
                }
                for banned in Self.categoricalEn {
                    XCTAssertFalse(card.en.why.lowercased().contains(banned),
                                   "\(id): EN diagnosis survived (\"\(card.en.why)\"): \(banned)")
                }
            }
        }
    }

    // MARK: 4. No aversives, no error markers, no gating copy

    /// Punishment or coercion phrased any way in either language.
    // A bare "szarp" also matches welfare copy prohibiting a tug or describing
    // how to remove a muzzle *without* a struggle. Pin coercive instructions,
    // not the vocabulary needed to forbid them.
    private static let aversivePl = ["nie!", "fie!", "karz psa", "przyciśnij", "wcisnij", "wcisnąć",
                                     "przytrzymaj", "szarpnij", "szarp psa", "szarp smyczą",
                                     "obroża antyszczekowa", "dominacj", "alfa"]
    private static let aversiveEn = ["no!", "ah ah", "eh-eh", "punish the dog", "push the dog down",
                                     "hold the dog down", "scruff", "bark collar", "dominan", "alpha"]

    /// Nothing may tell the owner a step is locked behind unfinished work:
    /// prerequisites recommend, they never block (product invariant).
    private static let gatingPl = ["odblokuj", "zablokowana", "wymaga ukończenia", "musisz najpierw"]
    private static let gatingEn = ["unlock", "locked", "must first complete"]

    func testStepCopyCarriesNoAversiveOrErrorMarkerInEitherLocale() {
        for id in Self.newExercises {
            for banned in Self.aversivePl {
                XCTAssertFalse(stepLines(id, \.pl).contains { $0.lowercased().contains(banned) },
                               "\(id): aversive wording survived in PL step copy (\(banned))")
            }
            for banned in Self.aversiveEn {
                XCTAssertFalse(stepLines(id, \.en).contains { $0.lowercased().contains(banned) },
                               "\(id): aversive wording survived in EN step copy (\(banned))")
            }
            for banned in Self.gatingPl {
                XCTAssertFalse(stepLines(id, \.pl).contains { $0.lowercased().contains(banned) },
                               "\(id): locked-content wording survived in PL step copy (\(banned))")
            }
            for banned in Self.gatingEn {
                XCTAssertFalse(stepLines(id, \.en).contains { $0.lowercased().contains(banned) },
                               "\(id): locked-content wording survived in EN step copy (\(banned))")
            }
            // An advisory prerequisite list is the only gate-shaped field in the
            // content, and it never locks anything. Only `tidy-toys` declares one:
            // the released exercise whose release cue its chain reuses.
            XCTAssertEqual(entry(id).requires, id == "tidy-toys" ? ["drop"] : [],
                           "\(id): the prerequisite field changed shape")
        }
    }

    // MARK: 5. Task-specific troubleshooting

    /// Each exercise must answer the difficulty its own ladder produces, in the
    /// language the owner is reading.
    func testEachExerciseNamesItsExpectedDifficultyPerLocale() {
        let expected: [(id: String, pl: String, en: String)] = [
            ("touch", "liże", "licks"),
            ("u-turn", "plącze", "tangling"),
            ("back-up", "siada", "sits"),
            ("muzzle", "nie podchodzi", "won't approach"),
            ("chin-rest", "liże rękę", "licks my hand"),
            ("spin", "siada albo cofa", "sits or steps back"),
            ("weave", "szerokim łukiem", "goes wide"),
            ("tidy-toys", "przynosi ją do ręki", "brings it to my hand"),
            ("paw-target", "siada lub kładzie się", "sits or lies down"),
        ]
        for item in expected {
            let cards = Self.content.mistakes(for: item.id)
            XCTAssertTrue(cards.contains { cardText($0.pl).contains(item.pl) },
                          "\(item.id): no PL card names the expected difficulty (\(item.pl))")
            XCTAssertTrue(cards.contains { cardText($0.en).contains(item.en) },
                          "\(item.id): no EN card names the expected difficulty (\(item.en))")
        }
    }

    /// Welfare: a back-up that is refused may be pain. The card has to exist and
    /// the same card must carry that route in both languages, or a Polish owner
    /// reads a warning the English owner never sees (CONV-001).
    func testBackUpCarriesAWithdrawalCardRoutedToTheVeterinarianInBothLocales() throws {
        let cards = Self.content.mistakes(for: "back-up")
        let index = try XCTUnwrap(
            cards.firstIndex { card in
                cardText(card.pl).contains("odchodzi") && cardText(card.pl).contains("weterynarii")
            },
            "back-up: no PL card covers the dog leaving and routes it to a veterinarian")
        let matched = cardText(cards[index].en).lowercased()
        XCTAssertTrue(matched.contains("leaves"), "back-up card \(index + 1) EN: \(matched)")
        XCTAssertTrue(matched.contains("veterinarian"), "back-up card \(index + 1) EN: \(matched)")
    }

    // MARK: 6. Completeness per locale

    /// A half-filled step renders as a blank instruction on the set screen, and
    /// `title` is unwritten for every batch-one rung: a non-nil title would mean
    /// the copy diverged from the reviewed draft.
    func testEveryStepCarriesCompleteCopyInBothLocales() {
        for id in Self.newExercises {
            let steps = entry(id).steps
            XCTAssertFalse(steps.isEmpty, "\(id): no steps loaded")
            for step in steps {
                for side in [\.pl, \.en] as [KeyPath<StepSeed, StepCopy>] {
                    let copy = allStepCopy(step, side)
                    let locale = side == \StepSeed.pl ? "PL" : "EN"
                    XCTAssertFalse(copy.instruction.trimmingCharacters(in: .whitespaces).isEmpty,
                                   "\(id) step \(step.ordinal): empty instruction (\(locale))")
                    XCTAssertFalse(copy.criterion.trimmingCharacters(in: .whitespaces).isEmpty,
                                   "\(id) step \(step.ordinal): empty criterion (\(locale))")
                    XCTAssertNotNil(copy.setup, "\(id) step \(step.ordinal): no setup (\(locale))")
                    XCTAssertNotNil(copy.reps, "\(id) step \(step.ordinal): no reps (\(locale))")
                    XCTAssertFalse((copy.setup ?? []).isEmpty,
                                   "\(id) step \(step.ordinal): blank setup list (\(locale))")
                    XCTAssertFalse((copy.reps ?? []).isEmpty,
                                   "\(id) step \(step.ordinal): blank reps list (\(locale))")
                    for line in (copy.setup ?? []) + (copy.reps ?? []) {
                        XCTAssertFalse(line.trimmingCharacters(in: .whitespaces).isEmpty,
                                       "\(id) step \(step.ordinal): blank line (\(locale))")
                    }
                    // Exactly one note: the trap the reviewer named, present and
                    // not split across fields.
                    XCTAssertNotNil(copy.note, "\(id) step \(step.ordinal): no note (\(locale))")
                    XCTAssertFalse((copy.note ?? "").trimmingCharacters(in: .whitespaces).isEmpty,
                                   "\(id) step \(step.ordinal): blank note (\(locale))")
                    XCTAssertNil(copy.title, "\(id) step \(step.ordinal): title was never reviewed")
                }
            }
        }
    }

    func testEveryTroubleshootingCardCarriesAllSixFields() {
        for id in Self.newExercises {
            let cards = Self.content.mistakes(for: id)
            XCTAssertFalse(cards.isEmpty, "\(id): no troubleshooting cards")
            for (index, card) in cards.enumerated() {
                let label = "\(id) card \(index + 1)"
                XCTAssertFalse(card.pl.symptom.trimmingCharacters(in: .whitespaces).isEmpty,
                               "\(label) PL symptom")
                XCTAssertFalse(card.pl.why.trimmingCharacters(in: .whitespaces).isEmpty,
                               "\(label) PL why")
                XCTAssertFalse(card.pl.fix.trimmingCharacters(in: .whitespaces).isEmpty,
                               "\(label) PL fix")
                XCTAssertFalse(card.en.symptom.trimmingCharacters(in: .whitespaces).isEmpty,
                               "\(label) EN symptom")
                XCTAssertFalse(card.en.why.trimmingCharacters(in: .whitespaces).isEmpty,
                               "\(label) EN why")
                XCTAssertFalse(card.en.fix.trimmingCharacters(in: .whitespaces).isEmpty,
                               "\(label) EN fix")
            }
        }
    }

    // MARK: 7. The turn cue stays distinct (R12)

    /// The English turn cue became "turn" because the shipped loose-lead advice
    /// already pays out "let's go" for *moving forward*. Reusing it would make
    /// one spoken phrase mean two opposite behaviours, so the collision must not
    /// come back into this exercise's English text.
    func testTurnCueIsTurnAndNeverTheLooseLeadGoCue() {
        let uTurn = entry("u-turn")
        let polishText = ([uTurn.names.pl.name, uTurn.names.pl.description, uTurn.tagline.pl]
            + stepLines("u-turn", \.pl) + Self.content.mistakes(for: "u-turn").map { cardText($0.pl) })
            .joined(separator: " ")
        let englishText = ([uTurn.names.en.name, uTurn.names.en.description, uTurn.tagline.en]
            + stepLines("u-turn", \.en) + Self.content.mistakes(for: "u-turn").map { cardText($0.en) })
            .joined(separator: " ")
            .lowercased()

        XCTAssertTrue(polishText.contains("«zmiana»"), "PL turn cue is missing: \(polishText)")
        XCTAssertTrue(englishText.contains("\"turn\""), "EN turn cue is not \"turn\": \(englishText)")
        XCTAssertFalse(englishText.contains("let's go"), "the loose-lead go cue leaked into u-turn EN")
        XCTAssertFalse(englishText.contains("let\u{2019}s go"), "the loose-lead go cue leaked into u-turn EN")

        // The phrase really does belong to the shipped lead advice, which is why
        // this exercise may not also use it.
        let leash = Self.content.mistakes(for: "leash").map { cardText($0.en).lowercased() }
        XCTAssertTrue(leash.contains { $0.contains("let's go") },
                      "the loose-lead cue this exclusion protects is gone")
    }


    // MARK: Batch two — the tool and the support palm (task 4.4)

    /// The basket ladder stops drawing food exactly where its copy stops
    /// preloading it; the chin ladder fades the guiding hand one rung later.
    /// Voice is off through the whole tool ladder and arrives with the chin cue.
    func testBatchTwoFadesFoodAndVoiceWhereTheLaddersSay() throws {
        let muzzle = entry("muzzle")
        XCTAssertEqual(muzzle.steps.map(\.motion), [
            .muzzleTarget, .muzzleTarget, .muzzleApproach, .muzzleTarget, .muzzleTarget,
            .muzzleTarget, .muzzleStrap, .muzzleFastened, .muzzleFastened, .muzzleWalk,
        ])
        XCTAssertEqual(muzzle.steps.map { $0.pose?.rawValue ?? "" },
                       ["look", "sniff", "", "", "", "", "", "", "", ""],
                       "only the two rungs that change the body say so")
        for ordinal in 1...3 {
            XCTAssertEqual(LureStages.stage(exerciseId: "muzzle", stepOrdinal: ordinal), .lure,
                           "rung \(ordinal) still puts food at the opening")
        }
        for ordinal in 4...10 {
            XCTAssertEqual(LureStages.stage(exerciseId: "muzzle", stepOrdinal: ordinal), .verbal,
                           "rung \(ordinal) must show no food at all")
        }
        XCTAssertEqual(StepDiagramMarks.dotPaint(.muzzleApproach, stage: .lure), .treat)
        XCTAssertFalse(StepDiagramMarks.showsArrow(.muzzleApproach, stage: .lure),
                       "the basket never moves toward the dog, so a lure path would lie")
        XCTAssertFalse(muzzle.steps.contains { $0.sound ?? false },
                       "this ladder never speaks: no verbal cue is trained here")

        let chin = entry("chin-rest")
        XCTAssertEqual(chin.steps.map(\.motion), Array(repeating: .chinRest, count: 6))
        XCTAssertEqual(LureStages.stage(exerciseId: "chin-rest", stepOrdinal: 1), .lure)
        XCTAssertEqual(LureStages.stage(exerciseId: "chin-rest", stepOrdinal: 2), .emptyHand)
        for ordinal in 3...6 {
            XCTAssertEqual(LureStages.stage(exerciseId: "chin-rest", stepOrdinal: ordinal), .verbal,
                           "from rung 3 only the still support palm is offered")
        }
        XCTAssertEqual(StepDiagramMarks.dotPaint(.chinRest, stage: .emptyHand), .hollow,
                       "rung 2 keeps the guide after the food is gone")
        XCTAssertEqual(StepDiagramMarks.dotPaint(.chinRest, stage: .verbal), .none)
        XCTAssertFalse(StepDiagramMarks.showsArrow(.chinRest, stage: .verbal),
                       "the treat's route must not outlive the treat")
        XCTAssertEqual(chin.steps.map { $0.sound ?? false }, [false, false, false, false, true, true],
                       "the cue arrives at rung 5, with the palm still in the criterion")
    }

    /// Basket and support palm are permanent objects; only rungs 8+ may show a
    /// fastened loop, and rung 2 meets the basket on the floor.
    func testBatchTwoDrawsItsPermanentObjectsAndNoRestraint() throws {
        for motion in [StepMotion.muzzleTarget, .muzzleApproach, .muzzleStrap,
                       .muzzleFastened, .muzzleWalk] {
            XCTAssertTrue(StepDiagramMarks.drawsMuzzle(motion),
                          "the copy never removes the basket, so no stage may hide it")
            XCTAssertFalse(StepDiagramMarks.lureArrows.contains(motion),
                           "\(motion) has no lure path to fade")
        }
        XCTAssertFalse(StepDiagramMarks.drawsMuzzle(.noseTouch))
        XCTAssertFalse(StepDiagramMarks.muzzleStrapsVisible(.muzzleTarget))
        XCTAssertFalse(StepDiagramMarks.muzzleStrapsVisible(.muzzleApproach))
        XCTAssertTrue(StepDiagramMarks.muzzleStrapsVisible(.muzzleStrap))
        XCTAssertFalse(StepDiagramMarks.muzzleStrapsFastened(.muzzleStrap),
                       "rung 7 is scored with nothing fastened")
        XCTAssertTrue(StepDiagramMarks.muzzleStrapsFastened(.muzzleFastened))
        XCTAssertTrue(StepDiagramMarks.muzzleStrapsFastened(.muzzleWalk))
        XCTAssertNotEqual(StepDiagramMarks.muzzleBasketPosition(forPose: .sniff).outline,
                          StepDiagramMarks.muzzleBasketPosition(forPose: .stand).outline,
                          "the floor basket and the held basket are different drawings")
        XCTAssertTrue(StepDiagramMarks.drawsSupportPalm(.chinRest))
        XCTAssertFalse(StepDiagramMarks.drawsSupportPalm(.noseTouch),
                       "the nose target palm and the support palm are different exercises")
    }

    /// A new gear id without an icon or a label would render as its own key.
    func testBasketMuzzleGearResolvesInBothLanguages() throws {
        XCTAssertTrue(Set(GearId.allCases.map(\.rawValue)).contains("basket-muzzle"))
        for language in ["pl", "en"] {
            let label = StringsTable.string("gear.basket-muzzle", language: language)
            XCTAssertFalse(label.isEmpty || label == "gear.basket-muzzle",
                           "the gear row cannot fall back to its key (\(language))")
        }
        XCTAssertEqual(StringsTable.string("gear.basket-muzzle", language: "pl"), "Kaganiec koszykowy")
        XCTAssertEqual(StringsTable.string("gear.basket-muzzle", language: "en"), "Basket muzzle")
        XCTAssertTrue(entry("muzzle").gear.contains(.basketMuzzle))
        XCTAssertFalse(entry("chin-rest").gear.contains(.basketMuzzle),
                       "the chin ladder uses hands and food only")
    }

    // MARK: Batch three — spin, weave, tidy-toys, paw target (task 5.4)

    /// The trick ladders have physical boundaries that both the copy and the drawing
    /// must keep: a partial turn is scored as a partial turn, the two directions are
    /// two different words, the tidy chain reuses the release cue the dog already
    /// knows, and the paw target never becomes a platform or a lure chase.
    func testTrickLaddersScoreWhatTheyDescribe() throws {
        let spin = entry("spin")
        XCTAssertEqual(spin.steps.map(\.motion), [
            .spinLeftPartial, .spinLeft, .spinRightPartial, .spinRight, .spinLeft, .spinRight,
            .spinLeft, .spinRight, .spinLeft, .spinRight,
        ], "rungs 1 and 3 must draw an open arc, not a closed circle")
        for side in [\.pl, \.en] as [KeyPath<StepSeed, StepCopy>] {
            let line = spin.steps[0][keyPath: side].instruction
            XCTAssertFalse(line.contains("45"), "an invented angle is not a criterion: \(line)")
        }
        for (index, step) in spin.steps.enumerated() {
            XCTAssertEqual(step.sound ?? false, index >= 6,
                           "spin rungs 7-10 are the cued ones, no earlier")
        }
        XCTAssertTrue(spin.steps[6].pl.criterion.contains("«w lewo»"))
        XCTAssertTrue(spin.steps[7].pl.criterion.contains("«w prawo»"))
        XCTAssertTrue(spin.steps[6].en.criterion.lowercased().contains("\"left\""))
        XCTAssertTrue(spin.steps[7].en.criterion.lowercased().contains("\"right\""))
        XCTAssertNotEqual(spin.steps[6].pl.criterion, spin.steps[7].pl.criterion,
                          "one criterion cannot name two opposite circles")
        XCTAssertTrue(spin.names.pl.description.contains("stronę psa")
                      || spin.names.pl.description.contains("psa, nie Twoją"),
                      "the direction convention never reaches the owner")

        let weave = entry("weave")
        XCTAssertEqual(weave.steps.map(\.motion),
                       [.weavePass, .weaveAround, .weaveAround, .weaveEight, .weaveEight, .weaveEight])
        let weaveAll = stepLines("weave", \.pl) + stepLines("weave", \.en)
        XCTAssertFalse(weaveAll.contains { $0.lowercased().contains("faster") || $0.contains("szybciej") },
                       "the source’s speed-up advice must not sneak back in")
        XCTAssertTrue(stepLines("weave", \.pl).joined().contains("nieruchom"),
                      "PL: planted legs are the whole point")
        XCTAssertTrue(stepLines("weave", \.en).joined().lowercased().contains("planted")
                      || stepLines("weave", \.en).joined().lowercased().contains("stationary"),
                      "EN: planted legs are the whole point")
        XCTAssertEqual(weave.steps.map { $0.sound ?? false }, [false, false, false, false, false, true],
                       "the cue arrives on the last rung, with the gesture still present")

        let tidy = entry("tidy-toys")
        XCTAssertEqual(tidy.steps.map(\.motion),
                       [.toyHold, .toyHold, .boxApproach, .toyToBox, .toyToBoxPoint, .toyToBoxPoint],
                       "rung 3 practises the box empty, so it must not draw the carrying toy")
        XCTAssertTrue(tidy.steps[2].pl.criterion.contains("pudełka"),
                      "rung 3 is the empty-box settling rung: \(tidy.steps[2].pl.criterion)")
        XCTAssertFalse(tidy.steps[2].sound ?? true, "nothing is spoken during the settling rung")
        for index in [3, 4, 5] {
            XCTAssertTrue(tidy.steps[index].sound ?? false, "rung \(index + 1) speaks a cue")
        }
        XCTAssertTrue(stepLines("tidy-toys", \.pl).joined().contains("jeden krok od pudełka"),
                      "the scored endpoint stopped being a one-step carry (PL)")
        XCTAssertTrue(stepLines("tidy-toys", \.en).joined().lowercased().contains("one step from the box"),
                      "the scored endpoint stopped being a one-step carry (EN)")
        XCTAssertTrue(stepLines("tidy-toys", \.pl).joined().contains("«puść»"),
                      "the reused Polish release cue is misquoted")
        XCTAssertTrue(stepLines("tidy-toys", \.en).joined().lowercased().contains("\"drop it\""),
                      "the reused English cue is \"drop it\"")

        let paw = entry("paw-target")
        XCTAssertEqual(paw.steps.map(\.motion),
                       [.pawTarget, .pawTarget, .pawTargetPointed, .pawTargetPointed])
        XCTAssertEqual(paw.steps[3].pl.setup?[1], "Pies stoi krok od celu",
                       "the dog, not the handler, starts one step from the target")
        XCTAssertEqual(paw.steps[3].en.setup?[1], "The dog stands one step from the target")
        let pawAll = stepLines("paw-target", \.pl) + stepLines("paw-target", \.en)
        for banned in ["podwyżesz", "pedestał", "skrzyn", "głaz", "pień", "pnie",
                       "rock", "stool", "platform", "elevat", "step up onto"] {
            XCTAssertFalse(pawAll.contains { $0.lowercased().contains(banned) },
                           "a paw step tells the owner to raise the target (\(banned))")
        }
        let pawSafety = try XCTUnwrap(paw.safety)
        XCTAssertTrue(pawSafety.pl.contains("podwyższenia")
                      && pawSafety.en.lowercased().contains("elevation"),
                      "the floor-only boundary has to be stated where the owner reads it")
    }

    /// Spin and weave keep the drawn route after the food is gone because the path is
    /// the dog’s; tidy and paw never show food at all, and their pointing hand is an
    /// object that outlives every stage.
    func testTrickMarksFollowTheApprovedFadeRules() throws {
        for ordinal in 1...4 {
            XCTAssertEqual(LureStages.stage(exerciseId: "spin", stepOrdinal: ordinal), .lure)
        }
        for ordinal in 5...8 {
            XCTAssertEqual(LureStages.stage(exerciseId: "spin", stepOrdinal: ordinal), .emptyHand,
                           "rung \(ordinal) guides with an empty hand")
        }
        for ordinal in 9...10 {
            XCTAssertEqual(LureStages.stage(exerciseId: "spin", stepOrdinal: ordinal), .verbal)
            XCTAssertTrue(StepDiagramMarks.showsArrow(.spinLeft, stage: .verbal),
                          "the circle the dog walks stays drawn after the food is gone")
        }
        XCTAssertEqual(StepDiagramMarks.dotPaint(.spinLeft, stage: .verbal), .none)
        XCTAssertFalse(StepDiagramMarks.lureArrows.contains(.spinLeft))
        XCTAssertEqual(LureStages.stage(exerciseId: "weave", stepOrdinal: 4), .lure)
        XCTAssertEqual(LureStages.stage(exerciseId: "weave", stepOrdinal: 6), .emptyHand,
                       "the last weave rung still shows the small signal, without food")
        XCTAssertFalse(StepDiagramMarks.lureArrows.contains(.weaveEight))
        for stage in [DiagramStage.lure, .emptyHand, .verbal] {
            XCTAssertEqual(StepDiagramMarks.dotPaint(.toyToBox, stage: stage), .none,
                           "food is only ever a payment in the tidy chain")
            XCTAssertEqual(StepDiagramMarks.dotPaint(.pawTarget, stage: stage), .none,
                           "the paw ladder has no food marker to fade")
            XCTAssertEqual(StepDiagramMarks.dotPaint(.toyToBoxPoint, stage: stage), .hand,
                           "the pointing hand survives every stage")
            XCTAssertEqual(StepDiagramMarks.dotPaint(.pawTargetPointed, stage: stage), .hand)
        }
        XCTAssertTrue(StepDiagramMarks.drawsPawTarget(.pawTarget))
        XCTAssertTrue(StepDiagramMarks.drawsPawTarget(.pawTargetPointed))
        XCTAssertTrue(StepDiagramMarks.drawsStationaryLegs(.weaveEight))
        XCTAssertFalse(StepDiagramMarks.drawsStationaryLegs(.toyToBox))
        XCTAssertTrue(StepDiagramMarks.drawsBox(.boxApproach),
                       "the settling rung has to show what the dog is aiming at")
        XCTAssertFalse(StepDiagramMarks.drawsToy(.boxApproach),
                       "the settling rung is practised without a toy")
        XCTAssertFalse(StepDiagramMarks.showsArrow(.boxApproach, stage: .lure),
                       "nothing moves on the settling rung, so no route may be drawn")
        XCTAssertEqual(StepDiagramMarks.dotPaint(.boxApproach, stage: .lure), .none)
        XCTAssertFalse(StepDiagramMarks.drawsBox(.toyHold),
                       "the box arrives only on rung three; the first two rungs teach holding a toy")
        XCTAssertTrue(StepDiagramMarks.drawsHeldToy(.toyHold))
        XCTAssertFalse(StepDiagramMarks.drawsHeldToy(.toyToBoxPoint),
                       "from the settling rung the toy belongs on the floor")
    }

    /// Two welfare routes specific to the tricks: a physical sign stops a movement
    /// exercise until a veterinarian has seen it, and guarding stops the tidy chain
    /// rather than being trained through.
    func testTrickWelfareStopsBeforeMorePractice() throws {
        for id in ["spin", "weave"] {
            let safety = try XCTUnwrap(entry(id).safety)
            XCTAssertTrue(safety.pl.contains("weterynarii przed powrotem do niego"),
                          "\(id) PL lets the owner keep practising through a physical sign: \(safety.pl)")
            XCTAssertTrue(safety.en.lowercased().contains("before returning to it"),
                          "\(id) EN does the same: \(safety.en)")
        }
        let cards = Self.content.mistakes(for: "tidy-toys")
        let index = try XCTUnwrap(
            cards.firstIndex { cardText($0.pl).contains("warczy") && cardText($0.pl).contains("behawior") },
            "tidy-toys: no PL card covers growling over the toy and routes it to a professional")
        let en = cardText(cards[index].en).lowercased()
        XCTAssertTrue(en.contains("end the set"), "card \(index + 1) EN: \(en)")
        XCTAssertTrue(en.contains("behaviour professional"), "card \(index + 1) EN: \(en)")

        let paw = try XCTUnwrap(entry("paw-target").safety)
        XCTAssertTrue(paw.pl.contains("kulawizn"), "paw-target PL must route lameness to a veterinarian")
        XCTAssertTrue(paw.en.lowercased().contains("lameness"))
        XCTAssertTrue(paw.pl.contains("kończą tę próbę") && paw.en.contains("end this attempt"),
                      "the shared stop sentence is missing from paw-target")
    }

    /// The flat target is a new gear id, so an owner in either language has to be able
    /// to read what to bring.
    func testFlatTargetGearResolvesInBothLanguages() throws {
        XCTAssertTrue(Set(GearId.allCases.map(\.rawValue)).contains("flat-target"))
        XCTAssertEqual(StringsTable.string("gear.flat-target", language: "pl"), "Płaski cel")
        XCTAssertEqual(StringsTable.string("gear.flat-target", language: "en"), "Flat target")
        XCTAssertTrue(entry("paw-target").gear.contains(.flatTarget))
        XCTAssertTrue(entry("tidy-toys").gear.contains(.box), "the tidy chain needs the box")
        XCTAssertFalse(entry("spin").gear.contains(.flatTarget), "spin needs nothing but food")
    }
}
