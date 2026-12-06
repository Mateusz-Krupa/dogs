## Context

The current `CatalogueManifest` has twelve exercises with matching mistakes resources. `ExerciseCategory` already supports `foundation`, `impulse_control` and `advanced`. `ExerciseValidator` accepts localized instructions, criteria, setup, reps, notes and optional bilingual `safety`. `ContentSeeder` upserts stable `<exerciseId>#<ordinal>` step IDs without rewriting training history. These are sufficient for nine ordinary exercises; no new mode or persistence schema is necessary.

`LureStages` currently supplies monotonic per-exercise food/empty-hand/verbal boundaries; `StepMotion`, `MotionByExercise` and `StepDiagramMarks` drive diagrams. New movements and permanent targets must not be misrepresented by the old contact/hold illustrations. The existing gear vocabulary lacks a basket muzzle and a flat paw target.

Shared files already have unfamiliar edits from safety/release work, and the separate `belly-up` proposal plans vocabulary/diagram/manifest additions. Re-read the live files and agree ownership at apply time; do not overwrite, complete, archive or renumber those changes.

## Goals / Non-Goals

**Goals:** nine discoverable source-supported PL/EN exercises, added in three checkable batches; useful short criteria; voluntary practice; recognisable diagrams; existing offline sessions and data-preserving upgrades.

**Non-goals:** new categories, a locked course, a care-treatment workflow, medical/behaviour diagnosis, rehabilitation/fitness promises, separate direction mastery, schema migrations, domain threshold/environment changes, rewrites of old exercises, or a release upload. Chin rest uses the hand as the initial canonical target; a towel variant is future scope, not a second progression in the same record. Weave is a stationary figure eight, not walking/running choreography.

## Decisions

### 1. Stable identities and three additive batches

| Batch | ID | PL / EN display concept | Category | Advisory `requires` | Gear |
| --- | --- | --- | --- | --- | --- |
| 1 | `touch` | dotknij dłoni / hand touch | foundation | none | treats |
| 1 | `u-turn` | zawróć ze mną / turn with me | foundation | none | treats, lead |
| 1 | `back-up` | cofnij / back up | foundation | none | treats |
| 2 | `muzzle` | dobrowolny kaganiec / voluntary muzzle training | foundation | none | treats, basket muzzle (new) |
| 2 | `chin-rest` | oprzyj brodę / chin rest | foundation | none | treats |
| 3 | `spin` | obrót w lewo i prawo / left and right spin | advanced | none | treats |
| 3 | `weave` | slalom między nogami / leg weave | advanced | none | treats |
| 3 | `tidy-toys` | schowaj zabawkę / tidy your toys | advanced | `drop` | treats, toy, box |
| 3 | `paw-target` | dotknij celu łapą / paw target | advanced | none | treats, flat target (new) |

Append each batch in this order after all entries present at apply time. Preserve old relative order and allocate unique sort orders after the actual maximum, including `belly-up` if it has landed. Existing category filtering/grouping remains intact; batches are implementation boundaries only. Use paired `exercises-<id>.json` / `mistakes-<id>.json` registration. Add gear raw IDs `basket-muzzle` and `flat-target`, native icons and PL/EN labels using the existing gear pattern. Recheck for newly available equivalents before adding anything. No placeholder `nothing` or misleading equipment substitution.

One `spin` entry deliberately uses ordered direction-specific steps rather than a new bilateral mastery model. The app records the current micro-step/context, not independently mastered directions; copy must not claim otherwise. Stable IDs remain untranslated. All entries are available regardless of prerequisites or earlier batches.

### 2. Small observable ladders, with exact copy approved before bundling

The following numbered rungs define the intended installation sequence. Each semicolon-separated item is one step and one observable success criterion. Counts/durations are conservative product criteria, not source-prescribed clinical thresholds. Source/copy review must verify feasibility; an unsupported or unsafe rung blocks bundling and is returned for approval rather than silently invented or expanded.

