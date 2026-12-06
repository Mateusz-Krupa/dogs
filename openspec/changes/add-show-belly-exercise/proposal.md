## Why

The owner wants to teach a voluntary belly-up position on cue (“pokaż brzuszek”), not another down exercise or a complete roll-over. The current catalogue has `down` but no exercise for this distinct movement.

## What Changes

- Add one freely accessible exercise, stable ID `belly-up`, named “pokaż brzuszek” / “show your belly”, in the existing advanced category after the current exercises. `down` is an advisory prerequisite, never a lock.
- Teach small voluntary movements: comfortable down → side → brief belly exposure → empty-hand gesture → spoken cue. No prolonged back hold or complete roll onto the opposite side is required.
- Add paired PL/EN setup, repetition instructions, observable criteria, troubleshooting and a visible exercise-owned safety warning, including resumed steps.
- Extend native illustrations only enough to distinguish side-lying and belly-up from ordinary down and show the lure fading correctly.
- Reuse existing five-rep training, per-context progress and offline persistence without changing domain policy, storage schema or existing exercise content.

**Non-goals:** full roll-over, “play dead”, belly handling/examination, forced restraint, proof of trust/submission, duration training, a new tricks section/category, new screens, network services, release/upload, and unrelated safety/privacy changes.

## Capabilities

### New Capabilities
- `show-belly-exercise`: Safe bilingual belly-up training integrated into the existing catalogue, diagrams, sessions and additive content seeding.

### Modified Capabilities
None. Existing approved-copy and puppy/loose-lead requirements remain unchanged.

## Impact

- New `Pettrainer/Resources/Content/exercises-belly-up.json` and `mistakes-belly-up.json`; additive registration in `Pettrainer/Content/CatalogueManifest.swift` and current `PettrainerTests/ContentChecksums.swift`.
- Bounded additions to `Content/Vocabulary.swift`, `UI/Illustrations/DogPoseView.swift`, `StepDiagramView.swift` and `StepDiagramMarks.swift`; focused content/illustration/seeding/UI tests and resource registration if the Xcode project requires it.
- Reuse the optional bilingual `safety` model/validator and point-of-use UI already present in the working tree from `clarify-training-safety-and-privacy`. Coordinate shared-file ownership and verify this dependency before applying; do not duplicate or take over that change.
- No new dependencies, locale keys expected, domain implementation, persistence schema or existing content-ID changes. Preserve old resource bytes, raw history, unfinished sets and pending choices.

Artifacts require independent plan review and explicit user approval. Implementation is handed to `/opsx-apply add-show-belly-exercise` (Flash Next), not performed by the planner.
