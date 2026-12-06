import Foundation

/// Which dot or arrow each motion draws — a verbatim port of `MARKS` in
/// `src/ui/StepDiagram.tsx`. Coordinates live in the 100×100 glyph space; the
/// fade rules live in the sets below, not here.
enum StepDiagramMarks {
    struct MotionMarks {
        /// Where the dot (or ring) sits; the arrow leaves from there.
        var from: (Double, Double)? = nil
        /// Dashed travel path and its head, when the motion moves something.
        var curve: String? = nil
        var head: String? = nil
    }

    static let marks: [StepMotion: MotionMarks] = [
        .up: MotionMarks(from: (92, 30),
                         curve: "M 90 23 Q 86 12 76 9", head: "M 68 8 L 78 3 L 78 14 Z"),
        .down: MotionMarks(from: (94, 44),
                           curve: "M 95 51 Q 95 64 93 71", head: "M 91 80 L 86 71 L 97 72 Z"),
        // Down to the floor and then drawn toward the handler — the full down shape.
        .draw: MotionMarks(from: (94, 44),
                           curve: "M 95 51 Q 97 63 92 67", head: "M 96 74 L 87 70 L 93 63 Z"),
        .hold: MotionMarks(),
        // Recall and loose lead: the dog travels toward the hand held up in
        // front, so the arrow starts low at the chest and ends at the dot.
        // It is about the dog's route, not the hand, so it stays once the
        // food is gone.
        .away: MotionMarks(from: (94, 42),
                           curve: "M 58 62 Q 70 58 79 51", head: "M 87 48 L 78 43 L 80 54 Z"),
        // Loose lead paying spot: low, at the handler's leg — never out in
        // front, which would send the dog forward into the pulling.
        .leg: MotionMarks(from: (90, 66),
                          curve: "M 56 72 Q 68 70 78 68", head: "M 85 67 L 76 62 L 77 73 Z"),
        .refuse: MotionMarks(from: (92, 74)),
        .deny: MotionMarks(from: (92, 40)),
        // The better piece at the nose; the held item drops to the ground in
        // front, where the dog will find it again — trade, not confiscation.
        .swap: MotionMarks(from: (92, 30),
                           curve: "M 92 38 Q 92 52 91 62", head: "M 90 72 L 85 63 L 96 63 Z"),
        // A hand, not a treat: the contact dot is accent-coloured on purpose.
        .contact: MotionMarks(from: (50, 22),
                              curve: "M 50 29 L 50 36", head: "M 50 44 L 44 33 L 56 33 Z"),
        .touchPaw: MotionMarks(curve: "M 70 40 L 70 56", head: "M 70 66 L 64 56 L 76 56 Z"),
        .lift: MotionMarks(curve: "M 70 50 L 70 64", head: "M 70 44 L 65 52 L 75 52 Z"),
        .face: MotionMarks(from: (94, 46)),
        // Your steps out and back to the held dog: one shaft, heads both ways.
        .return: MotionMarks(curve: "M 68 66 L 90 66",
                             head: "M 62 66 L 70 61 L 70 71 Z M 96 66 L 88 61 L 88 71 Z"),
        .collar: MotionMarks(from: (72, 46),
                             curve: "M 92 32 Q 84 36 78 41", head: "M 76 45 L 84 42 L 80 33 Z"),
        .door: MotionMarks(curve: "M 64 48 Q 74 47 82 45", head: "M 89 44 L 80 40 L 80 49 Z"),
        .bowl: MotionMarks(from: (88, 70), curve: "M 95 44 L 95 60",
                           head: "M 95 38 L 90 46 L 100 46 Z M 95 66 L 90 58 L 100 58 Z"),
        .toss: MotionMarks(from: (85, 66),
                           curve: "M 48 34 Q 64 26 78 48", head: "M 83 58 L 73 55 L 79 44 Z"),
        // The palm target: a hand held still at muzzle height, so a dot and
        // nothing else — the dog closes the last centimetre, not the hand.
        .noseTouch: MotionMarks(from: (94, 40)),
        // Half turn around the handler: the arc is the dog's own route swinging
        // behind and coming up facing the new way, so the head points back to
        // the left, at the end of the turn.
        .halfTurn: MotionMarks(from: (92, 56),
                               curve: "M 92 58 Q 70 84 44 80 Q 30 78 20 72",
                               head: "M 15 69 L 24 69 L 18 77 Z"),
        // Backing up: the mat carries the step, so this one draws no dot and no
        // arrow — the dog stays planted with hind feet on the target.
        .backUpStand: MotionMarks(),
        // The steps themselves: the dog faces right, so backwards is toward
        // smaller x. No dot — nothing is lured, the dog is looking for the mat.
        .backUp: MotionMarks(curve: "M 44 70 L 20 70",
                             head: "M 12 70 L 22 65 L 22 75 Z"),
        // Muzzle ladder. The basket itself is drawn by drawsMuzzle, at the height the
        // copy puts it; these marks only say where food or travel belongs.
        // Shown or held still with nothing preloaded: the dog closes the gap.
        .muzzleTarget: MotionMarks(),
        // Rungs 2-3 only: a treat at the opening, no arrow — the basket never
        // moves toward the dog, so a lure path would be a lie.
        .muzzleApproach: MotionMarks(from: (90, 46)),
        // Basket worn, strap loose: the strap curve ends in mid-air. It is
        // never drawn closed and never drawn across the eyes.
        .muzzleStrap: MotionMarks(),
        .muzzleFastened: MotionMarks(),
        // The handler steps away; the right-facing dog follows forward at ground
        // level. The handler is not drawn, so the arrow must show the dog's
        // direction, never look like the dog is backing up.
        .muzzleWalk: MotionMarks(curve: "M 46 74 L 78 74",
                                 head: "M 86 74 L 76 69 L 76 79 Z"),
        // Chin ladder: the guiding hand starts at the nose and travels down to
        // the still support palm, so rung 2's empty hand keeps the same route.
        .chinRest: MotionMarks(from: (90, 50),
                               curve: "M 91 46 Q 94 55 88 59",
                               head: "M 86 67 L 81 58 L 92 58 Z"),
        // Spin: the arc is the dog’s own route, never a lure path. Left curls one way,
        // right mirrors it exactly, and the partial rungs visibly stop short.
        .spinLeftPartial: MotionMarks(from: (90, 34),
                                      curve: "M 88 30 Q 68 26 56 40",
                                      head: "M 51 47 L 49 36 L 59 40 Z"),
        .spinRightPartial: MotionMarks(from: (90, 34),
                                       curve: "M 88 34 Q 68 40 56 28",
                                       head: "M 50 23 L 60 25 L 53 34 Z"),
        .spinLeft: MotionMarks(from: (90, 34),
                               curve: "M 88 30 Q 64 24 50 40 Q 40 54 58 62 Q 78 68 88 52",
                               head: "M 92 44 L 91 56 L 82 49 Z"),
        .spinRight: MotionMarks(from: (90, 34),
                                curve: "M 88 34 Q 78 58 58 62 Q 40 62 44 46 Q 50 30 70 26",
                                head: "M 80 23 L 72 20 L 73 30 Z"),
        // Weave: the legs come from drawsStationaryLegs; these are the dog’s routes
        // through and around them, and each one ends where its own criterion ends.
        .weavePass: MotionMarks(from: (86, 44),
                                curve: "M 84 42 Q 62 46 40 58",
                                head: "M 33 63 L 38 52 L 45 60 Z"),
        .weaveAround: MotionMarks(from: (86, 44),
                                  curve: "M 84 42 Q 56 46 44 58 Q 38 70 54 72 Q 72 72 80 62",
                                  head: "M 84 53 L 85 65 L 74 61 Z"),
        .weaveEight: MotionMarks(from: (88, 42),
                                 curve: "M 86 40 Q 56 44 44 56 Q 38 68 54 70 Q 72 70 76 56 Q 80 42 64 36 Q 50 32 40 44",
                                 head: "M 35 53 L 33 41 L 44 45 Z"),
        // Tidy: the box and the toy are permanent objects. The arrow is the toy
        // falling in; the pointing hand belongs to the owner, never to food.
        // The settling rung is the box with nothing in the mouth and nothing moving:
        // no route, no dot. The toy returns to the drawing one rung later.
        .boxApproach: MotionMarks(),
        .toyHold: MotionMarks(),
        .toyToBox: MotionMarks(curve: "M 66 56 Q 56 60 46 64",
                               head: "M 38 68 L 44 58 L 50 66 Z"),
        .toyToBoxPoint: MotionMarks(from: (54, 50),
                                    curve: "M 66 56 Q 56 60 46 64",
                                    head: "M 38 68 L 44 58 L 50 66 Z"),
        // Paw: nothing is lured, so the plain rung draws no dot at all; the pointed
        // rung adds the owner’s hand, which the criterion never removes.
        .pawTarget: MotionMarks(),
        .pawTargetPointed: MotionMarks(from: (62, 62)),
        // Zurich gaps: the end-of-play toy is drawn by its own object rule;
        // recall/slack-lead/side-switch curves are dog routes, never food paths.
        .playEndHeld: MotionMarks(),
        .playEndSetAside: MotionMarks(),
        .recallRoute: MotionMarks(curve: "M 48 70 Q 68 64 78 53",
                                  head: "M 85 47 L 77 47 L 81 57 Z"),
        .sideSwitchLR: MotionMarks(from: (90, 42),
                                   curve: "M 24 63 Q 50 84 76 63",
                                   head: "M 83 58 L 75 58 L 78 68 Z"),
        .sideSwitchRL: MotionMarks(from: (90, 42),
                                   curve: "M 76 63 Q 50 84 24 63",
                                   head: "M 17 58 L 25 58 L 22 68 Z"),
        .slackWalk: MotionMarks(curve: "M 48 73 L 75 73",
                                head: "M 83 73 L 74 68 L 74 78 Z"),
        .passPerson: MotionMarks(curve: "M 42 83 L 72 83",
                                 head: "M 80 83 L 71 78 L 71 88 Z"),
        .passSeatedDog: MotionMarks(curve: "M 42 83 L 72 83",
                                    head: "M 80 83 L 71 78 L 71 88 Z"),
        .passJogger: MotionMarks(curve: "M 42 83 L 72 83",
                                 head: "M 80 83 L 71 78 L 71 88 Z"),
        .greetingCalm: MotionMarks(),
        .passMovingGroup: MotionMarks(curve: "M 42 83 L 72 83",
                                      head: "M 80 83 L 71 78 L 71 88 Z"),
    ]

