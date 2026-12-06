import XCTest
@testable import Pettrainer

/// Structural parity checks for the ported illustration layer. Screenshots
/// verify pixels at task 8.2; these guard the parts that are data.
final class IllustrationContractTests: XCTestCase {

    /// Shipped content: the batch-two diagrams are pinned to the rungs the app
    /// actually bundles, not to a hand-copied rung table.
    private static let content = try! ContentLoader.load(bundle: .main)

    func testEveryMotionHasMarksAndArrowsWithinVocabulary() {
        // Coverage baseline: 22 motions through batch one, six through batch two,
        // and twelve from batch three: four spin arcs, three weave routes, the empty
        // box, the toy shapes and two paw shapes; five controlled encounter routes.
        XCTAssertEqual(StepMotion.allCases.count, 52, "the motion vocabulary grew")
        XCTAssertEqual(StepDiagramMarks.marks.count, 52, "MARKS lost or gained an entry")
        XCTAssertTrue(StepDiagramMarks.completeCoverage,
                      "MARKS lost a motion during the port")
        // Arrow sets must name real motions that actually have curves.
        for motion in StepDiagramMarks.lureArrows {
            XCTAssertNotNil(StepDiagramMarks.marks[motion]?.curve)
        }
        for motion in StepDiagramMarks.foodDots {
            XCTAssertNotNil(StepDiagramMarks.marks[motion]?.from)
        }
    }

    func testMarkStringsParseWithTheSVGParser() {
        // Every curve/head literal must parse without trapping.
        for marks in StepDiagramMarks.marks.values {
            if let curve = marks.curve { _ = SVGPathParser.path(curve) }
            if let head = marks.head { _ = SVGPathParser.path(head) }
        }
    }

    func testLureStageBoundariesMatchTheJSTable() {
        XCTAssertEqual(LureStages.stage(exerciseId: "sit", stepOrdinal: 5), .lure)
        XCTAssertEqual(LureStages.stage(exerciseId: "sit", stepOrdinal: 6), .emptyHand)
        XCTAssertEqual(LureStages.stage(exerciseId: "sit", stepOrdinal: 8), .emptyHand)
        XCTAssertEqual(LureStages.stage(exerciseId: "sit", stepOrdinal: 9), .verbal)
        XCTAssertEqual(LureStages.stage(exerciseId: "look", stepOrdinal: 2), .lure)
        XCTAssertEqual(LureStages.stage(exerciseId: "look", stepOrdinal: 3), .emptyHand)
        XCTAssertEqual(LureStages.stage(exerciseId: "look", stepOrdinal: 4), .verbal)
        // Exercises without a fade never leave the lure stage.
        XCTAssertEqual(LureStages.stage(exerciseId: "come", stepOrdinal: 99), .lure)
        XCTAssertEqual(LureStages.stage(exerciseId: "leash", stepOrdinal: 1), .lure)
        // name/stay/wait: lureUntil 0 means empty-hand from step 1 up to handUntil 0 → verbal? JS: stepOrdinal(1) <= 0 false; <=0 false → verbal.
        XCTAssertEqual(LureStages.stage(exerciseId: "name", stepOrdinal: 1), .verbal)
    }

