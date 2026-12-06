# Bounded content and evidence ledger (task 1.3)

Scope: the approved R-1/R-2/R-4/R-5 fields plus the direct symptom-to-cause and
unsafe-guarantee inventory of bundled content and UI. This ledger records the
exact current bytes' meaning, the approved new copy, and the source used to
verify the fact. Facts were verified by reading the cited page; no protected
article text is copied or closely paraphrased — every shipped sentence is
original app wording that states a verified fact or an action.

## 0. Ownership and before state (not assumed from git HEAD)

Captured before any edit on 2026-11-09 (`git status` verified; HEAD
`3c0e69a4`, branch `main`). Pre-existing dirty/untracked files owned by the
release/care/workflow work were left untouched; this change adds only the
scoped files listed in `changed-files` below.

| Path | Before SHA-256 | Owner of current state |
| --- | --- | --- |
| Pettrainer/Resources/Content/care-care-nails.json | df21184738b817c8a6f9379de169397227aebcc690ea54421117986992217a08 | committed content (this change edits) |
| Pettrainer/Resources/Content/care-care-coat.json | 13691d692cd173c8854b85f9de6cdb542272da55a31639cb0af4eb7f436037bb | committed content (this change edits) |
| Pettrainer/Resources/Content/behaviour-alone.json | 193acf85fb42e2603d4454945d80024d2ff57129bea263761c53c438aed90de7 | committed content (this change edits) |
| Pettrainer/Resources/Content/behaviour-reactivity.json | 8fa6eff631fe51dfdb542c551ab612bd80a3fe2923da473cb43cdc1c98faf089 | committed content (this change edits) |
| Pettrainer/Resources/Content/behaviour-traffic.json | a90257586196a86e4e633c29ae99e5152a3b300e427b52c64ef92c45683717ac | committed content (this change edits) |
| Pettrainer/Resources/Content/behaviour-bolting.json | 9c38b96ee5c4be1363a20df74eb5eda1350705cbff28ecfc3c7b00ceb25ebb40 | committed content (this change edits) |
| Pettrainer/Resources/Content/exercises-drop.json | 12243f2cbca7693c4dbc7b8e0d0e58415f4e47daa878272133787da5691dda3e | committed content (this change edits) |
| Pettrainer/Resources/Content/exercises-handling.json | 3c5377d808b5aac508b41d845f4602ae523562f3ead90e4c768ac7ac216c4c4c | committed content (this change edits) |
| Pettrainer/Resources/Content/exercises-wait.json | 13a3cd818c918af4340a062b568b267c30c8d4ad06fbcdf0999c5aa4b54f027c | committed content (this change edits) |
| Pettrainer/Resources/Content/mistakes-drop.json | f59a00a200bb790421c53e2441987f3037ebe9fc5d80e88a7054c1e86fe28460 | committed content (this change edits) |
| Pettrainer/Resources/Content/behaviour-bed.json | df9d21d9bb90d5346969d376436a0f62f5d10e9bfd1a94186fd8be3e0f340e5b | committed content (this change edits) |
| Pettrainer/Resources/Localizable.xcstrings | 8ea4caf0c8c2d48dc7fcf582267ca05d3b2413ce5b47a175ba1cd6c2ed9acc15 | dirty from release work (audit 1/2/3 keys) — this change only adds keys |
| Pettrainer/Features/{Session/SetView,About/AboutView,Problems/ProblemView,Nosework/NoseworkView}.swift | see scoped-before.txt | About/… untracked from release work; edits are additive |
| Pettrainer/App/PublicConfig.swift | 9f2592954d5f4c18dc47fc34e06129b63966323a700d4059f940e4de6a4f9d4b | untracked from release work (audit 1) |
| PettrainerTests/{ContentChecksums,AboutIsolationTests,CareContentTests,ContentValidatorTests}.swift | see scoped-before.txt | dirty/untracked from release work |
| site/index.html | d18ec3535bda68d25d5eac55f195770de7984644a84b4a8c48321ab48f64c564 | untracked from release work — NOT edited (PF-1–PF-8 pending) |