    /// Motions whose dot is food: it fades with the lure stage.
    static let foodDots: Set<StepMotion> = [
        .up, .down, .draw, .away, .leg, .swap, .toss, .halfTurn, .muzzleApproach, .chinRest,
        .spinLeftPartial, .spinRightPartial, .spinLeft, .spinRight,
        .weavePass, .weaveAround, .weaveEight,
        .sideSwitchLR, .sideSwitchRL,
    ]
    /// Motions whose dot is something else — a hand, a bowl — always visible.
    /// The pointing hands of the last trick rungs: a gesture, never food, and it never
    /// fades, because the approved criterion still contains it.
    static let objectDots: Set<StepMotion> = [
        .contact, .bowl, .noseTouch, .toyToBoxPoint, .pawTargetPointed,
    ]
    /// Pure lure-path arrows: they fade with the food, or they would
    /// contradict the copy.
    static let lureArrows: Set<StepMotion> = [
        .up, .down, .draw, .swap, .toss, .leg, .chinRest,
    ]

    /// Motions that practise at a flat floor target: the mat must stay visible
    /// whatever the stage, because the copy never removes it.
    static func drawsFloorTarget(_ motion: StepMotion) -> Bool {
        [.backUpStand, .backUp].contains(motion)
    }

    /// The basket muzzle: a tool the copy never removes, so no stage fades it.
    static func drawsMuzzle(_ motion: StepMotion) -> Bool {
        [.muzzleTarget, .muzzleApproach, .muzzleStrap, .muzzleFastened, .muzzleWalk]
            .contains(motion)
    }

