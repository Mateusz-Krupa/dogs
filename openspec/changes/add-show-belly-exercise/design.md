## Context

`CatalogueManifest` registers 12 exercises and corresponding troubleshooting resources. `down` teaches chest/elbows to the floor, not belly exposure. The current `Pose` vocabulary has neither side-lying nor belly-up. `MotionByExercise`, `LureStages` and `StepDiagramMarks` supply static diagrams and food/hand/voice stages. `ContentSeeder` already adds exercises/steps with stable-ID upserts; adding content needs no migration.

The dirty working tree includes `clarify-training-safety-and-privacy`: its optional bilingual `CatalogueEntry.safety`, validator and point-of-use notice must remain that change's responsibility. This proposal consumes that existing contract; if absent or under concurrent modification at apply time, pause for coordination rather than duplicate it. Current catalogue order and diagram count tests pin the pre-addition inventory.

## Goals / Non-Goals

**Goals:** one optional, source-supported PL/EN trick; recognisable diagrams; safe gradual criteria ending in a cue-only brief belly reveal; ordinary offline sessions and preserved history.

**Non-goals:** full roll-over, duration/stillness on the back, restraint, belly touching, clinical handling, trust/submission claims, new navigation/categories, changed progression/environments, existing-exercise rewrites, publication.

## Decisions

### 1. Add an ordinary exercise, not a special training mode

Use ID `belly-up`, category `advanced`, sort order 12 (after current entries 0–11), `requires: ["down"]`, gear `treats` and `mat`. Append both exercise and mistakes registrations without changing existing relative order. Names are content (“pokaż brzuszek” / “show your belly”), not UI keys. Existing exercise route, controls, advice-only prerequisites and seed path do the rest. Reject a new tricks category or care routine: both add machinery or wrong scoring semantics for one requested skill.

### 2. Six short, observable rungs with no forced hold

Draft the following paired criteria before bundling; wording must pass source/copy review:

| Ordinal | Trained behaviour | Diagram stage / pose |
| --- | --- | --- |
| 1 | From a comfortable down, voluntarily shift weight onto one hip following a small food lure. | lure / down |
| 2 | Voluntarily lie on the preferred side following that lure. | lure / side-lying |
| 3 | From the side, voluntarily turn far enough for the belly to face upward briefly; no opposite-side finish or timed hold. | lure / belly-up |
| 4 | The same brief belly reveal following an empty hand; reward comes from the other hand. | empty-hand / belly-up |
| 5 | One cue, a short quiet pause, then the learned gesture; same brief reveal. | empty-hand + explicit voice / belly-up |
| 6 | One cue alone produces a brief belly reveal within three seconds, with no gesture. | verbal / belly-up |

Thus `LureStages` boundaries are 3 / 5. Reward successful movement; let the dog return to a comfortable side/down before eating, without restraining or placing food in an inverted mouth. The final cue-only criterion is a scoring boundary, not a demand to stay upside down. If unsuccessful, silently reset and make the next attempt easier; do not copy existing no-treat correction sequences or add an error marker. Stop at withdrawal or discomfort, even mid-set. Five reps define a completed set, not an obligation to finish one sitting; never auto-complete a safety-stopped set.

Troubleshooting covers getting up instead of shifting, stopping at side-lying, following only visible food, and withdrawal/new discomfort. Describe possible causes tentatively, not as diagnoses; fear is never overcome by more insistent luring. Use preferred comfortable direction, soft nonslip ground and sufficient space. Do not advise this trick near other dogs; the environment selector stays freely available and existing domain generalization remains unchanged, not an exposure checklist.

### 3. Visible welfare boundary and evidence before copy

Use the current `safety` field so every step and resumed entry says the trick is optional, never push/flip/hold/pull paws, allow immediate withdrawal, stop with tension/fear/pain and seek a vet for suspected pain or sudden movement change. Bite-history aggression or escalating guarding routes to a vet/certified behaviourist, not DIY practice. Do not imply belly display means consent to touch or proof of calm/trust/submission. No exam, belly rub or handling requirement.