Frozen migration baselines (`openspec/changes/migrate-to-native-swift/baseline/*`)
are never rebaselined by this change.

## 1. Symptom-to-cause inventory (all bundled content + UI labels scanned)

Scanned: 57 content resources (every `pl`/`en` string, nested and list values)
plus UI copy in `Localizable.xcstrings`. Dispositions below are exhaustive for
symptom→cause assertions and directly related outcome guarantees; topic titles
and already-hedged fields are explicitly marked unchanged.

| # | Field | Current wording (abridged) | Modality | Disposition |
| --- | --- | --- | --- | --- |
| I-1 | behaviour-alone `urgent.en` | "…wounds at the exit — that is separation panic. This app cannot fix it: you need a vet (medication is often the floor the work stands on)…" | categorical diagnosis + clinical-need claim | CORRECT (R-2) — see §2.1 |
| I-2 | behaviour-alone `urgent.pl` | "…mogą wskazywać na poważny problem z pozostawaniem samemu…" | already tentative | UNCHANGED |
| I-3 | behaviour-alone `professional.pl/en` | "panika separacyjna to zawsze praca z behawiorystą" / "separation panic is always behaviourist work" | topic-level statement about a condition, plus a routed check ("szukaj bólu" / "look for pain") | UNCHANGED (per design: no global substitution on every mention of a condition) |
| I-4 | mistakes-drop `[0].en.why` | "That is resource guarding." | categorical cause from a symptom | CORRECT (R-2) — see §2.2 |
| I-5 | mistakes-drop `[0].pl.why` | "To sygnał pilnowania zasobów." | hedged (signal) | UNCHANGED |
| I-6 | behaviour-bed `urgent.en` | "…that is escalating resource guarding, not stubbornness…" | categorical cause from a symptom | CORRECT (R-2) — see §2.3 |
| I-7 | behaviour-bed `urgent.pl` | "Jeśli pies warczy… nie próbuj zdejmować go siłą…" | action-only, no cause claim | UNCHANGED |
| I-8 | mistakes-leash `[4].pl/en .why` | "odmowa ruchu może oznaczać ból…" / "can mean pain, illness…" | already tentative | UNCHANGED |
| I-9 | exercises-down `steps[6].en.note` | "Cold and slippery are real reasons" | soft attribution, action-oriented | UNCHANGED |
| I-10 | care-care-checks `stages[2].pl/en` | "to materiał na wizytę" / "material for a visit" | action routing only | UNCHANGED |
| I-11 | care-care-bath `stages[2].en.stop` | "Red skin or itch after a bath means a visit" | cause→action, no diagnosis | UNCHANGED |
| I-12 | puppy-first-exercises `observe[2].pl/en` | "to nie jest zwykły upór" / "that is not ordinary stubbornness" | negative framing, routes to professional | UNCHANGED |
| I-13 | puppy-toilet `observe[3].pl`, `sections[4].pl[2]` | "mogą wskazywać na lęk separacyjny" / "to zwykle sprawa dla behawiorysty" | already tentative (fixed in a previous change, PIT/CONV-004) | UNCHANGED |
| I-14 | nosework `watchFor` lines, `mistakes-*` learning-mechanism lines | "That means scent is leading", "the cue means nothing yet" | training-mechanism statements, not medical/behavioural diagnosis | UNCHANGED (out of bounded scope) |
| I-15 | UI copy `Localizable.xcstrings` (session/care/nosework/problems/about) | no symptom→cause statement found | n/a | UNCHANGED |

UI label review: `problems.sudden` ("Pain can look like disobedience" /
"Ból może wyglądać jak nieposłuszeństwo") is already hedged and routes to the
vet. No diagnostic UI label was found.

## 2. Field-level approved corrections (exact old → new, both locales)

### 2.1 R-2 — `behaviour-alone.json` → `urgent.en` (PL unchanged)

