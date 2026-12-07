import XCTest
@testable import Pettrainer

/// Source-reviewed Zurich skill gaps. These are ordinary exercises, not
/// government certification or a second verdict implementation.
final class ZurichSkillContentTests: XCTestCase {
    private static let content = try! ContentLoader.load(bundle: .main)
    private let ids = ["play-end", "stay-60", "recall-15m", "side-switch",
                       "loose-lead-50m", "muzzle-10s"]
    private let encounterIds = ["pass-person", "pass-seated-dog", "pass-jogger",
                                "greeting-calm", "pass-moving-group"]

    func testSixAdditiveLaddersAndAdvisoryPrerequisites() throws {
        XCTAssertEqual(ids.compactMap(Self.content.exercise(id:)).count, ids.count)
        for (index, id) in ids.enumerated() {
            let entry = try XCTUnwrap(Self.content.exercise(id: id))
            XCTAssertEqual(entry.sortOrder, 21 + index)
            XCTAssertEqual(entry.steps.map(\.ordinal), Array(1...entry.steps.count))
            XCTAssertNotNil(entry.safety)
            XCTAssertFalse(Self.content.mistakes(for: id).isEmpty)
            for required in entry.requires {
                XCTAssertNotNil(Self.content.exercise(id: required), "broken advisory link \(id)")
            }
        }
    }

    func testOfficialEndpointsRemainDistinctFromPreparatoryRungs() throws {
        let stay = try XCTUnwrap(Self.content.exercise(id: "stay-60"))
        XCTAssertEqual(stay.steps.count, 5)
        XCTAssertTrue(stay.steps.last!.pl.criterion.contains("60 sekund"))
        XCTAssertTrue(stay.steps.last!.en.criterion.contains("60 seconds"))
        XCTAssertTrue(stay.steps.last!.pl.criterion.contains("swobodnie wybranej"))
        XCTAssertTrue(stay.steps.last!.en.criterion.contains("freely chosen"))

        let recall = try XCTUnwrap(Self.content.exercise(id: "recall-15m"))
        XCTAssertTrue(recall.steps.last!.pl.criterion.contains("15 metrów"))
        XCTAssertTrue(recall.steps.last!.en.criterion.contains("15 metres"))
        XCTAssertTrue(recall.steps.last!.pl.criterion.contains("niewielkim rozproszeniu"))
        XCTAssertTrue(recall.steps.last!.en.criterion.contains("low distraction"))
        XCTAssertTrue(recall.steps.last!.pl.criterion.contains("pozostaje"))
        XCTAssertTrue(recall.steps.last!.en.criterion.contains("remains"))

        let leash = try XCTUnwrap(Self.content.exercise(id: "loose-lead-50m"))
        XCTAssertTrue(leash.steps.last!.pl.criterion.contains("50 metrów"))
        XCTAssertTrue(leash.steps.last!.en.criterion.contains("50 metres"))
        for step in leash.steps {
            XCTAssertTrue(step.pl.criterion.contains("ciągłe"), "not a continuous route")
            XCTAssertTrue(step.en.criterion.contains("continuous"))
        }

        let muzzle = try XCTUnwrap(Self.content.exercise(id: "muzzle-10s"))
        XCTAssertTrue(muzzle.steps.last!.pl.criterion.contains("10 sekund"))
        XCTAssertTrue(muzzle.steps.last!.en.criterion.contains("10 seconds"))
        XCTAssertTrue(muzzle.steps.allSatisfy { $0.motion == .muzzleTarget && $0.sound == false })
        let muzzleSafety = try XCTUnwrap(muzzle.safety)
        XCTAssertTrue(muzzleSafety.pl.contains("nie zapinaj pasków"),
                      "fastening must be explicitly prohibited, not inferred from silence")
        XCTAssertTrue(muzzleSafety.en.contains("never push it in, hold the head or fasten the straps"))
    }

