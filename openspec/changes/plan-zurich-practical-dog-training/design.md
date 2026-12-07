## Context

The canton Veterinäramt's [three-page objectives document](https://www.zh.ch/content/dam/zhweb/bilder-dokumente/themen/umwelt-tiere/tiere/veterinaeramt/hunde/rev--huv-2025/lernziele_praktische_hundeausbildung250321.pdf) (dated 25 November 2024, read in full) identifies 16 dog-performance outcomes selected by the owner. It also defines human learning goals, optional `*` goals, ongoing instructor learning checks and **no final practical exam**. The [current canton page](https://www.zh.ch/de/umwelt-tiere/tiere/haustiere-heimtiere/hunde.html) says the practical course needs at least six lessons with an authorized instructor, who documents and confirms achievement. These are legal/educational source facts, not a licence for the app to certify anyone.

The app already has `name`, `look`, `sit`, `down`, `stay`, `come`, `leash`, `drop`, `muzzle` and `u-turn`. Relevant current endpoints are shorter than the Zurich targets: `stay` 10 seconds, `come` 5 metres, `leash` 20 steps, and `muzzle` 3 seconds (plus two walking steps). Reuse their instructions where accurate, without inflating their mastery to an official threshold. The catalogue's progress is per dog × exercise × environment, with five-rep verdicts and raw offline history.

## Goals / Non-Goals

**Goals:** make all 16 selected outcomes understandable and practisable in PL/EN; reuse existing exercises honestly; add source-backed microsteps for actual gaps; maintain voluntary welfare and distinct social scenarios; show the official goal number and source version without implying legal accreditation.

**Non-goals:** replacing any canton-required lesson or instructor, recording official pass/fail, editing the AMICUS register, a network/live-regulation service, making food the only reward, a new cross-exercise mastery axis, real-world exposure to uncontrolled groups/dogs, or changing the existing nine-exercise change's thresholds or raw rows.

## Decisions

### 1. Catalogue exercise dots, not a course explainer

Keep a compact offline map of official Zurich goal codes to relevant catalogue exercise IDs only; it exists to drive catalogue markers and is not a separate screen. In the existing catalogue, show a small red dot on each linked exercise card with visible PL/EN text **“Cel kursu: przygotowanie” / “Course-goal practice”** and an accessibility label saying it prepares for a required Zurich goal. The dot marks relevance, not certification, pass state or a lock. No goal-condition checklist, legal explainer page or repeated course disclaimers; normal exercise-owned welfare/safety copy stays in place. Official course assessment remains outside the app; an owner may practise an exercise independently.

The 16 mappings to be checked in both languages before implementation:

| # | Official dog goal | Existing honest preparation | Planned gap / boundary |
| --- | --- | --- | --- |
| 1 | `1.1.1` attention to handler on signal | `name`, `look` | Attention need not mean forced eye contact. |
| 2 | `1.3.1` first play-end cue; safe play/no crowding even while toy held | `drop` helps with release, but is not play ending | New `play-end`; include owner-side play rules and arousal management. |
| 3 | `3.1.1` accepts a chosen reinforcer in the appropriate training setting | Existing reward guidance | Owner-side educational practice: food, play/toy **or** marker; never require eating. No scored dog exercise merely for accepting food. |
| 4–5 | `3.2.1–2` sit/down with at most one cue repetition and at most low distraction | `sit`, `down` cue rungs | Explain that initial cue + at most one repeat is the canton ceiling; existing one-cue successes are sufficient practice, not official certification. |
| 6 | `3.2.3` stay at least 60 seconds in a freely chosen position | `stay` currently 10 seconds, sit-led | New `stay-60`; preserve freedom of posture, shape duration safely. |
| 7 | `3.2.4` reorient to handler on signal with low distraction | `name`, `look`, `u-turn` | Guide maps these honestly; no assumed forced look or unsafe trigger exposure. |
| 8 | `3.2.5` direct recall from at least 15 m, remain by handler, at most one repeat | `come` currently 5 m on long line | New `recall-15m`; controlled safe distance and a voluntary stay at the end. |
| 9 | `3.2.6` move to the other side of handler on signal, at most one repeat | loose-lead and U-turn foundations | New `side-switch`; never pull the lead or cross into traffic. |
| 10 | `3.3.1` 50 m on a slack lead at low distraction | `leash` currently 20 steps | New `loose-lead-50m`; measure route in controlled space, stop rather than dragging. |
| 11–15 | `4.2.1a–e` pass person, pass handler with seated dog, pass jogger, stay calm when owner greets person, prepare for a moving group ≤5 | `leash`, `u-turn`, `wait` are foundations only | Five **independent** practice IDs: `pass-person`, `pass-seated-dog`, `pass-jogger`, `greeting-calm`, `pass-moving-group`. In each, dog remains on far side with slack lead; use consenting helpers, distance and an exit, never forced proximity. The seated dog belongs to another handler; the greeting is the owner's. The group exercise practises an open-lane pass alongside helpers moving on one side, not entry into the group. |
| 16 | `5.1.1` voluntarily keep muzzle in for ≥10 s without avoidance | `muzzle` currently 3 s; brief fastening/two steps are different skills | New `muzzle-10s`; distinguish voluntary nose-in duration from fastening, fit and supervised use. Stop at withdrawal. |

