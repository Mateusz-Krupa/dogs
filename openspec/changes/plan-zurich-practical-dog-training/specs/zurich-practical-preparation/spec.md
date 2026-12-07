## ADDED Requirements

### Requirement: Compact mapping for sixteen required outcomes
The app SHALL keep a bundled compact mapping of the sixteen selected official Zurich goal codes to relevant practice exercise IDs. It is internal metadata used only to display catalogue practice markers, not a user-facing course/goal page. A marker means that the exercise is preparation, not that it is legally mandatory or equivalent to a passed goal. The app SHALL NOT persist course progress or claim to certify the mandatory course.

#### Scenario: Goal mapping contains only known catalogue IDs
- **WHEN** bundled content is loaded
- **THEN** the sixteen official codes remain ordered and every linked ID resolves to an ordinary exercise; no pass state is stored.

### Requirement: Required-goal indicator is visible and honest
Each ordinary catalogue exercise card linked to one or more of the sixteen selected official goal codes SHALL show a small red dot and localized visible label “Cel kursu: przygotowanie” / “Course-goal practice”. Its accessibility label SHALL convey that it is preparation for a required goal without relying on color. The dot SHALL NOT mean that the exercise itself is legally mandatory, that the dog passed, or that any content is locked. No separate course-goal information page is required.

#### Scenario: A linked catalogue exercise is marked in PL or EN
- **WHEN** the owner browses a catalogue exercise that prepares for at least one required Zurich goal
- **THEN** the ordinary exercise card shows the small red dot and localized “course-goal practice” label with equivalent accessibility text, without a separate Zurich explainer or exam checklist.

#### Scenario: Unmapped exercise remains unmarked
- **WHEN** the owner browses an exercise not linked to any of the sixteen goals
- **THEN** its catalogue card does not show the Zurich preparation dot.

### Requirement: Official qualifiers remain intact in goal mapping and linked exercises
The app SHALL preserve the official thresholds and conditions: `1.3.1` ends play on the first cue without crowding the person even while a toy is held; `3.1.1` accepts an individually suitable reinforcer in the relevant setting; `3.2.1–2` allow at most one cue repetition with at most low distraction; `3.2.3` lasts at least 60 seconds in a freely chosen position; `3.2.4` reorients under low distraction; `3.2.5` is a direct recall of at least 15 m followed by remaining near the person with at most one cue repetition; `3.2.6` changes handler side on signal with at most one repetition; `3.3.1` walks 50 m on a slack lead; all `4.2.1a–e` cases use the far side of the handler and slack lead; `5.1.1` is voluntary, avoidance-free muzzle insertion for at least 10 seconds. Optional goals marked `*` SHALL NOT be labelled mandatory.

#### Scenario: Reinforcer is not restricted to food
- **WHEN** the dog will not take a treat but accepts a suitable toy, play or marker in the training setting
- **THEN** the practice map does not mark `3.1.1` failed merely for refusing food and does not advise withholding food or forcing consumption.

#### Scenario: Cue repetition is translated correctly
- **WHEN** PL and EN text shows sit, down, recall or side-change criteria
- **THEN** both languages describe an initial cue with at most one repetition, not a requirement to repeat and not a ban on the permitted repetition.

#### Scenario: Muzzle duration is not confused with fastening
- **WHEN** the owner reads `5.1.1`
- **THEN** the ten-second threshold applies to voluntary nose-in without avoidance; the existing three-second fastening and two walking steps are not presented as proof of that duration.

### Requirement: Reuse foundations without false equivalence
The app SHALL link `name`/`look` for attention, `sit`/`down` for position cues, `name`/`look`/`u-turn` for reorientation, and `come`/`leash`/`muzzle` as foundations for longer outcomes. It SHALL describe any unachieved distance, duration, side-change, play-end or encounter criterion as further practice rather than altering historic criteria or inventing a global mastery flag.

#### Scenario: Existing shorter rung cannot certify a longer goal
- **WHEN** the dog has finished `stay` at ten seconds, `come` at five metres, `leash` at twenty steps or `muzzle` at three seconds
- **THEN** the companion may link that preparation but does not show the Zurich 60-second, 15-metre, 50-metre or ten-second outcome as achieved.

### Requirement: Additive practice ladders with independent scenario contexts
The catalogue SHALL provide exactly eleven additive, freely accessible practice IDs: `play-end`, `stay-60`, `recall-15m`, `side-switch`, `loose-lead-50m`, `muzzle-10s`, `pass-person`, `pass-seated-dog`, `pass-jogger`, `greeting-calm` and `pass-moving-group`. The first six cover play ending, a freely positioned 60-second stay, 15-metre recall plus staying by the person, side switch, 50-metre slack-lead walking and voluntary ten-second muzzle insertion; the last five provide independent practice for the associated `4.2.1a–e` contexts. Each scenario SHALL have its own exercise ID and per dog × exercise × environment progress; no completion of one passing case SHALL automatically complete another. The moving-group exercise is explicitly a safe open-lane pass alongside the moving group; it does not claim that app practice completes the official through-group endpoint.

#### Scenario: User skips earlier or advisory exercises
- **WHEN** an owner opens any of the new practice ladders without earlier catalogue progress
- **THEN** the normal exercise remains accessible, and prerequisites only recommend preparation or warn of risk; no screen locks the content.

