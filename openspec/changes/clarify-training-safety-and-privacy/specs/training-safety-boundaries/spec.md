## ADDED Requirements

### Requirement: Symptom attribution is tentative in both languages

Training content and UI SHALL NOT diagnose separation anxiety or another medical/behavioural cause from observed symptoms. Symptom-based explanations SHALL use tentative language and direct assessment to appropriate professionals. Topic names, already tentative statements and professional referrals MUST NOT be removed merely because they mention a condition. Uncertainty about cause MUST NOT weaken urgent action.

#### Scenario: Separation-related signs are described
- **WHEN** an owner reads the alone card in PL or EN
- **THEN** signs can indicate a separation-related problem, not establish a diagnosis, and severe distress or injury clearly routes to veterinary and qualified behavioural help instead of app exercises

#### Scenario: Another symptom-to-cause assertion is found
- **WHEN** the bounded review identifies a categorical cause assertion in bundled content or UI
- **THEN** its exact field and both locales are recorded with source evidence, the approved correction is tentative in each locale, and unrelated topic labels are preserved

### Requirement: Training never delays necessary professional care

Care guidance SHALL distinguish stopping practice from delaying needed veterinary assessment or treatment. Necessary nail care SHALL be planned with the veterinarian when the dog cannot safely tolerate it; completing the app's cooperative-care practice MUST NOT be a prerequisite. The app SHALL NOT introduce force, medical protocols, doses or unsupported waiting periods.

#### Scenario: Nail practice is not yet tolerated
- **WHEN** the owner reads the nail warning in either language
- **THEN** practice stops at distress/pain, necessary care is discussed with the veterinarian, and no wording prohibits seeking veterinary nail care until training is completed

### Requirement: Selected safety boundaries agree across languages

PL and EN SHALL convey equivalent safety actions and uncertainty for the selected alone, coat, reactivity, traffic and bolting corrections. Every changed welfare field SHALL have an explicit paired-locale disposition and supporting source check.

#### Scenario: Coat pain or skin change is described
- **WHEN** the coat referral is read in either locale
- **THEN** pain, changed skin/smell or uncertain skin condition under mats directs veterinary assessment first, distinct from routine groomer help

#### Scenario: Muzzle or transport advice is read
- **WHEN** the revised reactivity or traffic instructions are read in either locale
- **THEN** muzzle advice includes appropriate professional fitting/habituation guidance, transport introduction stays gradual and within comfort, and a visual barrier never substitutes for needed safe distance

#### Scenario: Escape prevention is read
- **WHEN** bolting guidance mentions GPS in either locale
- **THEN** tracking is distinguished from physical escape prevention and does not replace barriers/security

### Requirement: Educational scope is visible where guidance is used

The app SHALL present a localized educational/non-veterinary scope notice according to the design's coverage matrix: About, existing care/puppy surfaces, every problem detail, exercise session and nosework detail. The public page SHALL provide separate bilingual safety-scope information. Notices SHALL NOT claim immunity from liability, replace specific urgent advice, require acknowledgment, gate content, save reading state or require networking.

#### Scenario: Direct navigation bypasses a hub
- **WHEN** an owner opens a problem, exercise or nosework activity directly in PL or EN
- **THEN** scope information is readable before actionable instructions without opening another screen or a collapsed disclosure

#### Scenario: Advice is read offline
- **WHEN** About or a guidance notice is read without connectivity
- **THEN** the complete notice remains available, no acknowledgment or upload occurs, and content remains accessible

### Requirement: Sensitive exercises carry content-owned safety on every step

Drop, handling and wait SHALL carry bilingual exercise-owned safety text visible before instructions on every step, including resumed steps. The optional exercise safety field SHALL accept absence for other exercises and reject a present malformed, null, empty or incomplete-locale value. Clinical/training safety wording MUST NOT be implemented as hardcoded exercise-ID branches in UI.

#### Scenario: Drop is opened without the puppy guide
- **WHEN** any drop step is opened directly or resumed
- **THEN** the owner sees that practice uses safe dog items, dangerous finds are never returned, guarding is not tested/forced, and suspected dangerous ingestion or choking requires immediate veterinary contact rather than training

#### Scenario: Handling begins with a painful or unsafe dog
- **WHEN** any handling step is displayed
- **THEN** local safety text advises stopping at distress/pain and seeking appropriate veterinary/qualified behavioural help for sudden change or bite-risk red flags rather than harder practice

#### Scenario: Optional safety is parsed
- **WHEN** existing content lacks the field or a fixture supplies invalid present safety content
- **THEN** absent safety remains compatible and each invalid present value produces a typed content-validation failure rather than dropping the warning silently

### Requirement: Basic needs remain unconditional

Bowl practice SHALL be brief and optional and SHALL NOT condition food, water, toileting or rest on command performance. Frustration SHALL end the practice without withholding the meal. This safety rule MUST NOT redefine set completion or change progression thresholds.

#### Scenario: Bowl practice is unsuccessful
- **WHEN** the owner reads the wait safety and bowl step in either locale
- **THEN** access to the meal is not earned by repeated compliance, practice can stop while basic needs are met, and an unfinished set remains unfinished

### Requirement: Corrections preserve offline progress and content provenance

Stable IDs, step/stage counts, five-rep verdicts, environment rules, raw history and per-dog progress SHALL remain unchanged. Reading notices in an existing partial or choice-pending session SHALL NOT mutate it. Current checksum updates SHALL be limited to approved changed resources, with before/after provenance and full registered-key verification; frozen historical migration baselines MUST remain unchanged.

#### Scenario: A partial session is re-entered
- **WHEN** an existing partial or choice-pending session is reopened and its safety notice read
- **THEN** recorded reps, pending choice and position remain intact with no replay/reset; ordinary initialization of a never-used exercise is not falsely described as write-free

#### Scenario: Corrected content is bundled
- **WHEN** the loader reads revised content offline
- **THEN** bundled bytes match the current checksum ledger, its registered key set is unchanged, and unaffected/historical fixtures are not rebaselined