    func testWholeExerciseOverviewAndCompactSafetyAreBilingualAndBounded() throws {
        for id in ids + encounterIds {
            let entry = try XCTUnwrap(Self.content.exercise(id: id))
            let overview = entry.names
            let summary = try XCTUnwrap(entry.safetySummary, "\(id) must have a visible concise summary")
            let fullSafety = try XCTUnwrap(entry.safety, "\(id) must preserve full details")

            XCTAssertFalse(overview.pl.description.isEmpty, "\(id) PL overview")
            XCTAssertFalse(overview.en.description.isEmpty, "\(id) EN overview")
            XCTAssertLessThanOrEqual(overview.pl.description.count, 240, "\(id) PL overview too long")
            XCTAssertLessThanOrEqual(overview.en.description.count, 240, "\(id) EN overview too long")
            XCTAssertLessThanOrEqual(summary.pl.count, 240, "\(id) PL safety summary too long")
            XCTAssertLessThanOrEqual(summary.en.count, 240, "\(id) EN safety summary too long")
            XCTAssertGreaterThan(fullSafety.pl.count, summary.pl.count, "\(id) PL full text must remain available")
            XCTAssertGreaterThan(fullSafety.en.count, summary.en.count, "\(id) EN full text must remain available")
            let stopPL = summary.pl.lowercased()
            let stopEN = summary.en.lowercased()
            XCTAssertTrue(["przerwij", "zatrzymaj", "zakończ", "stop"].contains {
                stopPL.contains($0)
            }, "\(id) PL immediate stop")
            XCTAssertTrue(stopEN.contains("stop") || stopEN.contains("end"),
                          "\(id) EN immediate stop")
            XCTAssertTrue(summary.pl.lowercased().contains("weterynarz"), "\(id) PL vet route")
            XCTAssertTrue(summary.en.lowercased().contains("weterynarz")
                || summary.en.lowercased().contains("veterinarian"), "\(id) EN vet route")
            XCTAssertTrue(summary.pl.lowercased().contains("behawiorysta"), "\(id) PL professional route")
            XCTAssertTrue(summary.en.lowercased().contains("behaviour professional"),
                          "\(id) EN professional route")
        }

        let stay = try XCTUnwrap(Self.content.exercise(id: "stay-60")?.safetySummary)
        XCTAssertTrue(stay.pl.contains("sztywność: najpierw weterynarz"))
        XCTAssertTrue(stay.en.contains("stiffness: veterinarian first"))
        XCTAssertTrue(try XCTUnwrap(Self.content.exercise(id: "pass-seated-dog")?.safetySummary)
            .pl.contains("warczy"))
        XCTAssertTrue(try XCTUnwrap(Self.content.exercise(id: "pass-seated-dog")?.safetySummary)
            .en.contains("growls"))
        XCTAssertTrue(try XCTUnwrap(Self.content.exercise(id: "greeting-calm")?.safetySummary)
            .pl.contains("niepokój"))
        XCTAssertTrue(try XCTUnwrap(Self.content.exercise(id: "greeting-calm")?.safetySummary)
            .en.contains("worry"))
        XCTAssertTrue(try XCTUnwrap(Self.content.exercise(id: "muzzle-10s")?.safetySummary)
            .pl.lowercased().contains("otarcie"))
        XCTAssertTrue(try XCTUnwrap(Self.content.exercise(id: "muzzle-10s")?.safetySummary)
            .en.lowercased().contains("chafing"))
        XCTAssertTrue(try XCTUnwrap(Self.content.exercise(id: "loose-lead-50m")?.safetySummary)
            .en.lowercased().contains("lameness"))

        let legacy = try XCTUnwrap(Self.content.exercise(id: "wait"))
        XCTAssertNil(legacy.safetySummary, "older exercise keeps full-warning fallback")
    }

    func testPlayAndSideSwitchVisualsMatchSpokenCuesAndFoodFade() throws {
        let play = try XCTUnwrap(Self.content.exercise(id: "play-end"))
        XCTAssertEqual(play.steps.map(\.motion), [
            .playEndHeld, .playEndHeld, .playEndSetAside, .playEndHeld, .playEndSetAside,
        ])
        XCTAssertEqual(play.steps.map { $0.sound ?? false }, [false, false, true, true, true])
        XCTAssertTrue(play.steps.last!.pl.criterion.contains("pierwszy sygnał"))
        XCTAssertTrue(play.steps.last!.en.criterion.contains("first end cue"))

        let side = try XCTUnwrap(Self.content.exercise(id: "side-switch"))
        XCTAssertEqual(side.steps.map(\.motion), [
            .sideSwitchLR, .sideSwitchRL, .sideSwitchLR, .sideSwitchRL,
            .sideSwitchLR, .sideSwitchRL,
        ])
        XCTAssertEqual(side.steps.map { $0.sound ?? false }, [false, false, false, false, true, true])
        for ordinal in 1...2 {
            XCTAssertEqual(LureStages.stage(exerciseId: side.id, stepOrdinal: ordinal), .lure)
        }
        for ordinal in 3...6 {
            XCTAssertEqual(LureStages.stage(exerciseId: side.id, stepOrdinal: ordinal), .emptyHand)
        }
        XCTAssertTrue(StepDiagramMarks.drawsStationaryLegs(.sideSwitchLR))
        XCTAssertTrue(StepDiagramMarks.drawsStationaryLegs(.sideSwitchRL))
    }