| ID | Ordered success criteria |
| --- | --- |
| `touch` | 1 nose briefly contacts a still open palm at easy nose height; 2 same with food only in the reward hand; 3 takes one voluntary step to contact the palm; 4 one cue followed by presenting the palm produces one nose contact. No duration hold or hand chasing the dog. |
| `u-turn` | 1 follows a gentle food-guided quarter turn beside the owner; 2 follows a wide half turn; 3 follows the half turn on an empty-hand gesture; 4 one cue then gesture produces the half turn; 5 one cue and the owner's body turn produce the half turn plus two steps together on a slack lead. No lead jerk or requirement to face a trigger. |
| `back-up` | 1 stands with hind feet on a large non-slip mat (entered voluntarily — treat on the mat or captured, never legs positioned), reward dropped low between the handler's feet, no sit; 2 holds hind feet on the mat with the handler a few centimetres further back; 3 the reaching distance grows until one hind foot lifts and the mark is that foot returning to the mat; 4 the cue, spoken just before the already-predictable return, with the handler's own small step back still available as help, produces one backward hind-foot step; 5 the cue alone produces two backward steps, shaped as singles then two in a row at the easy distance before help is removed. No walking into the dog, pushing, barriers, narrow trapping corridors or food held overhead to force posture. This replaces the earlier draft's weight-shift/one-step/two-step wording with the source's rear-target recipe; the end criterion (two cued steps) is unchanged. |
| `muzzle` | 1 voluntarily looks at the presented muzzle; 2 voluntarily approaches its opening; 3 briefly puts nose in the still, unfastened basket; 4 does so without food preloaded in it, reward delivered afterwards; 5 keeps nose there voluntarily for one second; 6 three seconds; 7 remains comfortable during a brief strap touch behind ears, no fastening; 8 brief fastening for one second, then immediate removal; 9 comfortable fastening for three seconds; 10 two voluntary steps in the fastened muzzle, followed by removal. No duration jump to a whole walk. |
| `chin-rest` | 1 brief voluntary chin contact on the open palm with a gentle lure; 2 same on an empty-hand guide; 3 chin placed on a still presented palm without the other guiding hand; 4 one-second rest; 5 cue followed by presenting the palm produces a one-second rest; 6 two-second rest with that cue/palm presentation. No head grip, examination or added touch in this exercise. |
| `spin` | 1 comfortable partial left turn with food guide; 2 full wide left circle; 3 partial right turn; 4 full wide right circle; 5 full left circle with empty-hand gesture; 6 full right circle with empty-hand gesture; 7 left cue then left gesture; 8 distinct right cue then right gesture; 9 left cue alone; 10 right cue alone. Each rep is one circle in the step's named direction, never two circles or alternating directions within one rep. Left/right is from the dog's perspective and diagrams/copy agree. |
| `weave` | 1 one comfortable passage through stationary, widely spaced legs; 2 pass around one leg back to the front; 3 equivalent passage around the other leg; 4 one complete stationary figure eight with food guidance; 5 one figure eight with empty-hand guidance; 6 one cue then small hand signals produces one figure eight. Do not require cue-only performance or moving legs. |
| `tidy-toys` | 1 voluntarily mouths a suitable offered toy; 2 lifts it from the floor; 3 releases it on the existing drop cue over a low open box; 4 lifts a toy beside the box and releases into it, separate pickup/drop cues allowed; 5 carries the toy one step to the box and drops it in, familiar cues/pointing allowed; 6 one tidy cue followed by the familiar pointing gesture produces that one-step pickup/carry/drop chain. No forced mouth opening or snatching. |
| `paw-target` | 1 voluntarily places a front paw on a large flat nonslip target; 2 repeats with reward from the other hand, no food on the target; 3 one cue paired with pointing produces one paw contact; 4 same cue and a smaller pointing gesture produce one paw contact from one step away. Either front paw is acceptable; no limb lifting, balancing, elevated platform or hand-shake criterion. Exact shaping setup must be sourced before drafting. |