- BEFORE (EN): "First check what you are actually seeing. Howling from minute
  one, drool on the door, house-soiling despite being clean, wounds at the exit
  — that is separation panic. This app cannot fix it: you need a vet
  (medication is often the floor the work stands on) and a behaviourist. The
  training below is only for a dog who whines from boredom yet is calm at home
  on the recording."
- SHIPPED (EN): "First check what you are actually seeing. Howling from minute
  one, drool on the door, house-soiling despite being clean, wounds at the exit
  — this pattern may indicate serious separation-related distress rather than
  mischief. Do not try to fix it with app exercises: contact your veterinarian
  and a qualified behaviour professional, and let the veterinarian decide
  whether medicine belongs in the plan. The training below is only for a dog
  who whines from boredom yet is calm at home on the recording."
- PL: unchanged (already "mogą wskazywać…" + firm dual referral).
- Why: the app must not establish the diagnosis; the clinical-need parenthetical
  is a treatment claim, so it becomes a routed decision ("the veterinarian
  decides whether medicine belongs in the plan"). Urgency stays imperative.
- Source (reread 2026-11-09): VCA "Separation-Related Distress in Dogs"
  (vcahospitals.com/know-your-pet/dog-behavior-problems-separation-anxiety):
  lists vocalising/pacing/salivating/indoor eliminating/exit damage as signs of
  separation-related distress, requires veterinary examination for sudden
  change, and states medication is a veterinarian's determination after
  examination and testing. Fact used: signs can indicate the condition and the
  vet decides on medicine. No sentence is copied.

### 2.2 R-2 — `mistakes-drop.json` → `[0].en.why`

- BEFORE (EN): "That is resource guarding. Prising and chasing make it worse —
  the dog learns they have to defend what they hold."
- SHIPPED (EN): "That can be resource guarding. Prising and chasing tend to make
  it worse — the dog learns they have to defend what they hold."
- PL: unchanged ("To sygnał pilnowania zasobów…" is already a signal, not a
  verdict).
- Why: a growl/flight after a trade is a signal to assess, not an app-issued
  diagnosis; the escalation mechanism is a tendency, not a guarantee.
- Source: general welfare guidance on guarding and punishment of the growl
  (Dogs Trust reactivity/guarding advice; RSPCA reward-based training) — used
  only to verify that forcing/chasing tends to escalate guarding and that the
  growl must not be punished.

### 2.3 R-2 — `behaviour-bed.json` → `urgent.en`

- BEFORE (EN): "If the dog guards the bed — growling, snapping, teeth bared
  when you approach while he lies there — that is escalating resource guarding,
  not stubbornness: do not pull him off by force, call a behaviour professional…"
- SHIPPED (EN): "If the dog guards the bed — growling, snapping, teeth bared when
  you approach while he lies there — that is a sign of escalating resource
  guarding, not stubbornness: do not pull him off by force, call a behaviour
  professional…"
- PL: unchanged (already action-only: "nie próbuj zdejmować go siłą… Skontaktuj
  się z wykwalifikowanym behawiorystą").
- Why: keep the stop and referral identical; attribute the cause tentatively.

### 2.4 R-1 — `care-care-nails.json` → `urgent.pl` and `urgent.en`

- BEFORE (PL): "…Dopóki trening współpracy nie jest skończony, nie prosimy
  nikogo — ani groomera, ani weterynarza „na szybko” — o skrócenie pazurów.
  Jeśli są bardzo długie, plan ustala weterynarz, a nie siła.…"
- SHIPPED (PL): "…Przerwa w treningu nie oznacza odwleczenia koniecznej opieki:
  jeśli pazury są tak długie, że psu przeszkadzają, skrócenie ustalcie z lekarzem
  weterynarii, zamiast czekać na ukończenie treningu współpracy. Wykluczone jest
  tylko szybkie skrócenie „na siłę”. Jeśli są bardzo długie, plan ustala
  weterynarz, a nie siła.…"
- BEFORE (EN): "…Until the cooperative-care training is finished, do not ask
  anyone — not a groomer, not a quick vet visit — to shorten the nails. If they
  are very long, the veterinarian sets the plan, not force.…"
- SHIPPED (EN): "…Stopping the practice is not a reason to postpone care the dog
  needs: if the nails are long enough to get in the dog's way, arrange the trim
  with your veterinarian instead of waiting for the cooperative-care training to
  be finished. What stays out is a quick forced trim, not professional help. If
  they are very long, the veterinarian sets the plan, not force.…"
- Why: the blanket ban could keep a dog in overgrown, painful nails while
  training is incomplete. The retained prohibition is against a forced trim,
  not against professional care. No protocol, dose, sedation plan or waiting
  period is introduced.
- Source (reread 2026-11-09): VCA "Taking the Stress out of Nail Trimming for
  Dogs" — supports that fear must not be pushed through, that a forced/
  restraint-based trim worsens fear, that very long nails are handled by the
  veterinarian rather than by force, and that professional/veterinary
  involvement (including medication decisions) is the veterinarian's call. The
  source's own "until training is complete… do not ask someone" sentence is
  deliberately NOT adopted because this product rule prioritises never delaying
  necessary care; only the verified welfare facts are used, in original wording.

### 2.5 R-2 — `care-care-coat.json` → `professional.en` (PL unchanged)

- BEFORE (EN): "Tight matting, felted hair at the skin, a change in smell or
  skin — a groomer or a veterinarian."
- SHIPPED (EN): "Tight matting and felted hair at the skin are a groomer's job.
  If the skin hurts, if its look or smell has changed, or you cannot tell what
  state the skin is in under the mats, see your veterinarian first."
- PL: unchanged — "Z mocno zbitymi kołtunami zwróć się do groomera. Jeśli skóra
  boli, zmienił się jej wygląd lub zapach albo nie wiadomo, w jakim jest stanie
  pod kołtunami, najpierw skonsultuj się z lekarzem weterynarii."
- Why: PL/EN parity on the referral priority: grooming help versus veterinary
  assessment of skin/pain/unknown condition.
- Source (reread 2026-11-09): VCA "Grooming and Coat Care for Your Dog" —
  severe/extensive tangles warrant professional groomer or veterinary care; if
  a mat has caused skin irritation, the dog should see the veterinarian.

### 2.6 R-2 — `behaviour-reactivity.json` → `now[3].en` (PL unchanged)

- BEFORE (EN): "A basket muzzle at the first hint of a teeth-snap — safety on a
  walk is equipment, not embarrassment."
- SHIPPED (EN): "If the dog tries to bite, make distance and get a behaviour
  professional involved. Ask that professional about a properly fitted basket
  muzzle and about teaching the dog to wear it calmly, in small steps — safety
  on a walk is equipment, not embarrassment."
- PL: unchanged — "Jeśli pies próbuje ugryźć, zadbaj o dystans i skontaktuj się
  z behawiorystą. Zapytaj także o dobrze dopasowany kaganiec koszykowy i
  spokojne przyzwyczajenie psa do jego noszenia."
- Why: EN lacked the referral + fitting + habituation content PL already had.
- Sources: VCA "Muzzle Training for Dogs" (basket type, fit criteria allowing
  panting/treats, help from a veterinary professional/trainer/behaviour
  consultant, gradual stepwise conditioning); Dogs Trust "Teach Your Dog To
  Wear A Muzzle" (basket type, comfortable fit, gradual positive training,
  muzzle does not change how the dog feels).

### 2.7 R-2 — `behaviour-traffic.json` → `now[1].en` and `now[2].en`

- BEFORE (EN, now[1]): "Metro: only once the dog is relaxed at the entrance and
  on the stairs — one station there and back, quietest carriage, free to
  retreat. If that is still too much: take a taxi today. Fight the battle above
  ground."
- SHIPPED (EN, now[1]): "Introduce public transport gradually: start far enough
  from the entrance or platform that the dog stays calm, and shorten that
  distance only step by step. Do not jump from calmly standing on the stairs
  straight into a ride. If the dog shows fear, fall back to a calmer place and
  choose another way to travel."
- BEFORE (EN, now[2]): "Use barriers: a parked car, a bollard, a planter
  between dog and street — they buy psychological distance without physical
  distance."
- SHIPPED (EN, now[2]): "If it is safe, pick a spot shielded from the traffic —
  behind a parked car, for example. A barrier never replaces the distance the
  dog needs to stay calm."
- PL now[1]/now[2]: unchanged (already gradual-from-distance; already states a
  shield does not replace needed distance).
- Why: EN now[2] asserted a barrier substitutes for physical distance, which is
  the opposite safety instruction; EN now[1] read as a fixed ride protocol.
- Sources: Dogs Trust "Understanding a Reactive Dog" (create enough distance,
  use parked cars/fences to block the view, avoid narrow paths, distance is the
  tool) and general gradual-transport/comfort-distance guidance; the retained
  distinction "management reduces exposure, it does not replace distance" is
  consistent with that wording.

### 2.8 R-2 — `behaviour-bolting.json` → `urgent.en`, `now[3].pl/en`

- BEFORE (EN, urgent): "Has an escape onto a road already happened? Physical
  security first — gate, second door, GPS — then a behaviourist. The training
  below supplements the security, it does not replace it."
- SHIPPED (EN, urgent): "Has an escape onto a road already happened? Physical
  security first — a gate or a second door — then a behaviour professional. A
  GPS tracker can help you find a dog that is already loose; it does not stop
  an escape and never replaces a barrier. The training below supplements the
  security, it does not replace it."
- BEFORE (PL, now[3]): "Jeśli pies kiedykolwiek wypadł na ulicę: zabezpiecz
  fizycznie — podwójna bramka, ogrodzenie, adresówka i GPS. Trening idzie po
  zabezpieczeniu, nie zamiast niego."
- SHIPPED (PL, now[3]): "Jeśli pies kiedykolwiek wypadł na ulicę: zabezpiecz
  fizycznie — podwójna bramka, ogrodzenie, adresówka. Lokalizator GPS pomaga
  psa odnaleźć, ale nie trzyma go w domu i nie zastąpi bariery. Trening idzie
  po zabezpieczeniu, nie zamiast niego."
- BEFORE (EN, now[3]): "If the dog has ever made it onto a road: physical
  security first — double gate, fencing, ID and GPS. Training comes after
  security, not instead of it."
- SHIPPED (EN, now[3]): "If the dog has ever made it onto a road: physical
  security first — double gate, fencing, ID. A GPS tracker helps you find the
  dog; it does not keep the dog in and never replaces a barrier. Training comes
  after security, not instead of it."
- Why: PL `urgent` already drew the tracking-versus-prevention line; EN listed
  GPS as physical security in both fields, and PL `now[3]` listed GPS inside
  "zabezpiecz fizycznie".
- Source: published escape-prevention guidance reviewed for this ledger (secure
  fencing/gates/doors as containment; GPS as a recovery aid limited by battery,
  attachment and coverage; microchip/ID as identification, not tracking). Used
  only to verify the containment-versus-tracking distinction.

### 2.9 R-4 — new `safety` field (drop / handling / wait), both locales

New optional root field; step counts, ordinals, IDs, criteria, gear and scoring
are untouched. Full values live in the three JSON files; the recorded intent:

- `exercises-drop.json` `safety.pl/en`: safe dog items only; a dangerous find is
  never handed back; no forcing, no testing of guarding; suspected hazardous
  ingestion or choking = immediate veterinary contact rather than another rep;
  growling over items needs a behaviour professional's assessment.
- `exercises-handling.json` `safety.pl/en`: touch stays voluntary; withdrawal,
  stiffening or pain ends the contact immediately; sudden behaviour change or
  pain starts with the veterinarian; growl/snap/bite-history needs professional
  assessment instead of harder practice.
- `exercises-wait.json` `safety.pl/en`: practice is brief and optional; food,
  water, toileting and sleep are never earned with a cue and never withheld;
  frustration ends the set and the need is still met; a stopped set stays an
  unfinished set (never a fabricated completion).
- Sources: VCA nail-trimming and cooperative-care handling facts already cited
  by the care files; RSPCA welfare-need guidance (proper diet including fresh
  water; protection from pain, suffering, injury and disease; reward-based
  training) — used to verify that basic needs are not contingent on performance.

### 2.10 R-4/R-5 — contradictory drop/wait steps, both locales

- `exercises-drop.json` `steps[0].reps[3]`: "Oddaj zabawkę z powrotem" /
  "Give the toy straight back" → "Oddaj psu bezpieczną zabawkę z powrotem" /
  "Give the dog the safe toy straight back".
- `exercises-drop.json` `steps[1].instruction`: "Oddajesz zabawkę po każdym
  powtórzeniu…" / "The toy goes back every single time…" → qualified to the
  safe practice toy in both languages ("bezpieczną zabawkę" / "The safe toy").
- `exercises-wait.json` `steps[3].pl.note` / `en.note`: the "dostęp zdobywa się
  zostaniem" / "access is earned by staying" rule is replaced by explicit
  unconditional feeding in both locales (brief extra practice, meal always
  given, frustration ends the exercise). Criterion, reps and ordinal unchanged.
- Why: the old wording made a meal conditional on performance, which the basic-
  needs requirement forbids, and the unqualified "give the item back" line could
  be read as returning a dangerous find.

### 2.11 R-3 — shared scope notice copy (String Catalog)

- Five new manual keys, both languages: `safety.noticeTitle` and
  `safety.notice` (the shared card), `session.safetyTitle` (the label above a
  content-owned warning), `about.safetyTitle` and `about.safetyBody` (the
  necessary-care statement). Rendered in About, every problem detail, every
  session step and every nosework detail. Existing `care.disclaimer` (care and
  puppy surfaces) stays in place, so no care copy was renamed.
- Values state: educational material for owners — not a diagnosis, not
  treatment, not a veterinary assessment; sudden change, pain, fear or a bite
  risk needs a veterinarian or qualified behaviour professional; training does
  not replace or delay that help.

## 3. Implemented-byte evidence (task 5.2)

Digests are SHA-256 of the current repository file bytes; `ContentChecksums.swift`
was refreshed for exactly these eleven keys (whole-line replacement). The full
57-entry ledger was rescanned: registered-key set unchanged, zero drift. Frozen
JS-era migration baselines were not touched.

| source | before (ledger digest) | after (current bytes) | current bytes |
| --- | --- | --- | --- |
| behaviour/alone.json | 193acf85fb42e2603d4454945d80024d2ff57129bea263761c53c438aed90de7 | fb470298b85b8d1707fb86495433e984bf7b6abc07a65dea53c9f49dc9fb5b38 | 5619 |
| behaviour/bed.json | df9d21d9bb90d5346969d376436a0f62f5d10e9bfd1a94186fd8be3e0f340e5b | 766c2e1a37b6c5df5da26761a546ffd3ce4ee995ee08e9474f0bf2e24b3e3efb | 5556 |
| behaviour/bolting.json | 9c38b96ee5c4be1363a20df74eb5eda1350705cbff28ecfc3c7b00ceb25ebb40 | 55426ef63b6a2f4907776c672ab1c6536676b98fee132dad20878e13d9a74ac9 | 4951 |
| behaviour/reactivity.json | 8fa6eff631fe51dfdb542c551ab612bd80a3fe2923da473cb43cdc1c98faf089 | d58bfaf486ed3158b4775863e736bd65c99b5937d9acfc72474e6c4adfcc7aa3 | 4740 |
| behaviour/traffic.json | a90257586196a86e4e633c29ae99e5152a3b300e427b52c64ef92c45683717ac | 17eca6e99c3b8f900aee88ee126e8cd6ae46d2a768f7a02148c3a467da2ac641 | 4775 |
| care/care-coat.json | 13691d692cd173c8854b85f9de6cdb542272da55a31639cb0af4eb7f436037bb | 3701236f046194e84375f7c1e4901c8827a8ff2f68f732f8aaaffcf6aa22e9a7 | 6553 |
| care/care-nails.json | df21184738b817c8a6f9379de169397227aebcc690ea54421117986992217a08 | 6dbd4e68ec752fefefcdcfecf6b6fcdf918d3d63498bcf2b6cfd6ec94c2af634 | 7471 |
| exercises/drop.json | 12243f2cbca7693c4dbc7b8e0d0e58415f4e47daa878272133787da5691dda3e | dec6d0ca231ebba8018922ae857763f051f395551102531eaed5439b1f36c51e | 7123 |
| exercises/handling.json | 3c5377d808b5aac508b41d845f4602ae523562f3ead90e4c768ac7ac216c4c4c | 2c3eef6e42700f1404bf2d1efb6a93478a6c22737ae6529e50a983fc5d061704 | 7380 |
| exercises/wait.json | 13a3cd818c918af4340a062b568b267c30c8d4ad06fbcdf0999c5aa4b54f027c | 3858dcb491fbab349c20fb465103a4daf7a945876b3f1c062b8d4f01d277145c | 6754 |
| mistakes/drop.json | f59a00a200bb790421c53e2441987f3037ebe9fc5d80e88a7054c1e86fe28460 | ab5277e65114c766bbb6cbf4a9827665b1ffba39c855c9a1695d0c7b1b2a145a | 933 |

Every `before` value is the digest captured in this session's scoped before-hash
manifest (and equals the ledger line before this change); every `after` value is
the digest of the current file bytes and the current ledger line. The other 46
registered resources were not rewritten: the rescan compares all 57 keys and both
key sets against `CatalogueManifest`.

## 4. Final shipped wording (read back from the implemented files)

The values below are the implemented strings, not the drafts above; where the
draft and the shipped text differ, this section is authoritative.

- `care-nails` `urgent.pl` (§2.4 shipped text above) contains: "Przerwa w treningu nie oznacza odwleczenia
  koniecznej opieki: jeśli pazury są tak długie, że psu przeszkadzają, skrócenie
  ustalcie z lekarzem weterynarii, zamiast czekać na ukończenie treningu
  współpracy. Wykluczone jest tylko szybkie skrócenie „na siłę”."
- `care-nails` `urgent.en` (§2.4 shipped text above) contains: "Stopping the practice is not a reason to
  postpone care the dog needs: if the nails are long enough to get in the dog's
  way, arrange the trim with your veterinarian instead of waiting for the
  cooperative-care training to be finished. What stays out is a quick forced
  trim, not professional help."
- `mistakes-drop` `[0].en.why` now begins "That can be resource guarding."
- `behaviour-bed` `urgent.en` now reads "that is a sign of escalating resource
  guarding, not stubbornness".
- `exercises-drop` `steps[0].reps[3]` / `steps[1].instruction` name the safe toy
  in both locales; `exercises-wait` `steps[3].note` states in both locales that
  the bowl is not conditional on performance and that the meal is given.
- `safety` fields on drop/handling/wait, `safety.notice`,
  `safety.noticeTitle`, `session.safetyTitle`, `about.safetyTitle` and
  `about.safetyBody`: full values live in the three JSON files and
  `Localizable.xcstrings`; their required clauses are pinned per locale by
  `PettrainerTests/TrainingSafetyTests.swift`.


## 5. Deliberately not done

- No global replace of "lęk separacyjny"/"separation anxiety" or condition names.
- No new clinical protocol, dose, sedation plan, waiting period, first-aid step,
  guarantee of outcome, or claim of professional/veterinary endorsement.
- No change to any verdict, threshold, step count, environment order, stable ID,
  persisted schema or progression rule.
- No edits to the public page while PF-1–PF-8 remain unresolved (see
  privacy-facts.md); the site remains byte-identical to its before hash.
- Not copied or closely adapted: VCA article text is licensed and its terms
  forbid rewriting/adaptation; only factual claims were used, in original
  wording.
