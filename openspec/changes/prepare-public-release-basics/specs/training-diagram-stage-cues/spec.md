## ADDED Requirements

### Requirement: Food cue matches the training stage

Every stage-faded marker in the existing `StepDiagramMarks.foodDots` set SHALL render as a filled treat at lure, a hollow marker at empty-hand and no food marker at verbal. The stage condition SHALL apply independently to every relevant motion, not just the last switch pattern. Existing hand/object markers (including the bowl), route arrows and explicit/implied sound cues SHALL retain their current intended semantics.

#### Scenario: All affected motion variants
- **WHEN** each affected food-marker motion, including up/down/draw/away/leg/swap/toss, is evaluated at every training stage
- **THEN** the actual view's rendering decision follows the filled/hollow/absent rule for each motion without changing the exercise's stage boundaries.

#### Scenario: Non-food cues survive
- **WHEN** object/hand markers and explicit sound or verbal cues render
- **THEN** they follow the existing marker/visibility rules rather than being accidentally hidden or recoloured as treats by the correction.

#### Scenario: Inspect representative screens
- **WHEN** representative lure, empty-hand and verbal exercise screens are inspected at phone size in Polish and English
- **THEN** the artwork and localized instructions agree about food presence without changing scoring, criteria, step order, environment or persisted progress.