    func testWelfareAndTentativeCausesArePresentInBothLanguages() throws {
        for id in ids {
            let safety = try XCTUnwrap(Self.content.exercise(id: id)?.safety)
            XCTAssertTrue(safety.pl.contains("weterynari"), "\(id) PL vet referral")
            XCTAssertTrue(safety.en.contains("veterinarian"), "\(id) EN vet referral")
            XCTAssertTrue(safety.pl.contains("pięciu powtórzeń"), "\(id) PL stop rule")
            XCTAssertTrue(safety.en.contains("five repetitions"), "\(id) EN stop rule")
            for card in Self.content.mistakes(for: id) {
                XCTAssertTrue(["może", "być może", "bywa"].contains {
                    card.pl.why.lowercased().contains($0)
                }, "\(id) PL cause too categorical")
                XCTAssertTrue(["may", "might"].contains {
                    card.en.why.lowercased().contains($0)
                }, "\(id) EN cause too categorical")
            }
        }
    }

    func testFiveIndependentEncounterExercisesHaveSafeBilingualProgressions() throws {
        for (index, id) in encounterIds.enumerated() {
            let exercise = try XCTUnwrap(Self.content.exercise(id: id))
            XCTAssertEqual(exercise.sortOrder, 27 + index)
            XCTAssertEqual(exercise.steps.map(\.ordinal), Array(1...4))
            XCTAssertEqual(exercise.steps.map(\.motion).count, 4)
            XCTAssertFalse(Self.content.mistakes(for: id).isEmpty)
            let safety = try XCTUnwrap(exercise.safety)
            XCTAssertTrue(safety.pl.contains("szczekanie"), "\(id) PL reactivity stop")
            XCTAssertTrue(safety.en.contains("barking"), "\(id) EN reactivity stop")
            XCTAssertTrue(safety.pl.contains("weterynari"), "\(id) PL veterinary route")
            XCTAssertTrue(safety.en.contains("veterinarian"), "\(id) EN veterinary route")
            for step in exercise.steps {
                XCTAssertFalse(step.pl.criterion.isEmpty)
                XCTAssertFalse(step.en.criterion.isEmpty)
            }
            for card in Self.content.mistakes(for: id) {
                XCTAssertTrue(card.pl.why.lowercased().contains("może")
                    || card.pl.why.lowercased().contains("być może"))
                XCTAssertTrue(card.en.why.lowercased().contains("may")
                    || card.en.why.lowercased().contains("might"))
            }
        }

        let person = try XCTUnwrap(Self.content.exercise(id: "pass-person"))
        XCTAssertTrue(person.steps.last!.pl.criterion.contains("dalszej"))
        XCTAssertTrue(person.steps.last!.en.criterion.contains("far side"))
        let seated = try XCTUnwrap(Self.content.exercise(id: "pass-seated-dog"))
        XCTAssertTrue(seated.steps.last!.pl.criterion.contains("siedzącym"))
        XCTAssertTrue(seated.steps.last!.en.criterion.contains("seated"))
        let jogger = try XCTUnwrap(Self.content.exercise(id: "pass-jogger"))
        XCTAssertTrue(jogger.steps.last!.pl.criterion.contains("z przeciwka"))
        XCTAssertTrue(jogger.steps.last!.en.criterion.contains("oncoming"))
        let greeting = try XCTUnwrap(Self.content.exercise(id: "greeting-calm"))
        XCTAssertTrue(greeting.steps.last!.pl.criterion.contains("opiekun"))
        XCTAssertTrue(greeting.steps.last!.en.criterion.contains("handler"))
        let group = try XCTUnwrap(Self.content.exercise(id: "pass-moving-group"))
        XCTAssertTrue(group.steps.last!.pl.criterion.contains("najwyżej pięciu"))
        XCTAssertTrue(group.steps.last!.en.criterion.contains("at most five"))
        XCTAssertTrue(group.steps.last!.en.criterion.contains("open lane"))
    }
}
