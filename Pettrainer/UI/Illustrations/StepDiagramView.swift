import SwiftUI

/// A still diagram of one step — port of `src/ui/StepDiagram.tsx`. The
/// vocabulary (and nothing else): a filled dot is the treat where it should be
/// held; a dashed arrow is a travel path; a hollow dot is the same position
/// with the food faded out; a sound arc means the owner spoke; an accent ring
/// or bars mean a hand or a held position; a door line and a bowl are the
/// objects a step is about. The dog faces right in every pose, so every mark
/// sits in front of the muzzle, above the back, or beside the paws.
///
/// Which version of the movement a step practises (`DiagramStage`) comes from
/// the lure-stage ladder; the food dot and lure arrows fade with it, while
/// object marks and dog-routes survive — the same rules as the JS original.
enum DiagramStage: String {
    case lure
    case emptyHand = "empty-hand"
    case verbal
}

/// Lure-stage boundaries per exercise (port of `lureStages.ts`). Exercises
/// missing here never fade a lure — recall, loose lead and handling are
/// food-led the whole way through.
enum LureStages {
    struct Boundary {
        let lureUntil: Int
        let handUntil: Int
    }

    static let boundaries: [String: Boundary] = [
        "sit": Boundary(lureUntil: 5, handUntil: 8),
        "down": Boundary(lureUntil: 3, handUntil: 5),
        "look": Boundary(lureUntil: 2, handUntil: 3),
        "mat": Boundary(lureUntil: 2, handUntil: 3),
        "leave": Boundary(lureUntil: 4, handUntil: 4),
        "name": Boundary(lureUntil: 0, handUntil: 0),
        "stay": Boundary(lureUntil: 0, handUntil: 0),
        "wait": Boundary(lureUntil: 0, handUntil: 0),
        // The half turn fades its food early: the arc is the dog's route, so it
        // keeps being drawn after the treat is gone.
        "u-turn": Boundary(lureUntil: 2, handUntil: 4),
        // The muzzle ladder stops drawing food at rung 4, where the copy stops
        // preloading the basket; rungs 4+ have no guiding hand either, so the
        // food fade and the guide fade meet at the same boundary.
        "muzzle": Boundary(lureUntil: 3, handUntil: 3),
        // Chin rung 1 is food-guided, rung 2 keeps the empty guiding hand, and
        // from rung 3 only the still support palm is offered.
        "chin-rest": Boundary(lureUntil: 1, handUntil: 2),
        // Spin keeps its food until the empty-hand rungs and its guide until the cue
        // takes over; the arc is the dog’s own route, so it keeps being drawn.
        "spin": Boundary(lureUntil: 4, handUntil: 8),
        // Weave keeps the route too, and its last rung still shows the small signal.
        "weave": Boundary(lureUntil: 4, handUntil: 6),
        "side-switch": Boundary(lureUntil: 2, handUntil: 6),
        // tidy-toys and paw-target are absent on purpose: neither ladder ever places
        // food as a guide, so there is nothing to fade.
    ]

    static func stage(exerciseId: String, stepOrdinal: Int) -> DiagramStage {
        guard let bounds = boundaries[exerciseId] else { return .lure }
        if stepOrdinal <= bounds.lureUntil { return .lure }
        if stepOrdinal <= bounds.handUntil { return .emptyHand }
        return .verbal
    }
}

/// The motion each exercise practises at its early steps; steps override it
/// (port of `MOTION_BY_EXERCISE`).
enum MotionByExercise {
    static let values: [String: StepMotion] = [
        "name": .hold, "sit": .up, "look": .up, "down": .down, "stay": .hold,
        "come": .away, "leave": .refuse, "drop": .swap, "wait": .hold,
        "leash": .away, "mat": .down, "handling": .contact,
        "touch": .noseTouch, "u-turn": .halfTurn, "back-up": .backUpStand,
        "muzzle": .muzzleTarget, "chin-rest": .chinRest,
        "spin": .spinLeftPartial, "weave": .weavePass, "tidy-toys": .toyHold,
        "paw-target": .pawTarget,
        "play-end": .playEndHeld, "stay-60": .hold, "recall-15m": .recallRoute,
        "side-switch": .sideSwitchLR, "loose-lead-50m": .slackWalk,
        "muzzle-10s": .muzzleTarget,
        "pass-person": .passPerson, "pass-seated-dog": .passSeatedDog,
        "pass-jogger": .passJogger, "greeting-calm": .greetingCalm,
        "pass-moving-group": .passMovingGroup,
    ]

    static func motion(forExerciseId id: String) -> StepMotion? { values[id] }
}

struct StepDiagramView: View {
    let pose: Pose
    let motion: StepMotion
    let stage: DiagramStage
    /// The owner's voice is part of this step. Verbal stages imply it.
    var sound: Bool? = nil
    var size: CGFloat = 132
    var color = SVGColor.ink
    var accent = SVGColor.accent

