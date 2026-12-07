## Why

The owner wants the missing exercises added to the normal catalogue. A small red dot will identify exercises that help practise Zurich-required goals; no course guide, exam checklist or pass state is wanted.

## What Changes

- Add eleven missing PL/EN practice exercises and show a small red dot on catalogue exercises that prepare for a Zurich-required goal. Keep only the compact official-code-to-exercise map needed for those badges; do not add a separate course-information screen or exam checklist.
- Reuse `name`/`look`, `sit`, `down`, `stay`, `come`, `leash`, `drop` and `muzzle` where their current criteria genuinely apply. Plan **all eleven additive, freely accessible exercise IDs**: six missing non-encounter skills (play ending, side change, longer stay/recall/loose lead, voluntary 10-second muzzle hold) and five independent controlled encounter scenarios. Implement in sequential, reviewed batches; do not pretend 16 legal goals require 16 duplicate exercise IDs. An unsourced or unsafe rung pauses its batch for a user scope decision, not silent omission.
- Show a small red dot on catalogue exercises linked to required Zurich goals, paired with a visible/accessibility label “Cel kursu: przygotowanie” / “Course-goal practice”. It indicates practice relevance only; the exercise itself is not legally mandatory and does not certify a goal.
- Present reward acceptance as accepting an **individually suitable reinforcer** (food, toy or marker in the training setting), not mandatory food consumption. Treat the five passing/greeting cases as distinct observable outcomes under the shared requirement to keep the dog on the far side and the lead slack.
- Preserve the existing five-rep set/verdict policy, per-dog/exercise/environment progress, raw history, offline operation and unrestricted access. Add no legal-pass boolean, account, cloud service, certification or automatic course completion.
- **Owner-approved follow-up (after the eleven exercises shipped):** make each new exercise understandable from opening through finishing by promoting a concise PL/EN `names.description` overview onto the normal session screen. Replace the full-height warning presentation with an immediately visible exercise-specific stop/referral summary plus a one-tap disclosure containing the complete reviewed safety text. Retain the separate educational scope boundary compactly. No extra screen, Start tap, content gate, changed step criteria or DB migration; see design decision 5 and follow-up tasks.

**Non-goals:** replacing the six-lesson course or its instructor assessment, issuing the official learning-control form or AMICUS entry, making instructor attendance a prerequisite to ordinary practice, testing in uncontrolled crowds/near reactive dogs, training through fear or pain, changing existing verdict thresholds, or treating optional `*` objectives (toy release, handling, relaxation) as mandatory. No implementation is authorized by this proposal alone.

## Capabilities

### New Capabilities

- `zurich-practical-preparation`: Compact goal-to-exercise mapping for catalogue markers plus welfare-safe PL/EN practice exercises.

### Modified Capabilities

None. Existing exercise/progression requirements and the `approved-bilingual-copy` spec are reused, not relaxed.

## Impact

- Later implementation would touch `Pettrainer/Content/`, bundled PL/EN resources and their checksum ledger, relevant `Pettrainer/Features/`/`UI/` surfaces, and focused unit/UI tests. The plan prefers additive IDs/content to rewriting mastered steps; any proposed existing-ID extension needs a separately reviewed progress-compatibility analysis.
- No database migration is assumed. A persisted goal checklist or official pass state is explicitly out of scope; any future request for it requires a separate schema/privacy proposal.
- Authority: [Veterinäramt Zürich, *Lernziele praktische Hundeausbildung § 13 HuV* (25 November 2024)](https://www.zh.ch/content/dam/zhweb/bilder-dokumente/themen/umwelt-tiere/tiere/veterinaeramt/hunde/rev--huv-2025/lernziele_praktische_hundeausbildung250321.pdf) and the [current canton dog-training page](https://www.zh.ch/de/umwelt-tiere/tiere/haustiere-heimtiere/hunde.html). The former describes ongoing learning checks, **no final practical exam**, and optional goals marked `*`; the latter requires at least six lessons with an approved instructor and describes the official confirmation. Recheck these primary sources before shipping legal-facing wording.
