import Foundation

/// Closed vocabularies shared by content validation and illustration code.
/// `allCases` order is significant: it is the order the JS validators listed
/// the ids in (`checks.ts`), and error messages print it verbatim.
///
/// Raw values are stable content ids — they appear in the JSON files and in
/// persisted rows, and must never be renamed by a UI refactor.

/// Training categories an exercise belongs to (the `exercise` table CHECK).
enum ExerciseCategory: String, CaseIterable {
    case foundation
    case impulseControl = "impulse_control"
    case advanced
}

/// A rung's trigger class.
enum DistractionKind: String, CaseIterable {
    case none
    case household
    case handler
    case objectStill = "object_still"
    case objectMoving = "object_moving"
    case outdoorNovelty = "outdoor_novelty"
    case people
    case children
    case foodGround = "food_ground"
    case wildlife
    case dogs
}

/// Dog silhouettes available to the illustrations (port of `ui/DogPose`).
enum Pose: String, CaseIterable {
    case sit
    case down
    case stand
    case stay
    case come
    case look
    case mat
    case leave
    case sniff
    case search
}

/// Equipment icons available to `GearRow` (port of `ui/Gear`).
enum GearId: String, CaseIterable {
    case treats
    case lead
    case longline
    case mat
    case towel
    case box
    case toy
    case cups
    case clippers
    case bowl
    case helper
    case door
    case grass
    case nothing
    case brush
    case toothbrush
    case dogToothpaste = "dog-toothpaste"
    case dogShampoo = "dog-shampoo"
    case styptic
    /// The one tool batch two adds: a basket the dog can pant, drink and be
    /// rewarded through, never a closed mouth.
    case basketMuzzle = "basket-muzzle"
    /// The paw ladder’s tool: a large, flat, non-slip surface lying on the floor.
    case flatTarget = "flat-target"
}

/// What a step diagram draws (port of `MOTION_IDS` in `schema/checks.ts`).
enum StepMotion: String, CaseIterable {
    case up // treat above the nose, dog folds into a sit
    case down // nose to floor, straight in front of the paws
    case draw // down to the floor and drawn toward the handler
    case hold // nothing moves; the handler and the dog both stay put
    case away // the dog travels toward the hand held up in front
    case leg // the treat arrives low, at the handler's leg
    case refuse // a forbidden item on the ground, crossed out
    case deny // the same item offered at muzzle height, crossed out
    case swap // a better piece at the nose, the held item dropping to the floor
    case contact // a hand rests on the dog's back
    case touchPaw // a hand reaches down to a front paw
    case lift // a paw goes up and comes back down
    case face // the muzzle is lifted and inspected
    /// The handler steps away from the held dog and comes back. Backticks:
    /// `return` is a Swift keyword; the raw value stays the stable id.
    case `return`
    case collar // a hand closes on the collar and lets go
    case door // a door, and the gap being opened
    case bowl // a food bowl lowered, lifted back when the dog moves
    case toss // a treat tossed in an arc onto the mat
    case noseTouch // the muzzle meets a still, open palm: a hand target, not food
    case halfTurn // the dog rotates around the handler and ends facing the new way
    case backUpStand // standing with hind feet on a flat floor mat; no travel, no lure
    case backUp // one or two steps backwards while the hind feet look for that mat
    // Muzzle ladder: the basket is a permanent object mark, so none of these
    // four is in a dot set. Only `muzzleApproach` carries food, and only while the
    // copy still places a treat at the opening.
    case muzzleTarget // the basket shown or held still; the dog decides about its nose
    case muzzleApproach // basket at the opening, with a treat dot at its rim
    case muzzleStrap // fastened basket plus a loose, unfastened strap
    case muzzleFastened // basket worn, one closed strap loop behind the head
    case muzzleWalk // fastened basket; the handler steps back and the dog follows
    case chinRest // open support palm under the chin, with a guiding hand above it
    // Trick ladder. Left and right are the dog’s own sides, and the partial arcs are
    // separate ids: a rung that scores a fragment must not draw a closed circle.
    case spinLeftPartial // an open arc to the dog’s left, deliberately not a full circle
    case spinRightPartial // the same open arc to the dog’s right
    case spinLeft // one closed circle to the dog’s left
    case spinRight // one closed circle to the dog’s right
    case weavePass // one straight passage between two planted legs
    case weaveAround // through the middle and out around one leg, back to the middle
    case weaveEight // the whole figure of eight around both planted legs
    case boxApproach // the open box alone: the dog goes there with nothing in its mouth
    case toyHold // a toy held in the mouth, never taken from it
    case toyToBox // toy, low open box, and the short route between them
    case toyToBoxPoint // the same route with the owner’s pointing hand still there
    case pawTarget // a paw meeting a flat target on the floor: no lure, no platform
    case pawTargetPointed // that target plus the pointing hand the criterion keeps
    // Zurich skill gaps. Permanent objects and dog routes must not be painted
    // as lure food; only the side-switch guide fades from filled to hollow.
    case playEndHeld // a still toy in the handler's hand during a voluntary pause
    case playEndSetAside // the toy aside and hands empty after voluntary release
    case recallRoute // a dog travelling toward the handler, never pulled by the line
    case sideSwitchLR // the dog crosses behind the handler, left to right
    case sideSwitchRL // the mirrored dog route, right to left
    case slackWalk // dog and handler travel on a slack lead, not a food lure
    case passPerson // handler and dog pass a person together, dog on far side
    case passSeatedDog // handler and dog pass a seated dog team at distance
    case passJogger // handler and dog pass a moving jogger, dog on far side
    case greetingCalm // handler greets while dog waits calmly on the far side
    case passMovingGroup // open pass alongside a group moving on one side
}