    func testMotionByExerciseMatchesBaseline() {
        XCTAssertEqual(MotionByExercise.values.count, 32)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "sit"), .up)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "handling"), .contact)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "leash"), .away)
        // The three floor/hand exercises: the id each JSON's early steps practise.
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "touch"), .noseTouch)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "u-turn"), .halfTurn)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "back-up"), .backUpStand)
        // Batch two: the basket and the support palm are what the JSON’s early
        // steps practise; the later rungs override them one by one.
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "muzzle"), .muzzleTarget)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "chin-rest"), .chinRest)
        // Batch three: the default is the first rung of each ladder, so an
        // un-overridden step draws a partial arc or a single passage.
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "spin"), .spinLeftPartial)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "weave"), .weavePass)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "tidy-toys"), .toyHold)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "paw-target"), .pawTarget)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "play-end"), .playEndHeld)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "stay-60"), .hold)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "recall-15m"), .recallRoute)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "side-switch"), .sideSwitchLR)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "loose-lead-50m"), .slackWalk)
        XCTAssertEqual(MotionByExercise.motion(forExerciseId: "muzzle-10s"), .muzzleTarget)
        XCTAssertNil(MotionByExercise.motion(forExerciseId: "ghost"))
    }

    func testProblemScenesCoverEveryCard() {
        // Every shipped welfare card renders a thumbnail in its row (6.6 rule);
        // the puppy-start cards joined the set, so the list is every id.
        let ids = ["bark-door", "bark-window", "jumping", "nipping", "stealing",
                   "bolting", "reactivity", "traffic", "noise", "alone",
                   "mounting", "bed", "overarousal", "fear-withdrawal"]
        for id in ids { XCTAssertTrue(ProblemScene.exists(id: id), "missing scene: \(id)") }
        XCTAssertFalse(ProblemScene.exists(id: "unknown"))
    }

    func testSVGParserHandlesTemplateBuiltPaths() {
        // CrossedTreat-style interpolation, e.g. "M 83 65 L 101 83". Parsing
        // without trapping is the assertion (SwiftUI Path has no useful
        // description); malformed input would trap the parser.
        let x = 92.0, y = 74.0
        _ = SVGPathParser.path("M \(x - 9) \(y - 9) L \(x + 9) \(y + 9)")
    }

    // MARK: Audit 4 — the stage cue decision the view actually consumes

    /// Every stage-faded food marker, at every stage. The old `switch` applied
    /// its `where stage == .lure` guard to `.toss` only, so six of the then-seven
    /// motions kept a filled treat through the empty-hand stage and contradicted
    /// the copy on screen. The decision under test is the one
    /// `StepDiagramView` hands to the canvas, not a second copy of the rule.
    /// The half turn joined the set: its dot is food guidance even though its
    /// arc is the dog's route.
    func testEveryFoodDotMotionFollowsTheFilledHollowAbsentRule() {
        // Batch two adds two food markers (the treat at the basket opening and the
        // treat the chin ladder lowers onto the palm); batch three adds the four
        // spin arcs and three weave routes, where the dot is the guiding treat
        // while the drawn path is the dog’s own route and survives the fade.
        XCTAssertEqual(StepDiagramMarks.foodDots,
                       [.up, .down, .draw, .away, .leg, .swap, .toss, .halfTurn,
                        .muzzleApproach, .chinRest, .spinLeftPartial, .spinRightPartial,
                         .spinLeft, .spinRight, .weavePass, .weaveAround, .weaveEight,
                         .sideSwitchLR, .sideSwitchRL],
                       "the food-marker vocabulary changed")
        for motion in StepDiagramMarks.foodDots {
            XCTAssertEqual(StepDiagramMarks.dotPaint(motion, stage: .lure), .treat,
                           "\(motion) at lure must show the treat in the hand")
            XCTAssertEqual(StepDiagramMarks.dotPaint(motion, stage: .emptyHand), .hollow,
                           "\(motion) at empty-hand must show the faded ring, not a treat")
            XCTAssertEqual(StepDiagramMarks.dotPaint(motion, stage: .verbal), .none,
                           "\(motion) at verbal must draw no food marker at all")
        }
    }

    /// Objects and hands are not food: they never fade and never get recoloured
    /// as treats by the stage correction.
    func testObjectMotionsKeepTheirOwnMeaningAtEveryStage() {
        for stage in [DiagramStage.lure, .emptyHand, .verbal] {
            XCTAssertEqual(StepDiagramMarks.dotPaint(.contact, stage: stage), .hand,
                           "the contact dot is the hand that lands, at every stage")
            XCTAssertEqual(StepDiagramMarks.dotPaint(.bowl, stage: stage), .bowl,
                           "the bowl is the object the step is about, at every stage")
        }
        // Motions that draw a dedicated mark own it: the generic dot stays off.
        for motion in [StepMotion.refuse, .deny, .face, .collar, .hold, .door,
                       .touchPaw, .lift, .return] {
            for stage in [DiagramStage.lure, .emptyHand, .verbal] {
                XCTAssertEqual(StepDiagramMarks.dotPaint(motion, stage: stage), .none,
                               "\(motion) at \(stage) must not paint a generic food dot")
            }
        }
    }

    /// Pure lure arrows describe food guidance and fade with it; dog routes
    /// describe travel and survive, or the verbal-stage picture would lose the
    /// movement the step is about.
    func testLureArrowsFadeWhileDogRoutesAndObjectPathsSurvive() {
        for motion in StepDiagramMarks.lureArrows {
            XCTAssertTrue(StepDiagramMarks.showsArrow(motion, stage: .lure))
            XCTAssertTrue(StepDiagramMarks.showsArrow(motion, stage: .emptyHand))
            XCTAssertFalse(StepDiagramMarks.showsArrow(motion, stage: .verbal),
                           "\(motion) is a lure arrow: at verbal it must be gone")
        }
        for motion in [StepMotion.away, .return, .contact, .bowl, .collar, .door] {
            XCTAssertTrue(StepDiagramMarks.showsArrow(motion, stage: .verbal),
                          "\(motion) draws a route or an object path, which outlives the lure")
        }
        for motion in StepMotion.allCases
        where StepDiagramMarks.marks[motion]?.curve == nil {
            XCTAssertFalse(StepDiagramMarks.showsArrow(motion, stage: .lure),
                           "\(motion) has no curve to draw")
        }
    }

    /// The voice arcs: an explicit step cue wins, a verbal stage implies it,
    /// and nothing before that invents that the owner spoke.
    func testSoundCueHonoursExplicitStepsAndImpliesVoiceOnlyAtVerbal() {
        XCTAssertTrue(StepDiagramMarks.spoke(sound: true, stage: .lure))
        XCTAssertTrue(StepDiagramMarks.spoke(sound: true, stage: .emptyHand))
        XCTAssertFalse(StepDiagramMarks.spoke(sound: false, stage: .verbal),
                       "a step that says the voice is not part of it stays silent")
        XCTAssertTrue(StepDiagramMarks.spoke(sound: nil, stage: .verbal))
        XCTAssertFalse(StepDiagramMarks.spoke(sound: nil, stage: .lure))
        XCTAssertFalse(StepDiagramMarks.spoke(sound: nil, stage: .emptyHand))
    }

    /// The published lure ladder and the drawing decision, joined: what the
    /// `sit` ladder says about food presence is what the view paints, step by
    /// step, with the exercise boundary table untouched.
    func testSitLadderFadesTheTreatAtItsPublishedBoundaries() throws {
        let stepCount = try XCTUnwrap(MotionByExercise.motion(forExerciseId: "sit"))
        XCTAssertEqual(stepCount, .up, "`sit` practises the up lure")
        for ordinal in 1...10 {
            let stage = LureStages.stage(exerciseId: "sit", stepOrdinal: ordinal)
            let expected: StepDiagramMarks.DotPaint = switch stage {
            case .lure: .treat
            case .emptyHand: .hollow
            case .verbal: .none
            }
            XCTAssertEqual(StepDiagramMarks.dotPaint(.up, stage: stage), expected,
                           "sit step \(ordinal) (\(stage)) disagrees with the copy")
        }
        // The steps that still lure are exactly 1–5 (lureUntil 5).
        for ordinal in [1, 5] {
            XCTAssertEqual(LureStages.stage(exerciseId: "sit", stepOrdinal: ordinal), .lure)
        }
        for ordinal in [6, 8] {
            XCTAssertEqual(StepDiagramMarks.dotPaint(.up, stage: LureStages.stage(
                exerciseId: "sit", stepOrdinal: ordinal)), .hollow,
                "sit step \(ordinal) is empty-hand: a hollow ring, never a treat")
        }
        for ordinal in [9, 10] {
            XCTAssertEqual(StepDiagramMarks.dotPaint(.up, stage: LureStages.stage(
                exerciseId: "sit", stepOrdinal: ordinal)), .none,
                "sit step \(ordinal) is verbal: no food marker")
        }
    }

    // MARK: Audit 5 — touch, u-turn and back-up join the vocabulary

    /// A palm target is a hand: it stays accent-coloured through the verbal
    /// stage, because the owner keeps holding the hand out. Backing up paints no
    /// dot at all — the mat, not food, is what the dog is asked to find.
    func testNewMotionsNeverGetPaintedAsFood() {
        for stage in [DiagramStage.lure, .emptyHand, .verbal] {
            XCTAssertEqual(StepDiagramMarks.dotPaint(.noseTouch, stage: stage), .hand,
                           "the palm is a hand at every stage, never a treat")
            XCTAssertEqual(StepDiagramMarks.dotPaint(.backUpStand, stage: stage), .none,
                           "standing on the mat has no food marker to fade")
            XCTAssertEqual(StepDiagramMarks.dotPaint(.backUp, stage: stage), .none,
                           "the steps backwards are lured by the mat, not by food")
        }
    }

    /// Which set each new motion belongs to — membership is what the fade rules
    /// read, so a wrong entry here silently changes what disappears on screen.
    func testNewMotionsSitInTheRightMarkSets() {
        XCTAssertTrue(StepDiagramMarks.objectDots.contains(.noseTouch))
        XCTAssertFalse(StepDiagramMarks.foodDots.contains(.noseTouch),
                       "a hand target must never fade with the lure stage")
        XCTAssertTrue(StepDiagramMarks.foodDots.contains(.halfTurn))
        // The basket opening dot and the chin guide are food; the basket, its
        // straps and the support palm are permanent objects, so they sit in no
        // dot set and can never fade as food.
        XCTAssertTrue(StepDiagramMarks.foodDots.contains(.muzzleApproach))
        XCTAssertTrue(StepDiagramMarks.foodDots.contains(.chinRest))
        XCTAssertTrue(StepDiagramMarks.lureArrows.contains(.chinRest),
                      "the chin route is the treat’s path: it fades with the food")
        for motion in [StepMotion.muzzleTarget, .muzzleStrap, .muzzleFastened, .muzzleWalk] {
            XCTAssertFalse(StepDiagramMarks.foodDots.contains(motion),
                           "\(motion) never shows food on screen")
            XCTAssertFalse(StepDiagramMarks.objectDots.contains(motion))
            XCTAssertFalse(StepDiagramMarks.lureArrows.contains(motion),
                           "\(motion) has no lure path to fade")
            XCTAssertEqual(StepDiagramMarks.dotPaint(motion, stage: .lure), .none)
            XCTAssertEqual(StepDiagramMarks.dotPaint(motion, stage: .verbal), .none)
        }
        XCTAssertFalse(StepDiagramMarks.lureArrows.contains(.halfTurn),
                       "the arc is the dog's route: it must survive the verbal stage")
        for motion in [StepMotion.backUpStand, .backUp] {
            XCTAssertFalse(StepDiagramMarks.foodDots.contains(motion))
            XCTAssertFalse(StepDiagramMarks.objectDots.contains(motion))
            XCTAssertFalse(StepDiagramMarks.lureArrows.contains(motion),
                           "\(motion) is not food, so it cannot fade with food")
        }
    }

    /// The `u-turn` ladder fades its food at the published boundary while the
    /// two exercises with no food dot stay food-led forever: `stage` only ever
    /// matters for what the fade rules read, and neither has anything to fade.
    func testUTurnFadesItsFoodWhileTouchAndBackUpStayUnladdered() {
        XCTAssertEqual(LureStages.stage(exerciseId: "u-turn", stepOrdinal: 2), .lure)
        XCTAssertEqual(LureStages.stage(exerciseId: "u-turn", stepOrdinal: 3), .emptyHand)
        XCTAssertEqual(LureStages.stage(exerciseId: "u-turn", stepOrdinal: 4), .emptyHand)
        XCTAssertEqual(LureStages.stage(exerciseId: "u-turn", stepOrdinal: 5), .verbal)
        // The dot at those steps: treat, then hollow, then gone.
        XCTAssertEqual(StepDiagramMarks.dotPaint(.halfTurn, stage: .lure), .treat)
        XCTAssertEqual(StepDiagramMarks.dotPaint(.halfTurn, stage: .emptyHand), .hollow)
        XCTAssertEqual(StepDiagramMarks.dotPaint(.halfTurn, stage: .verbal), .none)
        // And the route arrow outlives the food it once described.
        XCTAssertTrue(StepDiagramMarks.showsArrow(.halfTurn, stage: .verbal))
        // touch's only dot is a hand, back-up has no dot: no ladder registered.
        XCTAssertEqual(LureStages.stage(exerciseId: "touch", stepOrdinal: 99), .lure)
        XCTAssertEqual(LureStages.stage(exerciseId: "back-up", stepOrdinal: 99), .lure)
    }

    /// The floor mat is drawn by its own rule, so only the two backing-up shapes
    /// ask for it; the others would gain a target the copy never mentions. The
    /// dot placement follows the same logic: a mat exercise has no dot, a hand
    /// target and a turn do.
    func testFloorTargetIsADrawingDecisionOnlyForBackingUp() {
        for motion in [StepMotion.backUpStand, .backUp] {
            XCTAssertTrue(StepDiagramMarks.drawsFloorTarget(motion),
                          "\(motion) practises on the mat")
        }
        for motion in [StepMotion.noseTouch, .halfTurn, .toss, .contact] {
            XCTAssertFalse(StepDiagramMarks.drawsFloorTarget(motion),
                           "\(motion) has no flat floor target to draw")
        }
        XCTAssertNil(StepDiagramMarks.marks[.backUpStand]?.from)
        XCTAssertNil(StepDiagramMarks.marks[.backUp]?.from)
        XCTAssertNotNil(StepDiagramMarks.marks[.halfTurn]?.from)
        XCTAssertNotNil(StepDiagramMarks.marks[.noseTouch]?.from)
    }

    // MARK: Batch two — the basket muzzle and the chin rest (§8 visual contract)

    /// A permanent mark is not a dot: basket, straps and support palm are drawn by
    /// their own predicates, so they never join the set the view paints. The only
    /// members that may join are marks the copy never removes from the screen —
    /// the two pointing hands of the trick ladders, each on a rung whose criterion
    /// still contains the gesture.
    func testNoNewMotionJoinsTheObjectDotSet() {
        XCTAssertEqual(StepDiagramMarks.objectDots,
                       [.contact, .bowl, .noseTouch, .toyToBoxPoint, .pawTargetPointed],
                       "only permanent hand or object marks may join the dot set")
    }

    /// From rung 4 the copy stops preloading the basket, so no rung at or after it
    /// may place or paint a food dot: the five muzzle shapes carry no `from`
    /// position at all, and the only baited rung stays rung 3.
    func testNoMuzzleDotsFromRungFourOnward() throws {
        let muzzle = try XCTUnwrap(Self.content.exercise(id: "muzzle"))
        for step in muzzle.steps where step.ordinal >= 4 {
            let motion = try XCTUnwrap(step.motion ?? MotionByExercise.motion(forExerciseId: "muzzle"))
            let stage = LureStages.stage(exerciseId: "muzzle", stepOrdinal: step.ordinal)
            XCTAssertNil(StepDiagramMarks.marks[motion]?.from,
                         "rung \(step.ordinal) must not even have a dot position")
            XCTAssertEqual(StepDiagramMarks.dotPaint(motion, stage: stage), .none,
                           "rung \(step.ordinal) must paint no food inside the basket")
        }
        // Rung 2 meets a floor basket with treats scattered around it: not one lure.
        XCTAssertEqual(muzzle.steps[1].motion, .muzzleTarget)
        // Rung 3 is the single baited rung, and it is baited at the opening.
        XCTAssertEqual(muzzle.steps[2].motion, .muzzleApproach)
        XCTAssertEqual(
            StepDiagramMarks.dotPaint(.muzzleApproach,
                                      stage: LureStages.stage(exerciseId: "muzzle", stepOrdinal: 3)),
            .treat, "rung 3 still places a treat at the opening")
        XCTAssertFalse(StepDiagramMarks.showsArrow(.muzzleApproach, stage: .lure),
                       "the basket never moves toward the dog, so a lure path would lie")
    }

    func testMuzzleWalkShowsForwardDogTravelNotBackingUp() {
        let marks = StepDiagramMarks.marks[.muzzleWalk]
        XCTAssertEqual(marks?.curve, "M 46 74 L 78 74",
                       "the right-facing dog follows the handler forward")
        XCTAssertEqual(marks?.head, "M 86 74 L 76 69 L 76 79 Z",
                       "the arrowhead must point right, not behind the dog")
        XCTAssertTrue(StepDiagramMarks.showsArrow(.muzzleWalk, stage: .verbal))
    }

    /// The basket and the palm belong to the tool and the hand, not to the food:
    /// every stage the published ladders can reach still asks for both marks, and
    /// each one is claimed by exactly the exercises whose copy keeps it.
    func testBasketAndSupportPalmSurviveEveryStage() {
        let stages = [DiagramStage.lure, .emptyHand, .verbal]
        let basketMotions: [StepMotion] = [.muzzleTarget, .muzzleApproach, .muzzleStrap,
                                           .muzzleFastened, .muzzleWalk]
        for motion in basketMotions {
            for stage in stages {
                XCTAssertTrue(StepDiagramMarks.drawsMuzzle(motion),
                              "rung stage \(stage) may not hide the basket the copy keeps")
            }
            XCTAssertFalse(StepDiagramMarks.lureArrows.contains(motion),
                           "\(motion) has no lure path that could fade the tool away")
        }
        for motion in StepMotion.allCases where !basketMotions.contains(motion) {
            XCTAssertFalse(StepDiagramMarks.drawsMuzzle(motion),
                           "\(motion) has no basket in its copy")
        }
        for motion in StepMotion.allCases where motion != .chinRest {
            XCTAssertFalse(StepDiagramMarks.drawsSupportPalm(motion),
                           "only the chin ladder presents a support palm")
        }
        for stage in stages {
            XCTAssertTrue(StepDiagramMarks.drawsSupportPalm(.chinRest),
                          "rung stage \(stage) may not hide the palm the dog rests on")
        }
    }

    /// The chin ladder's dot, rung by rung as the shipped copy runs: the treat in
    /// the guiding hand, then the same position hollow, then nothing at all.
    func testChinRestPaintsTreatThenHollowThenNoDot() throws {
        let chin = try XCTUnwrap(Self.content.exercise(id: "chin-rest"))
        let expected: [StepDiagramMarks.DotPaint] = [.treat, .hollow, .none, .none, .none, .none]
        XCTAssertEqual(chin.steps.count, expected.count)
        for step in chin.steps {
            let motion = try XCTUnwrap(step.motion ?? MotionByExercise.motion(forExerciseId: "chin-rest"))
            let stage = LureStages.stage(exerciseId: "chin-rest", stepOrdinal: step.ordinal)
            XCTAssertEqual(StepDiagramMarks.dotPaint(motion, stage: stage), expected[step.ordinal - 1],
                           "chin-rest rung \(step.ordinal) (\(stage)) disagrees with the copy")
        }
    }

    /// The downward route belongs to the guiding hand: rungs 1–2 still move it,
    /// and rungs 3–6 remove that hand's movement, so no dashed route may remain.
    func testChinRestRungsThreeThroughSixDrawNoGuideRoute() throws {
        let chin = try XCTUnwrap(Self.content.exercise(id: "chin-rest"))
        for step in chin.steps {
            let motion = try XCTUnwrap(step.motion ?? MotionByExercise.motion(forExerciseId: "chin-rest"))
            let stage = LureStages.stage(exerciseId: "chin-rest", stepOrdinal: step.ordinal)
            if step.ordinal <= 2 {
                XCTAssertTrue(StepDiagramMarks.showsArrow(motion, stage: stage),
                              "rung \(step.ordinal) still traces the guide into the palm")
            } else {
                XCTAssertFalse(StepDiagramMarks.showsArrow(motion, stage: stage),
                               "rung \(step.ordinal) has no moving hand to trace")
            }
        }
        // Voice stays exactly where the copy puts it: rungs 5–6 only.
        XCTAssertEqual(chin.steps.map { StepDiagramMarks.spoke(sound: $0.sound, stage: LureStages.stage(
            exerciseId: "chin-rest", stepOrdinal: $0.ordinal)) }, [false, false, false, false, true, true],
                       "the cue arrives at rung 5, and rungs 3–4 say nothing")
    }

    func testZurichSkillGapMarksKeepObjectsAndDogRoutesHonest() {
        let stages: [DiagramStage] = [.lure, .emptyHand, .verbal]
        for stage in stages {
            for motion in [StepMotion.playEndHeld, .playEndSetAside, .recallRoute, .slackWalk] {
                XCTAssertEqual(StepDiagramMarks.dotPaint(motion, stage: stage), .none,
                               "\(motion) has no food lure or false hand marker")
            }
            XCTAssertTrue(StepDiagramMarks.drawsHeldPlayToy(.playEndHeld))
            XCTAssertFalse(StepDiagramMarks.drawsSetAsidePlayToy(.playEndHeld))
            XCTAssertTrue(StepDiagramMarks.drawsSetAsidePlayToy(.playEndSetAside))
            XCTAssertFalse(StepDiagramMarks.drawsHeldPlayToy(.playEndSetAside))
            XCTAssertTrue(StepDiagramMarks.drawsSlackLead(.slackWalk))
            XCTAssertTrue(StepDiagramMarks.showsArrow(.recallRoute, stage: stage),
                          "the dog returns, never pulled by the long line")
            XCTAssertTrue(StepDiagramMarks.showsArrow(.slackWalk, stage: stage))
            XCTAssertFalse(StepDiagramMarks.lureArrows.contains(.recallRoute))
            XCTAssertFalse(StepDiagramMarks.lureArrows.contains(.slackWalk))
        }
        XCTAssertEqual(StepDiagramMarks.dotPaint(.sideSwitchLR, stage: .lure), .treat)
        XCTAssertEqual(StepDiagramMarks.dotPaint(.sideSwitchRL, stage: .emptyHand), .hollow)
        XCTAssertTrue(StepDiagramMarks.showsArrow(.sideSwitchLR, stage: .emptyHand))
        XCTAssertTrue(StepDiagramMarks.showsArrow(.sideSwitchRL, stage: .emptyHand))
        XCTAssertFalse(StepDiagramMarks.lureArrows.contains(.sideSwitchLR))
        XCTAssertFalse(StepDiagramMarks.lureArrows.contains(.sideSwitchRL))
        XCTAssertNotEqual(StepDiagramMarks.marks[.sideSwitchLR]?.curve,
                          StepDiagramMarks.marks[.sideSwitchRL]?.curve,
                          "left/right paths cannot be the same arrow")
    }

    func testEncounterDiagramsKeepTheDogWithItsHandlerAndSeparateHelpers() {
        for motion in [StepMotion.passPerson, .passSeatedDog, .passJogger,
                       .greetingCalm, .passMovingGroup] {
            XCTAssertTrue(StepDiagramMarks.drawsEncounterHelpers(motion))
            XCTAssertTrue(StepDiagramMarks.drawsHandlerBesideDog(motion))
        }
        XCTAssertFalse(StepDiagramMarks.drawsEncounterHelpers(.slackWalk))
    }
}