Every final draft supplies setup, concrete rep instructions, one criterion, and relevant notes. Reward the successful approximation on its current rung; a miss resets silently and lowers the next attempt's criteria. Recommended locations do not duplicate the domain's environment policy. Unsafe real-world contexts are never suggested just because their selector exists.

### 3. Welfare is a visible boundary, not a performance target

Use the current exercise-owned `safety` card on normal and resumed entry. All movement skills use level nonslip space, a comfortable pace, no forced body positioning or rapid repeated circles. If the dog cannot comfortably fit between the owner's legs, skip weaving; do not squeeze, step over or encourage jumping. Avoid practising near traffic or other dogs. Stop for withdrawal, freezing, distress, suspected pain or sudden movement changes; pain/sudden change routes first to a vet. Bite-history aggression, escalating resource guarding and severe separation anxiety route to a vet/certified behaviourist rather than any DIY protocol.

For muzzle: properly fitted basket permits panting, drinking and rewards; never force the nose in, fasten to prevent withdrawal, leave the dog unattended, use it as punishment or treat it as a cure for reactivity. If guarding, head-touch fear or muzzle fear makes the food-based method unsafe, stop and seek professional support. A fastened-muzzle distress signal means prompt removal when safe and ending the attempt, not waiting out a timer.

For chin rest: lifting the chin ends contact immediately. Resting the chin is not blanket consent to touch or treatment and freezing is not success. Neither this nor muzzle training scores real care procedures or replaces the existing unscored care section.

Five reps define a completed set, not an obligation to finish now. A stopped attempt can use existing cancellation/abandonment controls; cancelled raw reps still count as failures under unchanged domain policy. Do not auto-score withdrawal, fill remaining reps, auto-complete or add punitive sounds/messages. No promise of success within a fixed number of sets.

### 4. Evidence and editorial gates per batch

`sources.md` distinguishes pages actually read from discovery leads and unsupported gaps. Before each batch's resource writes, prepare a change-local `content-review.md` with complete original PL/EN exercise and mistakes drafts, field-to-source mapping, product adaptations, explicit PL/EN alignment disposition for every welfare/criterion field, and a diagram/stage table for every rung. Each exercise needs concrete troubleshooting for task confusion, reward/gesture dependence, and withdrawal/discomfort; add its task-specific issue (e.g. box misses, strap worry, wrong direction). Possible causes remain tentative in BOTH languages.

An independent read-only reviewer checks the batch drafts, safety, feasibility and illustration contract. Present stable numbered findings; only selected changes are applied. Obtain user approval of resulting copy before bundling that batch. Do not imply source organisations or reviewers endorse this app. If evidence cannot safely support the planned behaviour, pause the affected batch and present the narrow scope decision; do not substitute a coercive method or silently drop an exercise.

### 5. Minimal, truthful native diagrams

Reuse existing dog poses where anatomically suitable. Add narrowly named motions/marks for nose-to-palm, half-turn route, backward route, basket muzzle/strap stage, supported chin, directional spin paths, stationary leg weave, toy-to-box and paw-to-flat-target. Add only the vocabulary/helpers required for approved drafts, maintaining old raw IDs and mappings. Permanent objects and target palms remain visible when food fades; a food dot is never used to depict a target, a hand holding a chin or a fastened muzzle. Backward arrows must show the dog moving backwards rather than a lure moving into its face. Both spin directions must be distinguishable with a direction label and correct route; no colour-only meaning. No animation framework or general-purpose diagram redesign.

The copy gate fixes an explicit rung-by-rung pose/motion/food/hand/voice/object table before drawing. Use monotonic `LureStages` where applicable: u-turn has food steps 1–2, empty hand 3–4 (voice on 4), verbal 5; spin has food steps 1–4, empty hand 5–8 (voice on 7–8), verbal 9–10. Touch and chin-rest keep the target hand as an object even when the guiding hand disappears. Back-up is shaped toward a floor target and is never food-led, so it draws no food dot at all: rungs 1–3 use a `backUpStand` motion (mat plus standing geometry, no dot, no arrow) and rungs 4–5 a `backUp` motion (mat plus rearward route arrow), with `sound: true` on both; it stays out of `LureStages` because there is no food to fade. Muzzle's reward is not a positional lure after step 3; permanent basket and strap visuals survive stage changes. Paw targeting is likewise target-shaped with no lure dot. Weave and tidy retain the final gesture: do not label or draw them cue-only. If existing marks cannot represent the approved table without lying, add a focused additive mark policy (a floor-target rectangle is the current example) rather than a second training/stage engine or duplicating business rules. Regression tests pin all old motions/stages as well as every new rung.