The optional `3.4.1*` toy-release goal (`drop`) and `4.3.1*` relaxation goal are **not** added to the required 16; `1.4.1*` handling is optional too. The owner/human goals are important course content but not represented as another dog-performance score.

### 2. Additive exercise IDs, existing domain policy

The **eleven approved-for-planning IDs** above are the complete proposed implementation scope, split into six non-encounter and five encounter entries. They are independent, freely accessible exercise entries, not prerequisite gates or a claim that all dogs must finish all rungs. Their exact rung copy, location, setup and welfare wording are **not yet approved**. Before bundling, read full reward-based teaching sources for each distinct method, draft original aligned PL/EN instructions and troubleshooting, map claims to source passages, and review one-rep/one-criterion feasibility. The official objectives document is the threshold source only. If a safe method for any ID cannot be verified, pause its batch and bring the exact blocker/scope choice back to the user rather than silently dropping that ID or inventing an exposure protocol. Avoid placing a failure marker or a demand to finish five reps after distress.

Why independent IDs for `4.2.1a–e`? One ordinal ladder would make a calm jogger pass depend on completing a seated-dog encounter and would imply mastery transfers automatically. Independent goals preserve per-exercise/context progress. Why new IDs for longer duration/distance? Extending an existing ladder changes the meaning of its last rung and its environment roll-over for already-trained dogs. New IDs keep historic step IDs and progress stable. A later proposal could unify them only with an explicit compatibility design.

### 3. Controlled setup before public exposure

These encounter exercises do not prompt owners to seek strangers, dogs or crowds. Owners may practise independently with consenting familiar helpers, safe distance, slack lead, far-side positioning and a retreat path; increase only one variable at a time after calm attempts. Any scenario can be skipped. For the moving group, helpers move together on one side of a broad route; the handler/dog pair uses the adjacent open lane, dog on the handler's outside away from people. No ring, squeeze corridor, approach from behind or blocked exit. Sudden pain/behaviour change → veterinarian first; bite-history aggression or escalating guarding → certified behaviour professional, not self-directed close encounters. Follow the project's no-aversive/no-error-marker rules. The group exercise teaches safe alongside practice and does not claim that the official through-group endpoint has been achieved.

### 4. PL/EN, diagrams and verification

Preserve German official IDs/thresholds as untranslated identifiers, but write owner-facing copy in PL and EN. Ensure `15 m`, `50 m`, `60 s`, `10 s`, “at most one repetition” and “moving group of at most five” have identical meaning in both. Use the existing native illustration and gear vocabulary where honest; add a small motion only where a current diagram would contradict the new rung. Check all content bytes against the additive checksum ledger and the existing resource-key equality test. No blanket edit to existing translations. UI checks include phone size, both locales, large text, interrupted/re-entered set and point-of-use safety.

### 5. Owner-approved follow-up: visible exercise arc, compact welfare warning

Current `SetView.swift` renders `StepRail`, the full entry-owned `safety`, separate global `SafetyNotice`, then the step card/setup/reps/note/gear/criterion; `names.description` appears only in the bottom collapsed “About exercise” disclosure. The eleven safety paragraphs are roughly 500–1300 characters, while descriptions are roughly 120–190. Merely moving those short descriptions does not meet the owner's request.

For **each of the exact eleven IDs**, draft a compact, aligned PL/EN overview (normally three short sentences): **start/setup → handler and dog practice/progression → finish/final aim**. Explain what the exercise looks and feels like as a whole, not just its title or current rung; distinguish an individual voluntary attempt's ending from the longer target and never suggest finishing through distress or completing five reps compulsorily. Reuse and enrich `names.description`; no new overview schema is needed for this compact prose arc. Do not reproduce the rung ladder, invent methods or change criteria. Visible on the normal session scroll surface above the current-step card, without opening “About exercise”, another screen or an extra Start tap; do not repeat the same description in the bottom disclosure. At large text it may scroll rather than fit one viewport.