    /// Where the cage sits: on the floor for the rung where the dog first
    /// meets it lying there, at nose height wherever it is held or worn.
    static func muzzleBasketPosition(forPose pose: Pose) -> (outline: String, barA: String, barB: String) {
        pose == .sniff
            ? (outline: "M 74 70 L 96 70 L 92 81 L 78 81 Z",
               barA: "M 81 70 L 82 81", barB: "M 89 70 L 88 81")
            : (outline: "M 82 36 L 100 36 L 97 51 L 85 51 Z",
               barA: "M 88 36 L 89 51", barB: "M 94 36 L 93 51")
    }

    /// Only rungs 7+ mention straps, so only they may draw any.
    static func muzzleStrapsVisible(_ motion: StepMotion) -> Bool {
        [.muzzleStrap, .muzzleFastened, .muzzleWalk].contains(motion)
    }

    /// Strap state the rung actually reached: loose and open until rung 8.
    static func muzzleStrapsFastened(_ motion: StepMotion) -> Bool {
        [.muzzleFastened, .muzzleWalk].contains(motion)
    }

    /// The chin ladder's support palm: a held-open hand, permanent, never a
    /// grip, so it stays whatever the stage.
    static func drawsSupportPalm(_ motion: StepMotion) -> Bool {
        motion == .chinRest
    }