#### Scenario: Social practice is optional and not forced exposure
- **WHEN** an owner opens a passerby, seated-dog, jogger, greeting or moving-group rung
- **THEN** ordinary practice may be done independently with consenting familiar helpers; the instruction uses far-side/slack-lead positioning, a safe distance and an exit, allows skipping the exercise, and never asks for uncontrolled proximity or a lead correction to finish a set.

#### Scenario: Moving-group practice stays in an open adjacent lane
- **WHEN** the owner practises `pass-moving-group`
- **THEN** consenting helpers move together on one side of a broad route while handler and dog use an adjacent open lane, with the dog on the handler's outer side; the copy does not direct entry between people or present this preparation as completion of the through-group endpoint.

### Requirement: Voluntary welfare and exact set semantics
The linked exercises SHALL retain the existing five-rep domain policy: only 5/5 pushes, 3–4/5 sticks, 0–2/5 drops, cancelled reps are failures, and unfinished sets have no completed verdict. Each exercise's existing PL/EN point-of-use safety notice SHALL stop at withdrawal/freezing/distress and route suspected pain/sudden change to a veterinarian first; aggression with a bite history or escalating guarding routes to a certified behaviour professional rather than self-directed encounters. Markers SHALL never lock content. Advice SHALL be source-supported and aligned in PL/EN. The compact goal-code map SHALL add no course explainer, goal conditions or teaching methods.

#### Scenario: Dog leaves an encounter before five reps
- **WHEN** the dog withdraws after two recorded repetitions
- **THEN** those raw reps remain, the set stays incomplete (or is explicitly abandoned through the existing control), no verdict is persisted and the app does not demand three more attempts.

#### Scenario: Four successes and a cancellation
- **WHEN** a completed set contains four hits and a cancelled fifth repetition
- **THEN** the existing domain rule derives `stick`, never `push`, for that dog, exercise and environment only.

### Requirement: Offline additive upgrade without legal-progress storage
The follow-up overview and safety disclosure SHALL preserve the same offline, raw-history and isolation guarantees below, without a DB migration.

The compact marker mapping and all training SHALL work offline without authentication. Resolving a catalogue marker SHALL be write-free; opening a new exercise SHALL use existing lazy initialization. Adding content SHALL preserve existing IDs, raw reps, partial/pending-choice sessions, historic progression and old migrations. No persisted legal checklist, pass boolean or external synchronisation SHALL be introduced.

#### Scenario: Reopen after an update
- **WHEN** an existing two-dog file-backed database with old completed history, a partial set and a completed pending-choice set is opened with the added practice content, reopened and seeded again
- **THEN** its old raw training rows and IDs remain unchanged; new exercise/step rows are additive and idempotent, and no goal map read writes a training row.

### Requirement: Visible start-to-finish exercise arc
All eleven new exercises SHALL show a compact aligned PL/EN overview above current-step content on the ordinary session screen: easy initial setup → what handler and dog do as practice progresses → voluntary ending/final aim. It SHALL reuse enriched `names.description`, not merely relocate the existing short description, and SHALL NOT require a disclosure, extra screen or Start tap or change step instructions/criteria.

#### Scenario: Open every exercise in both languages
- **WHEN** the owner opens each of the eleven new IDs in PL and EN
- **THEN** the visible overview explains its full setup-to-final-outcome arc accurately against the reviewed ladder, without promising compulsory completion or replacing current-step instructions.

### Requirement: Compact safety with visible stop and referral routes
All eleven exercises SHALL show an immediate concise exercise-specific safety summary before rep controls, including stop triggers and every applicable existing professional route. Their visible overview SHALL include essential setup/exit constraints. Full reviewed `safety` text SHALL remain verbatim behind a one-tap accessible disclosure. The separate educational/not-professional-care scope boundary SHALL remain compactly visible on session screens. Optional paired localized `safetySummary` content SHALL fall back to the full visible warning for older entries without it. Content SHALL never be locked and no referral SHALL be weakened or hidden only in details.

#### Scenario: Help needed while details are collapsed
- **WHEN** the dog refuses, withdraws, freezes or shows distress, or an applicable pain/sudden-change, bite-history aggression, escalating guarding or other existing professional-referral trigger occurs
- **THEN** visible copy already says to stop and gives the relevant vet-first/certified-behaviour-professional route rather than DIY exposure or a demand to finish five reps.

#### Scenario: Accessible safety in PL and EN at phone size
- **WHEN** the owner uses either locale at normal size or `UICTContentSizeCategoryAccessibilityL` and activates the details control by touch or VoiceOver
- **THEN** its localized accessible name and expanded/collapsed state are exposed, the target is at least 44pt, one activation reveals the full reviewed warning, and overview, scope, current instructions and rep controls remain scroll-reachable without clipping.

#### Scenario: Offline old-entry fallback and interrupted-set re-entry
- **WHEN** an old entry lacks a summary, or the owner re-enters a new exercise's two-rep set offline and toggles its safety details
- **THEN** the old full warning remains visible, all new overview/safety content is bundled, no toggle records reps or changes dog×exercise×environment progress, the two raw reps remain and the incomplete set has no completed verdict under unchanged five-rep semantics.
