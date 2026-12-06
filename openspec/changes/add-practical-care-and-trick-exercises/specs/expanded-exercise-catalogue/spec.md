## ADDED Requirements

### Requirement: Nine additive freely accessible exercises
The catalogue SHALL add `touch`, `u-turn`, `back-up`, `muzzle`, `chin-rest`, `spin`, `weave`, `tidy-toys` and `paw-target` using stable untranslated IDs and existing categories/navigation. It SHALL preserve existing entries, IDs and relative order. Implementation batches SHALL NOT become access gates. Recommended prerequisites SHALL be advisory only.

#### Scenario: Catalogue grows without replacing existing work
- **WHEN** the approved batches are bundled alongside the existing catalogue and any landed `belly-up` entry
- **THEN** each new ID occurs once with a unique append sort order, matching mistakes content, and the existing entries remain unchanged in identity and relative order.

#### Scenario: Owner skips prerequisite and earlier batches
- **WHEN** the owner opens `tidy-toys` without training `drop` or any batch-one exercise
- **THEN** the normal exercise is available, with advice rather than a lock.

### Requirement: Concrete bounded installation ladders
Each new exercise SHALL provide an ordered sequence of observable success criteria covering its design ladder. Touch SHALL train nose-to-palm contact; U-turn a voluntary half turn and two slack-lead steps; back-up two voluntary rearward steps; muzzle gradual voluntary insertion through brief fastening and two steps; chin-rest a voluntary two-second palm rest; spin separate left/right cues; weave one stationary figure eight; tidy one toy carried a step into a box; paw-target one front paw on a flat target. Criteria SHALL NOT require forced movement or care procedures.

#### Scenario: One rep has one explicit criterion
- **WHEN** the owner reads any rung in either locale
- **THEN** setup, actions and success criterion describe the same observable behaviour, count/duration, cue and permitted assistance, with no implied five-attempt obligation.

#### Scenario: Spin direction is explicit without new mastery semantics
- **WHEN** the owner trains any spin rung
- **THEN** the copy and illustration identify the same direction from the dog's perspective, one rep is at most one circle, later rungs introduce the other cue, and the app does not claim independently mastered direction records.

### Requirement: Reviewed source-supported bilingual content
Every new exercise and mistakes resource SHALL contain complete PL/EN content with aligned criteria and welfare strength. Before bundling each batch, original drafts SHALL pass source/claim mapping, independent review and user copy approval. Unsupported methods SHALL block the affected batch rather than be invented. Possible causes SHALL remain tentative in both locales; sources SHALL NOT imply endorsement of the app.

#### Scenario: Evidence is insufficient
- **WHEN** a proposed back-up, paw-target or other rung lacks a verified safe teaching method
- **THEN** its batch is paused for the narrow editorial/scope decision and no coercive substitute or unsupported copy is bundled.

#### Scenario: Either locale loses the welfare boundary
- **WHEN** one locale omits a stop/referral instruction or makes a categorical diagnosis while the other is cautious
- **THEN** the content gate rejects the draft until the selected correction is reviewed and approved in both languages.

### Requirement: Voluntary practice and point-of-use welfare
Every new exercise SHALL expose bilingual safety guidance through the existing point-of-use notice, including on resumed entry. Withdrawal, freezing, distress, suspected pain or sudden physical change SHALL stop practice; pain/sudden change SHALL direct the owner to a veterinarian. Bite-history aggression, escalating guarding and severe separation anxiety SHALL short-circuit DIY advice toward a vet/certified behaviourist. Content SHALL prohibit aversives, forced body positioning and error markers.

#### Scenario: Dog withdraws during a set
- **WHEN** the dog withdraws or shows discomfort after fewer than five recorded reps
- **THEN** guidance permits immediate stopping, resets silently without punitive feedback, does not automatically score or fill remaining reps, and leaves the set incomplete unless the owner uses existing abandonment controls.

#### Scenario: Movement is unsuitable
- **WHEN** a dog has possible pain or cannot comfortably fit through the owner's stationary legs
- **THEN** spin/weave/movement advice says to stop or skip, seek veterinary advice for suspected pain, and never force, squeeze, rush or increase criteria to finish.