Keep an immediately visible concise **exercise-specific** safety summary before actionable rep controls: voluntary stop triggers (including refusal/withdrawal/freezing/distress) and its relevant professional referrals. The visible overview carries the exercise's essential starting setup and route/exit constraint. Suspected pain/sudden change still routes to a vet first; bite-history aggression/escalating guarding and any applicable severe-anxiety/reactivity guidance still route to the appropriate certified behaviour professional rather than DIY exposure. No professional route may exist only in collapsed text. Preserve every reviewed full `safety` paragraph verbatim in a clearly labelled one-tap disclosure; expanding/collapsing must never score a rep, gate practice or discard a set. No acknowledgement checkbox, missing-help state or requirement to exhaust DIY steps before referral.

Use one small optional localized `safetySummary` content field, paired PL/EN and populated for all eleven new entries, to separate reviewed concise copy from the existing full detail. Do not truncate/split safety strings heuristically. Old entries without it retain their full visible safety text and current behaviour; validators reject incomplete localized pairs for supplied summaries. This is bundled content compatibility only, not a SQLite/schema migration. Update only changed resource hashes in the existing checksum ledger. Keep the generic `SafetyNotice` as a separate compact, visible educational/not-professional-care scope boundary on session screens: do not remove its requirement or bury it in the details, and avoid repeating exercise-specific paragraphs there. Keep existing non-Zurich notices unchanged unless a minimal shared rendering adjustment is necessary to retain that boundary.

Use native disclosure semantics, localized title and expanded/collapsed state, an accessible touch target (at least 44pt) and sensible VoiceOver order: overview, immediate safety/scope, details control, current-step content and scoring. Full details remain readable/scrollable offline in both locales and at Accessibility L, without clipping or losing the rep controls. Scope excludes typography redesign, foundation-content rewrites, progress/domain/DB changes and new teaching methods.

## Delegation Plan

**Current follow-up scope:** the original batches below are implemented (see completed tasks and notes); their original planning/approval statements are historical, not outstanding gates. The owner has approved decision 5's UX direction. One read-only independent reviewer checks the follow-up artifacts and paired copy before implementation. Do not add another approval loop for this direction; any new review-driven scope/fix still needs owner selection. Implementation stays in the current session per the owner's standing instruction not to delegate to Flash Next, and proceeds sequentially because content, checksums, session view and tests share dependencies; no overlapping writers or recursive delegation. Finish with independent read-only review and targeted verification.

Planning owns OpenSpec artifacts only. An independent **read-only reviewer** checks this plan before the user approves implementation. Implementation is sequential because goal content, manifest, illustrations, localized strings and checksum tests share files: first the 16-goal educational map; then six non-encounter gaps; then five controlled encounter IDs, each with an independent bilingual copy/welfare gate and targeted tests. One implementer owns each sequential batch; no overlapping writers or recursive delegation. A final independent reviewer checks welfare, source fidelity, data preservation and release readiness. The user explicitly asked for a plan now and implementation later; **do not start application changes under this proposal without a later approval**. No Flash Next delegation is authorized by the current request.

## Risks / Trade-offs

- [Regulation evolves] → source date and official link visible; recheck the canton page/PDF before copy approval and release; do not ship a guessed legal status.
- [App appears to certify a mandatory course] → no app pass state or certificate, prominent instructor/course distinction, no automatic checklist completion.
- [Longer end goals encourage unsafe repetitions] → small voluntary increments, refusal stops, no requirement to finish a set in one outing.
- [Five social contexts are unsafe or impossible to stage] → owners can skip them; optional practice uses consenting familiar helpers, far-side/slack-lead rule, distance/exit and the open formation above. Professional routing is for risk cases, not a general prerequisite to ordinary practice.
- [Eleven IDs grow the catalogue] → the user chose all eleven in the plan; keep one educational entry point, implement in sequential source-reviewed batches, and reuse existing primitives rather than duplicating foundation copy.
- [New learning-goal content schema] → one typed, versioned bundled resource with validation; no SQLite schema change, no persistent legal checklist.

## Migration Plan

Add resources and optional navigation; use existing idempotent content seeding for new exercise/step IDs, never reset/overwrite a database or rewrite old migrations. Test upgrades from a synthetic pre-addition file-backed store with two dogs, history, a partial set and a completed pending-choice set; reopen and reseed twice; assert old raw rows/IDs unchanged and only normal lazy writes after opening a new exercise. Rollback must not delete seeded exercise IDs if history references them. A content-only removal of the guide must leave raw training rows intact.

## Open Questions

- The training-method sources and full PL/EN copy for play ending, reward choice, timed/distance extensions and all five controlled encounter setups require a separate editorial evidence gate; no source here yet endorses those exact ladders.