    var body: some View {
        let marks = StepDiagramMarks.marks[motion] ?? StepDiagramMarks.MotionMarks()
        // Every stage-dependent decision comes from `StepDiagramMarks`, so the
        // contract tests assert the same values the canvas receives.
        let paint = StepDiagramMarks.dotPaint(motion, stage: stage)
        let spoke = StepDiagramMarks.spoke(sound: sound, stage: stage)
        let showArrow = StepDiagramMarks.showsArrow(motion, stage: stage)
        let showDot = marks.from != nil && paint != .none

        GlyphCanvas(size: size) { context in
            if motion == .toss {
                // The mat: a toss always lands somewhere, and the target must
                // be visible even when the step is practised standing on it.
                context.fill(context.svg("M 12 76 L 92 76 L 92 83 L 12 83 Z"), color, opacity: 0.24)
            }
            if StepDiagramMarks.drawsMuzzle(motion) {
                // The basket muzzle is a tool the copy never removes, so no
                // stage fades it away. Where it sits follows the rung: on the
                // floor when the dog meets it there (rung 2, sniffing), held at
                // nose height otherwise. It is drawn as an open cage with two
                // bars — never as a closed mouth, never over the eyes.
                let basket = StepDiagramMarks.muzzleBasketPosition(forPose: pose)
                context.fill(context.svg(basket.outline), accent, opacity: 0.26)
                context.stroke(context.svg(basket.barA), accent, width: 2, opacity: 0.7)
                context.stroke(context.svg(basket.barB), accent, width: 2, opacity: 0.7)
                if StepDiagramMarks.muzzleStrapsVisible(motion) {
                    if StepDiagramMarks.muzzleStrapsFastened(motion) {
                        // One continuous loop behind the head: fastened, and
                        // still nothing that holds the mouth shut.
                        context.stroke(context.svg("M 82 38 Q 70 26 60 34 Q 56 40 64 46"),
                                       accent, width: 3)
                    } else {
                        // Rung 7: offered and loose, ending in mid-air with a
                        // visible gap, so the picture cannot read as fastened.
                        context.stroke(context.svg("M 82 38 Q 74 30 68 33"), accent,
                                       width: 3, dash: [5, 4])
                    }
                }
            }
            if StepDiagramMarks.drawsStationaryLegs(motion) {
                // The handler’s two planted legs and the wide gap between them: the
                // shape the dog learns to read. No torso, and no closing foot that
                // could read as a trap.
                context.fill(context.svg("M 30 18 L 37 18 L 37 78 L 30 78 Z"), color, opacity: 0.5)
                context.fill(context.svg("M 52 18 L 59 18 L 59 78 L 52 78 Z"), color, opacity: 0.5)
            }
            if StepDiagramMarks.drawsEncounterHelpers(motion) {
                // A helper remains visibly separate from the handler/dog pair.
                // For the group drill, people stay on one side of an open lane;
                // no surrounding ring or closed corridor is drawn.
                context.fill(context.circle(18, 57, 5), accent, opacity: 0.55)
                context.stroke(context.svg("M 18 63 L 18 77 M 18 67 L 11 72 M 18 67 L 25 72 M 18 77 L 12 84 M 18 77 L 24 84"), accent, width: 2.5)
                if StepDiagramMarks.drawsHandlerBesideDog(motion) {
                    // The route arrow below represents the handler and dog
                    // walking together, with the handler between helper and dog.
                    context.fill(context.circle(54, 48, 4), color, opacity: 0.55)
                    context.stroke(context.svg("M 54 53 L 54 67 M 54 57 L 48 62 M 54 57 L 60 62 M 54 67 L 49 76 M 54 67 L 59 76"), color, width: 2.5)
                }
                if motion == .passSeatedDog {
                    context.fill(context.circle(31, 72, 4), accent, opacity: 0.35)
                    context.stroke(context.svg("M 27 76 Q 31 70 35 76"), accent, width: 2)
                }
                if motion == .passMovingGroup {
                    context.fill(context.circle(10, 57, 3), accent, opacity: 0.35)
                    context.fill(context.circle(27, 57, 3), accent, opacity: 0.35)
                }
            }
            if StepDiagramMarks.drawsBox(motion) {
                // The low open box: open top, no lid, wide enough to aim at.
                context.fill(context.svg("M 16 66 L 44 66 L 40 80 L 20 80 Z"), accent, opacity: 0.26)
                context.stroke(context.svg("M 16 66 L 44 66"), accent, width: 3)
            }
            if StepDiagramMarks.drawsToy(motion) {
                // In the mouth on the two holding rungs, on the floor beside the box
                // from the first carrying rung on. The settling rung draws no toy at
                // all, because that rung is practised without one.
                context.fill(context.circle(StepDiagramMarks.drawsHeldToy(motion) ? 92 : 66,
                                             StepDiagramMarks.drawsHeldToy(motion) ? 40 : 60,
                                             5), accent, opacity: 0.9)
            }
            if StepDiagramMarks.drawsSetAsidePlayToy(motion) {
                // The end state after the dog released: toy on the floor and
                // open, empty hands. No handler is closing over the dog.
                context.fill(context.circle(86, 77, 5), accent, opacity: 0.75)
                context.stroke(context.svg("M 76 48 L 84 48 M 89 48 L 97 48"),
                               accent, width: 2.5)
            }
            if StepDiagramMarks.drawsSlackLead(motion) {
                // A drooping lead is the criterion; never draw a taut line
                // pulling at the dog's collar or crossing its mouth.
                context.stroke(context.svg("M 70 45 Q 80 68 96 50"), accent,
                               width: 2.5, opacity: 0.7)
            }
            if StepDiagramMarks.drawsPawTarget(motion) {
                // Wide, thin and flat on the ground line: a floor target, never a
                // platform the dog has to climb.
                context.fill(context.roundedRect(x: 54, y: 77, w: 42, h: 5, radius: 2.5),
                             accent, opacity: 0.3)
            }
            if StepDiagramMarks.drawsSupportPalm(motion) {
                // The support palm: a flat, open hand the dog chooses to rest
                // on. Permanent, never a grip, never closing over the muzzle.
                context.fill(context.roundedRect(x: 70, y: 56, w: 26, h: 5, radius: 2.5),
                             accent, opacity: 0.3)
                context.fill(context.circle(70, 58.5, 2.6), accent, opacity: 0.3)
            }
            if StepDiagramMarks.drawsFloorTarget(motion) {
                // The flat mat the hind feet rest on and step back onto: behind
                // the dog, low, and here for every stage — backing up is the
                // target, not the food, so nothing fades it away.
                context.fill(context.svg("M 6 78 L 46 78 L 46 84 L 6 84 Z"), accent, opacity: 0.24)
            }
            DogPoseGlyph.draw(&context, pose: pose, color: color, accent: accent)

            if StepDiagramMarks.drawsHeldPlayToy(motion) {
                // Draw after the dog: otherwise the muzzle silhouette covers
                // nearly the whole still toy at phone size. The toy is held,
                // never painted as a treat or pulled out of the dog's mouth.
                context.fill(context.circle(91, 40, 5), accent, opacity: 0.85)
                context.stroke(context.svg("M 98 44 Q 96 37 93 37"), accent, width: 2.5)
            }

            if spoke {
                // The fact that you spoke, drawn as two arcs leaving the muzzle.
                context.stroke(context.svg("M 80 20 Q 88 20 88 28"), accent, width: 3)
                context.stroke(context.svg("M 74 14 Q 88 14 88 28"), accent, width: 3, opacity: 0.5)
            }

            if motion == .door {
                // The door itself: a straight leaf at the edge, the arrow the gap.
                context.stroke(context.svg("M 92 26 L 92 80"), accent, width: 4)
            }

            if motion == .face, let from = marks.from {
                // A ring around the muzzle: lifted lip, inspected teeth.
                context.stroke(context.circle(from.0, from.1, 9), accent, width: 3)
            }

            if motion == .collar, let from = marks.from {
                // A ring low on the neck: the collar, taken hold of and let go.
                context.stroke(context.circle(from.0, from.1, 8), accent, width: 3)
            }

            if motion == .hold {
                // A held position: two short bars meaning "nothing moves".
                context.stroke(context.svg("M 88 14 L 88 30"), accent, width: 4)
                context.stroke(context.svg("M 96 14 L 96 30"), accent, width: 4)
            }

            if motion == .refuse || motion == .deny, let from = marks.from {
                // Two crossed strokes over a treat dot: "there, but not for
                // the dog".
                context.fill(context.circle(from.0, from.1, 6), .treat, opacity: 0.9)
                context.stroke(
                    context.svg("M \(from.0 - 9) \(from.1 - 9) L \(from.0 + 9) \(from.1 + 9)"),
                    accent, width: 3.5)
            }

            if showArrow, let curve = marks.curve, let head = marks.head {
                context.stroke(context.svg(curve), accent, width: 3, dash: [6, 5])
                context.fill(context.svg(head), accent)
            }

            if showDot, let from = marks.from {
                switch paint {
                case .hand: // The hand that lands on the dog, not food.
                    context.fill(context.circle(from.0, from.1, 5), accent)
                case .bowl:
                    context.fill(context.circle(from.0, from.1, 6.5), .treat)
                case .treat:
                    context.fill(context.circle(from.0, from.1, 5.5), .treat)
                case .hollow:
                    // Same place, same gesture — the ring is simply no longer
                    // filled. A dashed ring reads as scribble at 64px; a solid
                    // one still reads.
                    context.stroke(context.circle(from.0, from.1, 5.5), accent, width: 3)
                case .none:
                    break // unreachable: `showDot` already excluded it
                }
            }
        }
    }
}