    /// Two planted legs: a weave is the dog moving around stationary legs, so the
    /// handler has to be in every drawing of it.
    static func drawsStationaryLegs(_ motion: StepMotion) -> Bool {
        [.weavePass, .weaveAround, .weaveEight, .sideSwitchLR, .sideSwitchRL].contains(motion)
    }

    static func drawsHeldPlayToy(_ motion: StepMotion) -> Bool { motion == .playEndHeld }
    static func drawsSetAsidePlayToy(_ motion: StepMotion) -> Bool { motion == .playEndSetAside }
    static func drawsSlackLead(_ motion: StepMotion) -> Bool { motion == .slackWalk }

    static func drawsEncounterHelpers(_ motion: StepMotion) -> Bool {
        [.passPerson, .passSeatedDog, .passJogger, .greetingCalm, .passMovingGroup]
            .contains(motion)
    }

    static func drawsHandlerBesideDog(_ motion: StepMotion) -> Bool {
        drawsEncounterHelpers(motion)
    }

    /// The low open box the tidy chain aims at. It appears on the settling rung,
    /// before there is any toy to carry, and stays for every later rung.
    static func drawsBox(_ motion: StepMotion) -> Bool {
        [.boxApproach, .toyToBox, .toyToBoxPoint].contains(motion)
    }

    /// The toy: in the mouth on the two holding rungs, on the floor from the first
    /// carrying rung on, and deliberately absent on the empty-box settling rung.
    static func drawsToy(_ motion: StepMotion) -> Bool {
        [.toyHold, .toyToBox, .toyToBoxPoint].contains(motion)
    }

    /// True only while the toy belongs in the mouth rather than on the floor.
    static func drawsHeldToy(_ motion: StepMotion) -> Bool { motion == .toyHold }

    /// The paw target: a wide, thin rectangle flat on the floor, never a platform.
    static func drawsPawTarget(_ motion: StepMotion) -> Bool {
        [.pawTarget, .pawTargetPointed].contains(motion)
    }

    /// Every motion must have an entry; a missing key is a port bug.
    static var completeCoverage: Bool { marks.count == StepMotion.allCases.count }

    /// How the `from` dot paints at a stage — the single decision the view
    /// makes per motion (audit 4). Kept here, next to the sets it reads, so
    /// `IllustrationContractTests` drives the real branch instead of a copy of
    /// it. Geometry, coordinates and mark membership are untouched: only the
    /// filled/hollow/absent choice lives here.
    enum DotPaint {
        /// The treat, still in the hand.
        case treat
        /// The same position with the food faded out.
        case hollow
        /// A hand — landing on the dog, or held still for the muzzle to find —
        /// never food, never faded.
        case hand
        /// The bowl — an object, always present.
        case bowl
        /// No dot: a verbal-stage food marker, or a motion whose marks are
        /// drawn by their own rule (the crossed treat, the ring, the collar).
        case none
    }

    static func dotPaint(_ motion: StepMotion, stage: DiagramStage) -> DotPaint {
        switch motion {
        case .contact: return .hand
        // The open palm a nose target meets: a hand held still, not food.
        case .noseTouch: return .hand
        // The owner’s pointing hand in the final trick rungs: a hand at every stage.
        case .toyToBoxPoint, .pawTargetPointed: return .hand
        case .bowl: return .bowl
        // Both backing-up shapes are mat work: no dot exists to paint, and the
        // floor target is drawn by its own rule, so nothing here may fade in
        // food.
        case .backUpStand, .backUp: return .none
        default:
            guard foodDots.contains(motion) else { return .none }
            switch stage {
            case .lure: return .treat
            case .emptyHand: return .hollow
            case .verbal: return .none
            }
        }
    }

    /// The dashed travel path of a motion. A pure lure arrow fades with the
    /// food it guided, or it would contradict the copy; a dog-route arrow
    /// (recall, loose lead, steps out and back) describes travel, not food, and
    /// survives every stage.
    static func showsArrow(_ motion: StepMotion, stage: DiagramStage) -> Bool {
        guard marks[motion]?.curve != nil else { return false }
        return !(lureArrows.contains(motion) && stage == .verbal)
    }

    /// Did the owner speak? An explicit cue on the step wins; a verbal stage
    /// implies the voice, because that is what the stage practises.
    static func spoke(sound: Bool?, stage: DiagramStage) -> Bool {
        sound ?? (stage == .verbal)
    }
}