### Requirement: Muzzle and chin rest do not imply restraint or consent
Muzzle teaching SHALL use a properly fitted basket permitting panting, drinking and rewards, gradual brief strap steps, supervised use and no forced insertion. Guarding, unsafe head-touch/muzzle fear or distress SHALL route to professional support, not prolonged restraint. Chin rest SHALL stop contact immediately when the chin lifts and SHALL NOT imply blanket consent to handling or score treatment.

#### Scenario: Dog lifts its chin
- **WHEN** the dog ends a chin rest before its criterion duration
- **THEN** guidance ends contact immediately and does not advise gripping the head, continuing an exam or treating freezing as success.

#### Scenario: Dog is distressed in a fastened muzzle
- **WHEN** the dog shows distress during a fastening rung
- **THEN** guidance calls for prompt removal when safe and ending that attempt, not waiting out a timer or completing five reps; it does not claim the muzzle treats fear/reactivity.

### Requirement: Diagrams and equipment agree with the exact rung
Native diagrams SHALL depict the intended movement/direction, guiding assistance, spoken cue and permanent objects for every new rung. Food marks SHALL appear only where the approved method actually uses food as guidance and SHALL disappear when that guidance is absent, but target palms, the muzzle, legs, box and flat paw target SHALL remain where relevant. A rung whose copy requires no travel and no food guidance SHALL draw neither lure arrow nor food dot, while a permanent target, support or tool mark SHALL still be drawn. Equipment SHALL have accurate native icons and PL/EN labels. Existing diagram contracts SHALL remain unchanged.

#### Scenario: Food fades but the target remains
- **WHEN** a target-based step is performed without food in the guiding hand
- **THEN** its illustration retains the actual palm/flat target while omitting a filled lure-food dot and never depicts manual paw placement or chin restraint.

#### Scenario: Gesture remains part of the final criterion
- **WHEN** the final weave or tidy rung is displayed
- **THEN** its diagram retains the permitted gesture and spoken cue and does not depict cue-only performance.

### Requirement: Existing five-repetition context progress is preserved
New exercises SHALL use the existing domain/session policy without alternative thresholds or stored verdicts. Exactly five raw reps SHALL yield `push` only at 5 successes, `stick` at 3 or 4, and `drop` at 0–2. Cancelled reps SHALL count as failures; fewer than five reps SHALL NOT be treated as a completed set. Progress SHALL remain isolated by dog, exercise and environment and use the existing environment-regression policy.

#### Scenario: All hit counts including cancellation
- **WHEN** a new exercise set completes with each possible success count from zero through five, including a case with a cancelled rep
- **THEN** the verdict follows the unchanged thresholds, is derived from raw reps and is not persisted; four successes plus cancellation never yields `push`.

#### Scenario: Harder context or another dog
- **WHEN** the owner changes environment or dog for a new exercise
- **THEN** the existing domain boundary/regression policy applies, other contexts remain unmodified, and no global or cross-direction completion flag replaces the context record.

### Requirement: Offline additive upgrade and interruption safety
All new content, diagrams, training and history SHALL work without connectivity or authentication. Adding/reseeding any batch SHALL preserve old exercise/step identities, reps, progress, sessions, incomplete sets and pending-choice completed sets through reopen and repeated seed. Browsing SHALL not write training data; opening a never-opened exercise SHALL retain existing lazy initialization semantics.

#### Scenario: Upgrade preserves active and historical records
- **WHEN** a file-backed pre-addition store containing two dogs, multiple exercise/environment contexts, raw completed history, a partial set and a completed pending-choice set is reseeded with each batch, reopened and reseeded again
- **THEN** old training rows and identities remain identical, new content rows are additive, and active/pending states resume without lost or duplicated reps.

#### Scenario: First entry and interrupted offline training
- **WHEN** offline the owner opens a new exercise, records two reps, leaves and re-enters
- **THEN** only that context's normal lazy initialization/rep writes occur, the same incomplete set and safety notice resume, and no completed verdict or unrelated context changes are produced.