`sources.md` records pages actually read and their limitations. During apply, create `content-review.md` with complete original PL/EN exercise + mistakes drafts, field-to-source mapping, the product adaptation (brief back exposure rather than a full roll), aligned locale dispositions, and actual new-file hashes after bundling. Independent read-only reviewer checks welfare, feasibility and both languages before resource writes. Present numbered findings; only user-selected fixes are applied, and obtain approval of the resulting copy before bundling. This is editorial review, never veterinary endorsement. If the proposed progression cannot be supported safely, report the narrow blocker rather than fill gaps with invented claims.

### 4. Small native diagram extension

Add `Pose.sideLying` (`side-lying`) and `Pose.bellyUp` (`belly-up`) as additive raw IDs and draw them in the current `DogPoseGlyph` style. Add one food-led curved `StepMotion.bellyUp` (`belly-up`) with a matching `MotionByExercise` entry. Step pose overrides distinguish the rungs. Use existing filled → hollow → absent dot and fading lure-arrow policy; the voice appears on rung 5 and verbal rung 6, not earlier. No contact/handling dot, restraining hand, animation framework or rotated ordinary down passed off as a new pose. Keep any new drawing helper focused if `DogPoseView` would exceed the file-size guideline.

Update exact-inventory expectations only for the two new resources, exercise ID and motion vocabulary. Check both new pose paths render, marks parse and the six diagram stages agree with actual copy. Preserve every old mapping and glyph.

### 5. Additive seeding, not a migration

Use `ContentSeeder.seed` unchanged. Verify a file-backed store seeded from the pre-addition inventory, with synthetic two-dog/multi-context history, a partial set and a completed pending-choice set, survives reseeding with the new exercise and a reopen. New content rows are permitted; old training rows and IDs must be identical. Repeat seeding to check idempotence. Opening `belly-up` may create its normal lazy position/empty active set; do not promise write-free navigation. Its reps/progress must not alter `down`, another dog's records or another environment's mastery. No stored verdicts or database reset.

## Delegation Plan

1. **Planner / GPT-6.1 Sol:** this change's artifacts only. Independent **reviewer** performs a read-only plan gate; present stable IDs and wait for user selection/implementation approval. No subagent redelegation.
2. **Build / Flash Next via `/opsx-apply add-show-belly-exercise`:** one sequential owner checks shared-file ownership → sources/drafts/copy gate → content/registration/diagrams → tests/inspection. These edits share vocabulary, tables and checksum files; parallel writers would add conflict risk without useful speedup. Return scoped changed files, exact checks and unresolved issues; no recursive implementation agents.
3. **Independent reviewer:** read-only final content/code/data-safety review; user selects findings before changes. Rerun only affected checks after selected fixes.
4. **Planner:** reflection and memory proposal before any separately requested CLI archive. No durable memory promotion without approval.

## Risks / Trade-offs

- [Back position is physically unsuitable or worrying for some dogs] → optional brief reveal, preferred direction, no hold/force, visible stop/referral boundaries and permission to abandon a set.
- [Roll-over references mistaken for an endorsement of this exact trick] → ledger separates supported mechanics from product adaptation; no copied text, logos, trust claims or clinical promises.
- [Diagram contradicts empty-hand or verbal copy] → explicit 3/5 stage boundaries and per-rung contract tests plus phone-sized inspection.
- [Safety prerequisite is uncommitted shared work] → verify and coordinate before apply; do not reimplement it or overwrite other changes.
- [Broad checksum refresh hides unrelated edits] → add only new-resource digests and preserve current/frozen baselines; report unrelated existing drift separately.

## Migration Plan

No schema migration or existing step-ID changes. Bundle the two new resources, vocabulary and diagrams together; verify seed/reseed preservation. A later rollback must retain seeded content identities referenced by any new history; do not delete rows or downgrade/reset storage to remove the catalogue entry. Release/build upload is separate scope.

## Open Questions

No remaining user-scope ambiguity. Exact bilingual wording remains subject to the source-backed copy gate; simulator availability and current shared-file ownership are verified at apply time.