### 6. Additive content and history, no new DB schema

Use the existing seed/session path unchanged. A fresh DB obtains new exercise/step/name rows; reseeding a pre-addition DB preserves every old ID, raw rep, mastery, session, partial set and pending-choice completed set. Use a synthetic file-backed fixture with two dogs and multiple exercise/environment contexts; reseed, reopen and reseed again. Test each batch and the cumulative inventory. Never rewrite applied migrations, reset storage or regenerate frozen native-migration parity data.

Catalogue browsing remains write-free; opening a never-opened exercise may legitimately create its normal lazy position and empty resumable set. New scoring only affects the selected dog/exercise/environment. Set re-entry preserves the same pending/incomplete state and safety notice. No new stored verdicts, global completion flag, per-direction table or alternate thresholds.

## Delegation Plan

1. **Planner / GPT-6.1 Sol:** OpenSpec artifacts only. **Independent reviewer:** read-only pre-implementation plan gate. Present stable finding IDs and wait for user selection; artifact completeness is not implementation approval. No subagent redelegation.
2. **Build / Flash Next, `/opsx-apply add-practical-care-and-trick-exercises`:** one sequential owner coordinates shared files, then performs evidence/draft/copy gate → content/gear/diagram/registration → targeted checks per batch. All batches share manifest, vocabulary, marks, checksum and inventory tests; parallel writes are not useful and are prohibited. Return changed files, exact checks and blockers. No recursive implementation agents.
3. **Independent reviewer:** read-only editorial gate per batch and final scoped code/content/data-safety review. Apply only user-selected findings, then rerun only affected checks. Keep unselected/deferred findings out of implementation.
4. **Planner:** change-local notes and archive reflection; propose durable memory only from verified outcomes, obtain approval before updating memory, then use the requested CLI archive/spec-sync flow.

## Risks / Trade-offs

- [Nine exercises become one oversized implementation] → three bounded sequential batches, focused checks and editorial approval per batch; no lock UI or new infrastructure.
- [Shaping/back-up/paw instructions lack enough evidence] → explicit source gate; no pushing into dog, overhead lure, trapping or manual paw placement.
- [Muzzle and chin rest mistaken for treatment consent] → point-of-use stop rules, no procedure scoring, bounded training only and referral for unsafe situations.
- [Two spin directions overstate mastery] → one existing ordered ladder with named direction per rung, no independent-direction claim; source and physical-suitability checks for both.
- [Shared dirty work overwritten or exact inventory clobbered] → compare live working tree before each batch, preserve other registrations/hashes, coordinate ownership and allocate append orders from the actual inventory.
- [False-positive checksum refresh] → add hashes only for approved new resources and required own labels, do not bless unrelated drift or regenerate frozen baselines.
- [Diagrams communicate force or wrong stage] → explicit per-rung contract, focused regression tests, phone-size PL/EN inspection and independent content review.

## Migration Plan

No schema migration. Bundle each approved batch's resources, registrations, vocabulary/icons/labels, diagrams and new tests together. Verify additive reseeding against old data and interruption/re-entry. Any later rollback must retain seeded identities referenced by history; never delete training/content rows or reset the DB to remove catalogue entries. Distribution is separate scope.

## Open Questions

No user-scope question remains. Full sources for shaping back-up, paw targeting and safe U-turn teaching, exact bilingual wording and final per-rung visual IDs remain explicit apply-time editorial gates. Simulator availability, existing dirty-work ownership and resource inclusion are verified at apply time.
