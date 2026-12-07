# Zurich goal-practice marker and exercise copy record

**Status: implemented in the ordinary catalogue.** This file records the official-code mapping and
the reviewed PL/EN exercise copy. The user-facing UI is the exercise catalogue, not a course guide.
Markers mean preparation only, never proof of an official goal.

## D. Owner-approved session UX copy — copy review completed (2026-12-07)

**Owner-approved scope; independent copy review completed with ZUX1–ZUX4 selected corrections applied.** Exact scope: the eleven IDs below only. Replace their `names.pl/en.description` with the paired arcs and add the exact D2 `safetySummary` pairs. Do not change names, steps, criteria, full `safety`, troubleshooting or methods. Existing B/C source mappings remain authoritative: Blue Cross play-ending guidance; Dogs Trust Stay, Recall, Walking skills, Walking nicely, Reactive dogs, Jumping up and Settle; Dogs Trust Ireland Muzzle. Durations/distances remain the already-reviewed product ladder/official endpoint distinctions, not new source claims. No new source or endorsement is claimed.

### D1. Exact description replacements (start → practice → finish)

| ID | `names.pl.description` | `names.en.description` |
| --- | --- | --- |
| `play-end` | Zacznij od krótkiej zabawy i nagradzaj spokojną przerwę. Dodaj dobrowolne puszczenie i sygnał „koniec”, także z zabawką w dłoni. Celem jest zakończenie na pierwszym haśle bez napierania. | Start with a short game and reward a calm pause. Add voluntary release and the “finished” cue, even while holding the toy. Aim to end on the first cue without crowding. |
| `stay-60` | Pies wybiera pozycję, Ty zostajesz blisko. Po jednym „zostań” wydłużaj czas, przeplatając krótsze próby. Celem jest 60 sekund, bez oddalania się. | Let the dog choose a position, you stay nearby. After one “stay”, build duration and mix in shorter attempts. Aim for 60 seconds without moving away. |
| `recall-15m` | Zacznij od 5 m w ciszy, z dala od ruchu i psów, z linką luźno przypiętą do szelek. Zwiększaj dystans, nagradzając powrót i pozostanie obok; celem jest 15 m. | Start at 5 m in a quiet place away from traffic and dogs, with a slack line on a harness. Increase distance, rewarding return and staying beside you; the aim is 15 m. |
| `side-switch` | W spokojnym miejscu prowadź psa łukiem za Tobą; ćwicz obie strony, potem wygaszaj smakołyk i dodaj sygnał. Celem jest dobrowolna zmiana po jednym haśle i geście. | In a quiet place, guide the dog in an arc behind you; practise both sides, then fade the treat and add a cue. Aim for a voluntary side change on one cue and gesture. |
| `loose-lead-50m` | Zacznij od 5 m na cichej trasie poza ruchem, nagradzaj luźną smycz przy boku. Stopniowo wydłużaj ją; celem jest ciągłe 50 m, bez ciągnięcia. | Start with 5 m on a quiet route away from traffic, rewarding a slack lead at your side. Gradually lengthen it; aim for 50 continuous metres without pulling. |
| `muzzle-10s` | Pokaż pusty kosz z rozpiętymi paskami. Pies dobrowolnie wkłada pysk; stopniowo wydłużaj z 3 do 10 s, nagradzając z przodu. Celem jest 10 s bez unikania; pies może odejść. | Present an empty basket with straps undone. The dog chooses nose-in; gradually build from 3 to 10 seconds, rewarding at the front. Aim for 10 seconds without avoidance; the dog may leave. |
| `pass-person` | Umów dorosłego pomocnika i szeroką trasę z wyjściem. Zacznij przy stojącej osobie, potem dodaj powolne podejście i minięcie; pies po dalszej stronie. Celem jest spokojne minięcie w wygodnym odstępie. | Arrange an adult helper, wide route and exit. Start beside a still person, then add a slow approach and pass with the dog far-side. Aim for a calm pass at a comfortable gap. |
| `pass-seated-dog` | Umów spokojnego siedzącego psa, odstęp i wyjścia dla obu. Odległa obserwacja przechodzi w kroki równoległe i szerokie minięcie; Twój pies pozostaje po dalszej stronie, bez kontaktu. | Arrange a calm seated dog, ample gap and exits for both teams. Build from distant observation to parallel steps and a wide pass, keeping your dog far-side with no contact. |
| `pass-jogger` | Zacznij w szerokim miejscu z wyjściem, z dala od ruchu, gdy pomocnik idzie z przeciwka. Poszerz odstęp przed krótkim truchtem, potem dodaj minięcie; pies po dalszej stronie. Celem jest spokój, nie prędkość. | Start in a wide place with an exit, away from traffic, while the helper walks oncoming. Widen the gap before a brief jog, then add a pass; the dog stays far-side. Aim for calm, not speed. |
| `greeting-calm` | Umów dorosłego i wyjście; pies po dalszej stronie. Zacznij od „cześć”, potem dodaj kilka sekund rozmowy bez zmniejszania odstępu. Celem jest spokój, nie siad ani dotyk. | Arrange an adult and exit; the dog stays far-side. Begin with hello, then add a few seconds of conversation without closing the gap. Aim for calm, with no required sit or touch. |
| `pass-moving-group` | Zacznij z jedną osobą w otwartej przestrzeni z wyjściem. Dodawaj grupę po jednej stronie; idź z psem otwartym pasem obok, pies po zewnętrznej stronie. Celem jest minięcie obok najwyżej pięciu, nie między nimi. | Start with one helper in an open space with an exit. Add a group on one side; walk the adjacent open lane with the dog on the outer side. Aim for a pass beside at most five, never through them. |

### D2. Exact compact safety summaries and coverage

The following PL/EN values are each the complete `safetySummary` string: there is no runtime common-sentence or ending concatenation. Each keeps its own stop trigger and required vet-first/professional routes within ≤240 characters. Helper/setup/exit details are in the visible overview; full safety paragraphs stay unchanged and are revealed in one tap. This is a short presentation summary, not a substitute for those details.

| ID | Exact `safetySummary.pl` | Exact `safetySummary.en` | Coverage anchored to the unchanged full `safety` text |
| --- | --- | --- | --- |
| `play-end` | Sztywnienie, wycofanie lub stres: przerwij; nie kończ serii na siłę ani nie wyrywaj zabawki. Ból/nagła zmiana: weterynarz. Agresja z pogryzieniem/nasilająca się obrona zabawki: certyfikowany behawiorysta. | Stiffening, withdrawal or distress: stop; do not force the set or snatch the toy. Pain/sudden change: veterinarian. Bite-history aggression/escalating toy guarding: certified behaviour professional. | `safety.*`: stiffening/withdrawal/distress, no forced mouth or five reps, vet-first, bite-history aggression/toy guarding. |
| `stay-60` | Wycofanie, zamarcie, dyskomfort lub sztywność: przerwij; nie przytrzymuj ani nie wymuszaj. Ból, nagła zmiana lub sztywność: najpierw weterynarz. Agresja z pogryzieniem/nasilająca się obrona zasobów: certyfikowany behawiorysta. | Withdrawal, freezing, discomfort or stiffness: stop; never hold the dog or force the set. Pain, sudden change or stiffness: veterinarian first. Bite-history aggression/escalating guarding: certified behaviour professional. | `safety.*`: free posture, discomfort/freezing/stiffness, no restraint/five reps, vet-first, bite-history aggression/escalating guarding. |
| `recall-15m` | Wycofanie, zamarcie lub stres: przerwij; linka ma być luźna, nie przyciągaj psa ani nie wymuszaj. Ból/nagła zmiana: weterynarz. Agresja z pogryzieniem/nasilająca się obrona zasobów: certyfikowany behawiorysta. | Withdrawal, freezing or distress: stop; keep the line slack, never reel the dog in or force the set. Pain/sudden change: veterinarian. Bite-history aggression/escalating guarding: certified behaviour professional. | `safety.*`: safe long-line/harness setting, no traffic/dogs/tangles/reeling, stop, vet-first, bite-history aggression/escalating guarding. |
| `side-switch` | Wycofanie, zamarcie lub stres: przerwij; nie ciągnij smyczą ani przy jezdni. Kulawizna/ból/nagła zmiana: weterynarz. Agresja z pogryzieniem/nasilająca się obrona: certyfikowany behawiorysta. | Withdrawal, freezing or distress: stop; never pull the dog or practise by roads. Lameness/pain/sudden change: veterinarian. Bite-history aggression/escalating guarding: certified behaviour professional. | `safety.*`: clear rear route/slack lead, no squeezing or traffic, stop, lameness/pain/change vet-first, bite-history aggression/escalating guarding. |
| `loose-lead-50m` | Napięcie smyczy, wycofanie, zamarcie lub stres: zatrzymaj próbę bez szarpania; nie wymuszaj. Kulawizna/ból/nagła zmiana: weterynarz. Agresja z pogryzieniem/nasilająca się obrona: certyfikowany behawiorysta. | Lead tension, withdrawal, freezing or distress: stop without jerking; do not force reps. Lameness/pain/sudden change: veterinarian. Bite-history aggression/escalating guarding: certified behaviour professional. | `safety.*`: comfortable equipment/quiet route, stop on lead tension, no jerk/pulling/five reps, lameness/pain/change vet-first, bite-history aggression/escalating guarding. |
| `muzzle-10s` | Wycofanie, zamarcie, pocieranie lub stres: przerwij; nie przytrzymuj pyska ani nie wymuszaj prób. Otarcie/ból/nagła zmiana: weterynarz. Lęk dotyku pyska lub agresja z pogryzieniem/nasilająca się obrona: certyfikowany behawiorysta. | Withdrawal, freezing, rubbing or distress: stop; never hold the muzzle or force reps. Chafing/pain/sudden change: veterinarian. Face-touch fear or bite-history aggression/escalating guarding: certified behaviour professional. | `safety.*`: fitted basket/pant/drink, free withdrawal, no force/fastening, rubbing/chafing/vet, face-touch fear and bite-history/guarding referral. |
| `pass-person` | Wycofanie, zamarcie, stres lub napięcie smyczy: przerwij i odejdź, bez wymuszania. Ból/nagła zmiana: weterynarz. Reaktywność/agresja z pogryzieniem lub nasilającą się obroną: certyfikowany behawiorysta. | Withdrawal, freezing, distress or lead tension: stop and leave; no forced pass. Pain/sudden change: veterinarian. Reactivity, bite-history aggression or escalating guarding: certified behaviour professional. | `safety.*`: comfortable-dog scope, consenting adult/wide gap/exit/far-side, stop/no forced reps, vet-first, reactivity and aggression referrals. |
| `pass-seated-dog` | Jeśli którykolwiek pies wstaje, warczy, napina się, zastyga lub chce odejść: przerwij i odejdź. Ból/nagła zmiana: weterynarz. Reaktywność/agresja z pogryzieniem lub nasilającą się obroną: certyfikowany behawiorysta. | If either dog stands, growls, tenses, freezes or wants to leave: stop and leave. Pain/sudden change: veterinarian. Reactivity, bite-history aggression or escalating guarding: certified behaviour professional. | `safety.*`: both consenting teams/ample exits/no nose contact, either-dog stand/tension/growl/leave stop, vet-first and behaviour referrals. |
| `pass-jogger` | Pogoń, napięcie smyczy, wycofanie, zamarcie lub stres: stop i odejdź; nie wymuszaj. Ból/nagła zmiana: weterynarz. Reaktywność/agresja z pogryzieniem lub nasilającą się obroną: certyfikowany behawiorysta. | Chasing, lead tension, withdrawal, freezing or distress: stop and leave; do not force a pass. Pain/sudden change: veterinarian. Reactivity, bite-history aggression or escalating guarding: certified behaviour professional. | `safety.*`: consenting helper/no traffic or unsuspecting runners/wide gap/exit, chase/pull/freeze stop, vet-first and behaviour referrals. |
| `greeting-calm` | Wycofanie, zamarcie, niepokój, napięcie smyczy lub skakanie ze stresu: zakończ powitanie i odejdź. Ból/nagła zmiana: weterynarz. Reaktywność/agresja z pogryzieniem lub obroną: certyfikowany behawiorysta. | Withdrawal, freezing, worry, lead tension or stress-jumping: end the greeting and leave. Pain/sudden change: veterinarian. Reactivity, bite-history aggression or escalating guarding: certified behaviour professional. | `safety.*`: consenting adult/space/exit/far side/no forced sit/contact, worry/stress stop, vet-first and behaviour referrals. |
| `pass-moving-group` | Zwężenie pasa, wycofanie, zamarcie, napięta smycz lub stres: przerwij i odejdź, bez wymuszania. Ból/nagła zmiana: weterynarz. Reaktywność/agresja z pogryzieniem lub obroną: certyfikowany behawiorysta. | Lane narrowing, withdrawal, freezing, tight lead or distress: stop and leave; do not force a pass. Pain/sudden change: veterinarian. Reactivity, bite-history aggression or escalating guarding: certified behaviour professional. | `safety.*`: consenting adults/no crowd or corridor/open adjacent lane/exit, narrowing/withdrawal/freeze/tension stop, vet-first and behaviour referrals. |

### D2a. Prior trigger coverage check (not copy to bundle)

| ID | Specific PL | Specific EN | Coverage against existing full safety / arc source |
| --- | --- | --- | --- |
| `play-end` | Krótka zabawa i przerwy; nie wyrywaj zabawki, nie otwieraj pyska siłą ani nie karz pobudzenia. Sztywnienie kończy próbę. | Keep play brief with breaks; never snatch the toy, force the mouth open or punish excitement. Stiffening ends the attempt. | Full play safety: stiffening, voluntary release, guarding referral; common ending retains pain/bite/guarding routes. Blue Cross play source and five shipped rungs. |
| `stay-60` | Pies wybiera pozycję; nie ustawiaj go ani nie przytrzymuj. Dyskomfort, zmiana pozycji z niewygody lub sztywność: przerwij; przy sztywności lub nagłej zmianie ruchu najpierw weterynarz. | The dog chooses their position; never place or restrain them. Discomfort, changing position from discomfort or stiffness: stop; stiffness or sudden movement change needs a veterinarian first. | Full stay safety: freedom of posture, discomfort/stiffness, no clock restraint; common ending covers other referrals. Dogs Trust Stay and 10→60 s rungs. |
| `recall-15m` | Spokojne, bezpieczne miejsce, długa niezaplątana linka przy szelkach; bez ruchu ulicznego i innych psów. Nie spuszczaj psa ani nie szarp i nie przyciągaj linką dla uzyskania dystansu. | Use a quiet safe place and an untangled long line on a harness, away from traffic and other dogs. Never release the dog, jerk or reel them in to reach the distance. | Full recall safety: line/harness, traffic/dogs/tangles and no pulling; common ending retains referrals. Dogs Trust Recall and 5→15 m plus staying-by-handler ladder. |
| `side-switch` | Dużo miejsca, luźna smycz, wolna trasa za Tobą; nie przeciskaj psa między nogami ani nie ciągnij przez jezdnię. Kulawizna lub nagła zmiana ruchu: najpierw weterynarz. | Use ample space, a slack lead and a clear route behind you; never squeeze the dog between your legs or pull across a road. Lameness or sudden movement change: veterinarian first. | Full side safety: route/road, voluntary arc, movement referral; common ending preserves bite/guarding boundary. Dogs Trust Walking skills and six mirrored/faded rungs. |
| `loose-lead-50m` | Spokojna trasa poza ruchem ulicznym, wygodne niezaciskające szelki lub obroża i zwykła smycz. Napięcie smyczy: zatrzymaj próbę bez szarpania. Kulawizna lub nagła zmiana chodu: najpierw weterynarz. | Use a quiet route away from traffic, comfortable non-tightening harness or collar and a regular lead. Lead tension: stop the attempt without jerking. Lameness or sudden gait change: veterinarian first. | Full walking safety: equipment, traffic, tension stop and gait referral; common ending preserves other routes. Dogs Trust Walking nicely and 5→50 m rungs. |
| `muzzle-10s` | Dopasowany kaganiec koszowy pozwala dyszeć, pić i brać nagrody; pasy rozpięte, głowa wolna. Pocieranie kończy próbę; otarcie: weterynarz. Lęk przed dotykiem pyska: certyfikowany behawiorysta przed samodzielnym treningiem. Kaganiec nie leczy lęku ani nie zastępuje dystansu. | A fitted basket muzzle allows panting, drinking and rewards; straps undone, head free. Rubbing ends the attempt; chafing needs a veterinarian. Fear of face touch: certified behaviour professional before solo training. A muzzle neither treats fear nor replaces distance. | Full muzzle safety: breathing/drinking/rewards, free withdrawal/no fastening, rubbing/chafing and face-touch fear route; common ending covers pain/other referrals. Dogs Trust Ireland Muzzle and voluntary 3→10 s rungs. |
| `pass-person` | Tylko umówiony dorosły pomocnik, szeroka trasa, bezpieczny odstęp i wyjście; pies po dalszej stronie na luźnej smyczy. Napięcie smyczy: przerwij i odejdź bez szarpania. | Use only an agreed adult helper, a wide route, safe gap and exit; dog on the far side with a slack lead. Lead tension: stop and leave without jerking. | Full person safety: consent, far side, gap/exit and tension stop; common + encounter endings retain all referral triggers. Existing C method/source map and still→oncoming ladder. |
| `pass-seated-dog` | Tylko umówiony opiekun ze spokojnym psem na smyczy, duży odstęp i wyjścia dla obu zespołów; Twój pies po dalszej stronie, bez kontaktu nos w nos. Jeśli którykolwiek pies wstaje, napina się, warczy lub chce odejść, przerwij bez szarpania. | Use only an agreed handler with a calm leashed dog, ample distance and exits for both teams; yours stays on the far side, no nose-to-nose contact. If either dog stands, tenses, growls or wants to leave, stop without jerking. | Full two-dog safety: both teams, seated dog/standing stop, no contact and exit; common + encounter endings retain all referrals. C's explicitly adapted distance-led ladder, not a verbatim source protocol. |
| `pass-jogger` | Umów dorosłego pomocnika i przewidywalny ruch, daleko od ruchu ulicznego; duży odstęp, wyjście, pies po dalszej stronie na luźnej smyczy. Pogoń lub szarpanie: przerwij i odejdź spokojnie. | Agree predictable movement with an adult helper, away from traffic; ample gap, exit, dog on the far side with a slack lead. Chasing or pulling: stop and leave calmly. | Full jogger safety: no unsuspecting runners/traffic, gap/exit and chase stop; common + encounter endings retain referrals. C movement progression preserves wider walking gap before brief jog, not immediate oncoming pass. |
| `greeting-calm` | Umów dorosłego pomocnika, dużo miejsca i wyjście; pies po dalszej stronie na luźnej smyczy, bez wymuszania siadu, kontaktu lub dotyku. Napięcie smyczy lub skakanie ze stresu: przerwij i odejdź bez szarpania. | Arrange an adult helper, ample space and exit; dog on the far side with a slack lead, no forced sit, contact or touch. Lead tension or stress-related jumping: stop and leave without jerking. | Full greeting safety: handler greets, no forced sit/touch, exit and stress-jump stop; common + encounter endings retain referrals. C Jumping up/Settle mapping and distant→brief conversation rungs. |
| `pass-moving-group` | Tylko umówieni dorośli, nie tłum: grupa po jednej stronie, Ty i pies otwartym pasem obok, pies dalej od ludzi. Zwężenie przejścia lub napięcie smyczy: odejdź bez szarpania. Bez bezpiecznej otwartej drogi pomiń ćwiczenie. | Use agreed adults, not a crowd: group on one side, you and dog in the open lane beside it, dog away from people. A narrowing route or lead tension: leave without jerking. Without a safe open route, skip this exercise. | Full group safety: no crowd/corridor, outer side/open lane, narrowing/tension stop and skip option; common + encounter endings retain referrals. C's explicit alongside-group adaptation, not a through-group protocol or legal completion claim. |

### D4. Copy review disposition and unchanged boundaries

- Independent copy/welfare review returned ZUX1–ZUX4: restore lameness→vet in loose-lead EN; chafing→vet and face-touch-fear→professional in muzzle; explicitly stop on either seated dog's growl; and preserve worry as a greeting stop trigger. The owner selected **all four**, and the exact PL/EN summary pairs in D2 include them.
- The longer initial D3 fragments below are a **trigger-coverage audit only**, not bundled copy. D2 contains the exact complete `safetySummary` pairs (≤240 characters); no runtime concatenation is needed. Full `safety` paragraphs stay verbatim.
- The descriptions are orientation, not replacements for point-of-use steps, precise scoring criteria, conditional recall-repeat guidance or safe interruption. No requirement to finish a five-rep set through refusal/distress. The first muzzle rung still has the existing easier unscored fallback.
- Keep the separate visible educational scope notice, old-entry full-warning fallback, offline history, dog×exercise×environment isolation and exact 5-rep semantics unchanged. No DB migration. One-tap details must preserve all full copy; summary assembly is an editorial convenience only.
- The copy review does not verify bundled checksums, simulator rendering or deployment. App implementation and its tests are in tasks 8.3–8.6; the final scoped review is in task 8.7.
`exerciseIds` contain only IDs already present in the catalogue; later batches may add newly
approved IDs after their own copy gate. Codes are stable German legal identifiers, not translated.

## Official source map (internal editorial record)

| IDs | Source location | Product interpretation excluded from the legal claim |
| --- | --- | --- |
| `1.1.1`, `1.3.1` | Veterinäramt goals PDF p. 1, section 1 | Attention need not be forced eye contact; `drop` helps release a toy but does not complete the play-end rule. |
| `3.1.1`, `3.2.1` | PDF p. 1, section 3 | Accepting a chosen reinforcer is not compulsory food consumption; “at most one repetition” permits an initial signal and one repeat. |
| `3.2.2–3.2.6`, `3.3.1` | PDF p. 2, section 3 | Existing shorter rungs prepare but do not satisfy 60 s, 15 m or 50 m. The official text distinguishes “at most low distraction” from “low distraction”. |
| `4.2.1a–e`, `5.1.1` | PDF pp. 2–3, sections 4–5 | Every encounter has far-side/slack-lead positioning. The muzzle goal is 10 s voluntary nose-in without avoidance, not a ten-second fastened walk. |
| Course boundary | PDF p. 3, “Lektionenplanung und -gestaltung”; current canton Hunde page | Checks are ongoing, no final practical exam; at least six lessons with an authorized instructor. No app assessment, certificate, AMICUS entry or legal advice about an individual's exemptions. |
| Optional exclusions | PDF pp. 1–3, `*` footnote and `1.4.1*`, `3.4.1*`, `4.3.1*` | Toy release, handling and relaxation may be practised in the app, but are not among these sixteen required goal rows. |
| Practice links and safety | Existing bundled exercise criteria (`stay` 10 s, `come` 5 m, `leash` 20 steps, `muzzle` 3 s) and `AGENTS.md` welfare rules | Only existing preparation and stop/referral boundaries are described. Detailed long-line, helper, spacing, route and jogger methods were removed from this informational guide: they have no verified method source yet and belong behind the later exercise-copy gates. |

Official PDF: https://www.zh.ch/content/dam/zhweb/bilder-dokumente/themen/umwelt-tiere/tiere/veterinaeramt/hunde/rev--huv-2025/lernziele_praktische_hundeausbildung250321.pdf

## Catalogue exercise marker (String Catalog keys, PL / EN)

| Key | PL | EN |
| --- | --- | --- |
| `zurich.exerciseMarker` | Cel kursu: przygotowanie | Course-goal practice |
| `zurich.exerciseMarkerAccessibility` | Ćwiczenie przygotowujące do wymaganego celu kursu w Zurychu | Practice for a required Zurich course goal |

The dot and label appear directly on ordinary catalogue exercise cards linked from the official
goal-code map. It marks relevance/preparation only — not a legally mandatory app exercise, not a
pass, not a gate. There is no separate course-information screen or repeated legal/course warning;
each exercise retains its own reviewed welfare notice. Goal codes remain internal metadata and the
full official source remains in `sources.md` for editorial verification.

## Exact paired resource draft — `Pettrainer/Resources/Content/zurich-practice-goals.json`

```json
{
  "source": {
    "url": "https://www.zh.ch/content/dam/zhweb/bilder-dokumente/themen/umwelt-tiere/tiere/veterinaeramt/hunde/rev--huv-2025/lernziele_praktische_hundeausbildung250321.pdf",
    "publishedOn": "2024-11-25"
  },
  "goals": [
    {
      "code": "1.1.1",
      "exerciseIds": [
        "name",
        "look"
      ]
    },
    {
      "code": "1.3.1",
      "exerciseIds": [
        "drop",
        "play-end"
      ]
    },
    {
      "code": "3.1.1",
      "exerciseIds": []
    },
    {
      "code": "3.2.1",
      "exerciseIds": [
        "sit"
      ]
    },
    {
      "code": "3.2.2",
      "exerciseIds": [
        "down"
      ]
    },
    {
      "code": "3.2.3",
      "exerciseIds": [
        "stay",
        "stay-60"
      ]
    },
    {
      "code": "3.2.4",
      "exerciseIds": [
        "name",
        "look",
        "u-turn"
      ]
    },
    {
      "code": "3.2.5",
      "exerciseIds": [
        "come",
        "recall-15m"
      ]
    },
    {
      "code": "3.2.6",
      "exerciseIds": [
        "leash",
        "u-turn",
        "side-switch"
      ]
    },
    {
      "code": "3.3.1",
      "exerciseIds": [
        "leash",
        "loose-lead-50m"
      ]
    },
    {
      "code": "4.2.1a",
      "exerciseIds": [
        "leash",
        "u-turn",
        "pass-person"
      ]
    },
    {
      "code": "4.2.1b",
      "exerciseIds": [
        "leash",
        "u-turn",
        "pass-seated-dog"
      ]
    },
    {
      "code": "4.2.1c",
      "exerciseIds": [
        "leash",
        "u-turn",
        "pass-jogger"
      ]
    },
    {
      "code": "4.2.1d",
      "exerciseIds": [
        "leash",
        "wait",
        "greeting-calm"
      ]
    },
    {
      "code": "4.2.1e",
      "exerciseIds": [
        "leash",
        "u-turn",
        "pass-moving-group"
      ]
    },
    {
      "code": "5.1.1",
      "exerciseIds": [
        "muzzle",
        "muzzle-10s"
      ]
    }
  ]
}
```

## PL/EN alignment and known editorial checks

- The 16 `condition` pairs carry identical counts, distraction conditions, allowed cue repeats,
  far-side/slack-lead rule and the absence of a fastening requirement at `5.1.1`.
- The 16 `next` pairs explicitly name when an existing app rung is shorter or only preparatory;
  no goal is auto-checked or diagnosed from practice history.
- Check the official `4.2.1e` grouping phrase against the PDF layout: the dog walks through a
  **moving group of up to five**, not a stationary crowd; distance/exit is training guidance, not
  an official numeric threshold.
- Check the `3.1.1` “marker” translation. It appears in the official list of example
  reinforcers; do not claim every dog must eat a treat or that a marker alone is a medical fix.
- Check whether `5.1.1` source wording “Schnauze in den Maulkorb” warrants “pysk/nose” versus
  “muzzle”, keeping basket fit as the app's welfare boundary rather than an added legal condition.

## Editorial findings ZA1–ZA6 — all selected by the user

| ID | Disposition in the revised draft |
| --- | --- |
| ZA1 | Added `zurich.safety` with identical stop → veterinarian-first → certified behaviour professional → no forced five-rep sequence in PL/EN. Design/spec/task require it visible before practice links, never a lock. |
| ZA2 | The government PDF remains the source of **goal conditions**, not a method source. Removed unsupported long-line, helper selection, slow jogger, spacing and exit instructions from the informational `next` fields. Retained only factual gaps against current app criteria, negative safety boundaries, and the authorized-course reminder. Full methods remain blocked behind tasks 4.1/5.1 and later bilingual copy gates. |
| ZA3 | `4.2.1c` title and condition now say an **oncoming** jogger / `nadbiegający z przeciwka`, in both languages; far-side/slack-lead conditions stay intact. |
| ZA4 | EN `3.1.1.next` now says the dog need not **eat** food, not provide food to the owner. |
| ZA5 | PL `3.1.1.condition` now says the reinforcer is chosen **for the dog** (`dobrane do niego`). |
| ZA6 | Subtitle names sixteen required **dog-side** learning goals; intro states the course also checks the handler's knowledge/skills. No claim that these sixteen exhaust the entire course. |

The original reviewer read the full three-page PDF. This corrected draft still needs a narrow
read-only confirmation before its JSON bytes are bundled. No resource hash exists yet.

## Checksum ledger (only after approval and bundling)

| Resource | Before | Bundled SHA-256 |
| --- | --- | --- |
| `zurich/practice-goals.json` | new | `310e350c571f1499196fe797212480c737bca60da3d77717ba7a9ddd9b6901c8` |

---

# Batch B — six skill-gap ladders (bundled)

The canton PDF supplies **endpoints**, not microsteps: `1.3.1` first play-end cue, `3.2.3`
60-second free-position stay, `3.2.5` direct 15-metre recall plus remaining with the handler,
`3.2.6` side change, `3.3.1` 50 metres on a slack lead, `5.1.1` voluntary 10-second nose-in.
Full training sources read and limitations are in `sources.md` Batch B. Every count below the
endpoint is a **product-chosen approximation**, not a threshold endorsed by the canton or the
teaching pages. The six IDs are independent, freely accessible, and use existing gear only.

## B1. Claim → method source and product boundary

| ID | Source-supported method | Product-only criterion / exclusion |
| --- | --- | --- |
| `play-end` | Blue Cross *Play*: short games/breaks, finished cue, toy put away, empty hands, appropriate chew/alternate enrichment; Dogs Trust `drop` already trains voluntary release | One first cue plus no crowding even with a toy in hand is the canton endpoint. No toy snatch, forced release, withholding or assumption that `drop` is the whole skill. |
| `stay-60` | Dogs Trust *Stay*: quiet place, comfortable sit **or down**, one-second then gradual duration, vary shorter trials, return to dog before paying, shorten if dog leaves early | Freely chosen position (also stand) and 60 seconds come from the canton; 10/20/30/45-second rungs are product criteria. No forced posture, no added distance or distraction in the same rep. |
| `recall-15m` | Dogs Trust *Recall*: stable cue, reward at handler, increase distance gradually, long line on harness in safe space, staggered rewards help dog remain near, no shouting | 15 m/direct route/remaining nearby and maximum one cue repeat are canton conditions; the app's intermediate distances are products. Reject the source's holding a collar while a helper calls and drawing a dog inward with a long line. |
| `side-switch` | Dogs Trust *Walking skills*: on-lead voluntary movement around handler's legs into new position, reward there, cue before guide, food then empty-hand fade and smaller gesture | Other side and maximum one cue repeat come from the canton; the app teaches both directions in ordered rungs, without claiming bilateral independent mastery. Never encroach on dog or pull the lead. |
| `loose-lead-50m` | Dogs Trust *Walking nicely*: comfortable equipment, reward at side, begin with one step, increase distance gradually, stop quietly if lead tightens, no jerk/scold | Continuous 50 m under low distraction is the canton endpoint; 5/10/20/35 m are product approximations. Do not substitute a guessed step count, add traffic or require finishing a set after stress. |
| `muzzle-10s` | Dogs Trust Ireland *Muzzle*: empty basket held still, voluntary nose-in/out, reward through an accessible gap at the front/end of the basket near the mouth (not the nose-entry opening), gradually increase duration while dog chooses to remain, stop/back up on worry | At least ten seconds without avoidance is the canton endpoint; 3/5/7 s are product approximations. No fastening, full walk, closed-mouth muzzle or forced hold in this exercise. |

## B2. Rung/diagram contract to close before any drawing

| ID | Candidate scored rungs (one success per rep) | Existing/needed illustration | Voice/food boundary |
| --- | --- | --- | --- |
| `play-end` | 1 pause play when toy becomes still; 2 voluntary release and calm pause; 3 cue then release/set-aside and empty hands; 4 one cue, toy still held in one hand until voluntary release, other hand relaxed, no crowding; 5 first cue ends play and dog remains clear before/after, including while toy held | Two object states: `playEndHeld` (rungs 1–2, 4) draws the toy still in one hand, and `playEndSetAside` (rungs 3, 5) draws the toy set aside and open empty hands **after** release. Neither depicts a snatch. | Food is reward/alternate, never a lure marker; cue only in 3–5. |
| `stay-60` | 10, 20, 30, 45, 60 seconds from the dog's own chosen position | Existing `.hold` static bars with neutral `.stand` pose as **one example**, never a sit-only/required-posture diagram; PL/EN copy explicitly permits stand, sit or down | One `stay` cue on each rung, no food dot; return and reward after criterion. |
| `recall-15m` | 5, 8, 10+remain, 12+remain, 15+remain metres, direct route | New `recallRoute` dog-travel arrow, optionally a loose long-line mark, not a dragging arrow | Cue on each rung, no visible lure at the destination. |
| `side-switch` | Left→right food guide, right→left food guide, both directions empty guide, then cue+small gesture for each direction | Two mirrored `sideSwitch` motions describing dog route behind stationary handler, not an obstacle or lead pull | `LureStages` 2/6, food dot fades to hollow empty-hand marker, route stays; voice only rungs 5–6. No cue-only claim. |
| `loose-lead-50m` | Continuous 5, 10, 20, 35, 50 metres | New `slackWalk` dog/handler route with visibly slack line; no food lure dot | No new cue required; reward at side only after/within the run. |
| `muzzle-10s` | Voluntary empty-basket nose-in for 3, 5, 7, 10 seconds, unfastened | Reuse `.muzzleTarget` permanent basket (no strap closure) | No cue, no food preloaded in the basket; reward through a gap at its front/end near the mouth. |

This is a **visual proposal**, not approved copy. In particular, the free-position stay cannot
reuse `.stay` (it draws a seated dog) as though sitting were mandatory; its neutral standing example
must be explained in the copy. The side-switch final rung cannot keep a food dot.
The reviewer must check each motion/rung against actual content before vocabulary changes.

## B3. Drafts 1–2 of 6 — not approved or bundled

### `Pettrainer/Resources/Content/exercises-play-end.json`

```json
{
  "id": "play-end",
  "category": "foundation",
  "sortOrder": 21,
  "pose": "stand",
  "requires": [
    "drop"
  ],
  "gear": [
    "toy",
    "treats"
  ],
  "names": {
    "pl": {
      "name": "spokojny koniec zabawy",
      "description": "Zacznij od krótkiej zabawy i nagradzaj spokojną przerwę. Dodaj dobrowolne puszczenie i sygnał „koniec”, także z zabawką w dłoni. Celem jest zakończenie na pierwszym haśle bez napierania."
    },
    "en": {
      "name": "end play calmly",
      "description": "Start with a short game and reward a calm pause. Add voluntary release and the “finished” cue, even while holding the toy. Aim to end on the first cue without crowding."
    }
  },
  "tagline": {
    "pl": "Koniec gry bez przepychania",
    "en": "A calm finish to the game"
  },
  "safety": {
    "pl": "Zakończ próbę od razu, jeśli pies się wycofuje, sztywnieje lub wyraźnie się stresuje; nie trzeba kończyć pięciu powtórzeń. Nie wyszarpuj zabawki, nie otwieraj pyska siłą i nie karz za pobudzenie. Podejrzenie bólu albo nagła zmiana zachowania to najpierw lekarz weterynarii. Agresja z historią pogryzienia albo nasilająca się obrona zabawki wymagają certyfikowanego behawiorysty, a nie dalszej samodzielnej zabawy treningowej. Krótkie przerwy i nagroda po zakończeniu zabawy są częścią ćwiczenia, nie odmową dalszej zabawy na zawsze.",
    "en": "End the attempt immediately if the dog withdraws, stiffens or is clearly distressed; you do not need to finish five repetitions. Never snatch the toy, force the mouth open or punish excitement. Suspected pain or a sudden behaviour change starts with your veterinarian. Aggression with a bite history or escalating toy guarding needs a certified behaviour professional, not more solo play training. Brief breaks and a reward after play ends are part of this exercise, not a permanent ban on playing."
  },
  "safetySummary": {
    "pl": "Sztywnienie, wycofanie lub stres: przerwij; nie kończ serii na siłę ani nie wyrywaj zabawki. Ból/nagła zmiana: weterynarz. Agresja z pogryzieniem/nasilająca się obrona zabawki: certyfikowany behawiorysta.",
    "en": "Stiffening, withdrawal or distress: stop; do not force the set or snatch the toy. Pain/sudden change: veterinarian. Bite-history aggression/escalating toy guarding: certified behaviour professional."
  },
  "steps": [
    {
      "ordinal": 1,
      "motion": "playEndHeld",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Po krótkiej zabawie zatrzymaj ruch zabawki i nagródź chwilę spokojnej przerwy.",
        "setup": [
          "Ciche miejsce, lekka zabawka, którą pies chętnie oddaje",
          "Druga nagroda gotowa, bez zabierania pierwszej siłą"
        ],
        "reps": [
          "Baw się przez krótką chwilę",
          "Zatrzymaj zabawkę, nie ciągnąc jej do siebie",
          "Gdy pies na chwilę przestaje napierać na ręce, oznacz i podaj inną nagrodę"
        ],
        "note": "Nie oczekuj jeszcze puszczenia ani hasła. Jeśli pies dalej szarpie, przerwij zabawę i wróć do łatwiejszej, spokojnej gry następnym razem.",
        "criterion": "Pies robi krótką spokojną przerwę, gdy zabawka przestaje się ruszać."
      },
      "en": {
        "title": "",
        "instruction": "After a short game, stop the toy moving and reward a moment of calm pause.",
        "setup": [
          "A quiet place and a light toy the dog willingly gives up",
          "A second reward ready, without taking the first toy by force"
        ],
        "reps": [
          "Play briefly",
          "Hold the toy still without pulling it toward you",
          "When the dog pauses crowding your hands for a moment, mark and offer another reward"
        ],
        "note": "Do not ask for release or use a cue yet. If the dog keeps tugging, end the game and try an easier, calmer one next time.",
        "criterion": "The dog takes a brief calm pause when the toy stops moving."
      }
    },
    {
      "ordinal": 2,
      "motion": "playEndHeld",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Zatrzymaj zabawkę i nagródź dobrowolne wypuszczenie jej oraz przerwę.",
        "setup": [
          "Ten sam krótki rodzaj zabawy",
          "Druga nagroda przygotowana poza pyskiem psa"
        ],
        "reps": [
          "Zatrzymaj ruch zabawki",
          "Poczekaj, aż pies sam ją wypuści",
          "Oznacz wypuszczenie i podaj nagrodę, pozwalając psu odpocząć"
        ],
        "note": "Nie wyciągaj przedmiotu z pyska. Jeśli pies nie puszcza, zakończ próbę bez szarpania i wróć do ćwiczenia «puść» w innej sesji.",
        "criterion": "Pies sam wypuszcza nieruchomą zabawkę i robi krótką przerwę."
      },
      "en": {
        "title": "",
        "instruction": "Hold the toy still and reward a voluntary release followed by a pause.",
        "setup": [
          "The same short type of game",
          "A second reward prepared away from the dog's mouth"
        ],
        "reps": [
          "Stop moving the toy",
          "Wait for the dog to release it on their own",
          "Mark the release and offer the reward, allowing a break"
        ],
        "note": "Do not take the item from the mouth. If the dog does not release it, end the attempt without pulling and revisit “drop it” in a separate session.",
        "criterion": "The dog releases the still toy on their own and takes a brief break."
      }
    },
    {
      "ordinal": 3,
      "motion": "playEndSetAside",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Powiedz «koniec» raz, zatrzymaj zabawkę i po jej dobrowolnym puszczeniu pokaż puste dłonie; nagródź spokojną przerwę.",
        "setup": [
          "Krótka zabawa w tym samym miejscu",
          "Inna nagroda gotowa po odłożeniu zabawki"
        ],
        "reps": [
          "Powiedz «koniec» jeden raz",
          "Zatrzymaj zabawkę; poczekaj, aż pies ją sam wypuści, odłóż ją i pokaż puste dłonie",
          "Gdy pies przestaje napierać, oznacz i zaoferuj inną nagrodę"
        ],
        "note": "Słowo pada przed znanym gestem, nigdy jako ponaglenie. Jeśli sam dźwięk hasła nie pomaga, wróć do przerwy bez hasła.",
        "criterion": "Jedno «koniec» i znany gest dają dobrowolne puszczenie i spokojną przerwę bez napierania na dłonie."
      },
      "en": {
        "title": "",
        "instruction": "Say “finished” once, still the toy and show empty hands after a voluntary release; reward a calm pause.",
        "setup": [
          "A short game in the same place",
          "Another reward ready after the toy is set aside"
        ],
        "reps": [
          "Say “finished” once",
          "Hold the toy still; wait for the dog to release it, set it down and show empty hands",
          "When the dog stops crowding you, mark and offer another reward"
        ],
        "note": "The word comes before the familiar gesture, never as a nag. If the word alone does not help, return to the pause without a cue.",
        "criterion": "One “finished” plus the known gesture produces voluntary release and a calm pause without crowding the hands."
      }
    },
    {
      "ordinal": 4,
      "motion": "playEndHeld",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Powiedz «koniec» raz; trzymaj zabawkę nieruchomo, poczekaj na dobrowolne puszczenie i nagródź brak napierania.",
        "setup": [
          "Zabawka zostaje w Twojej ręce, ale się nie porusza",
          "Nagroda z drugiej ręki po przerwie"
        ],
        "reps": [
          "Powiedz «koniec» jeden raz i zatrzymaj zabawkę w jednej dłoni",
          "Poczekaj, aż pies sam ją wypuści, nie napierając na Ciebie ani na rękę z zabawką",
          "Oznacz dobrowolne puszczenie i spokojną przerwę; nagródź i odłóż zabawkę"
        ],
        "note": "Jeśli pies nie wypuszcza zabawki, skończ próbę bez ciągnięcia. Zabawka w dłoni nie jest zaproszeniem do nowej zabawy; pozwól psu odejść.",
        "criterion": "Po jednym «koniec» pies sam puszcza zabawkę i nie napiera na opiekuna, gdy ten trzyma ją nieruchomo."
      },
      "en": {
        "title": "",
        "instruction": "Say “finished” once; hold the toy still, wait for voluntary release and reward a dog who does not crowd you.",
        "setup": [
          "The toy stays in your hand but does not move",
          "The reward comes from the other hand after the pause"
        ],
        "reps": [
          "Say “finished” once and keep the toy still in one hand",
          "Wait for the dog to release it on their own without crowding you or the toy hand",
          "Mark the voluntary release and calm pause; reward and set the toy aside"
        ],
        "note": "If the dog does not release the toy, end the attempt without pulling. A toy in your hand is not a new invitation to play; let the dog leave.",
        "criterion": "After one “finished”, the dog releases the toy on their own and does not crowd the handler holding it still."
      }
    },
    {
      "ordinal": 5,
      "motion": "playEndSetAside",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "W krótkiej zabawie użyj jednego «koniec» i zakończ bez napierania na Ciebie przed zabawą ani po niej.",
        "setup": [
          "Spokojne miejsce, pies chętnie podejmuje zabawę",
          "Nagroda lub inna spokojna aktywność gotowa po zakończeniu"
        ],
        "reps": [
          "Zaproś psa do krótkiej zabawy dopiero, gdy nie napiera na Ciebie",
          "Powiedz «koniec» jeden raz i trzymaj zabawkę nieruchomo, obserwując, czy pies nie napiera na Ciebie",
          "Gdy pies sam ją wypuści, odłóż ją, pokaż puste dłonie i nagródź spokojne zakończenie"
        ],
        "note": "Jedno powtórzenie obejmuje początek i koniec jednej krótkiej zabawy. Nie kończ sesji odebraniem zabawki siłą; wycofanie psa jest sygnałem do przerwy.",
        "criterion": "Pies bawi się bez robienia krzywdy, reaguje na pierwszy sygnał końca i nie napiera przed zabawą ani po niej, także gdy trzymasz zabawkę."
      },
      "en": {
        "title": "",
        "instruction": "During a short game, use one “finished” and end without crowding you before or after play.",
        "setup": [
          "A quiet place where the dog willingly plays",
          "A reward or another calm activity ready after the end"
        ],
        "reps": [
          "Invite a short game only when the dog is not crowding you",
          "Say “finished” once and keep the toy still while watching for crowding",
          "Once the dog releases it on their own, set it aside, show empty hands and reward a calm finish"
        ],
        "note": "One repetition includes the start and end of one short game. Never end a session by taking the toy by force; a dog moving away is a signal for a break.",
        "criterion": "The dog plays without causing harm, responds to the first end cue and does not crowd the handler before or after play, even while the toy is held."
      }
    }
  ]
}
```

### `Pettrainer/Resources/Content/mistakes-play-end.json`

```json
[
  {
    "pl": {
      "symptom": "Pies nadal łapie zabawkę po zatrzymaniu ruchu",
      "why": "Bywa, że przerwa pojawiła się za późno, gdy zabawa była już bardzo pobudzająca.",
      "fix": "Skończ próbę spokojnie, a następnym razem baw się krócej i zrób przerwę wcześniej. Nie ciągnij zabawki ani nie karz psa."
    },
    "en": {
      "symptom": "The dog keeps grabbing the toy after it stops",
      "why": "The pause may have come too late, after play had already become very exciting.",
      "fix": "End the attempt calmly; next time play for less time and pause earlier. Do not pull the toy or punish the dog."
    }
  },
  {
    "pl": {
      "symptom": "Pies puszcza zabawkę, ale od razu napiera na moje ręce",
      "why": "Może oczekiwać, że tylko Twoje ręce uruchamiają zabawę od nowa.",
      "fix": "Odłóż zabawkę bez szarpania, pokaż puste dłonie i zaproponuj inną spokojną nagrodę. Jeśli pies się nie uspokaja, zakończ tę sesję."
    },
    "en": {
      "symptom": "The dog releases the toy but immediately crowds my hands",
      "why": "They may expect your hands alone to restart the game.",
      "fix": "Set the toy aside without tugging, show empty hands and offer another calm reward. If the dog cannot settle, end this session."
    }
  },
  {
    "pl": {
      "symptom": "Pies sztywnieje lub warczy, gdy zabawa się kończy",
      "why": "Może to wskazywać na dyskomfort albo obronę zabawki; sama reakcja nie ustala przyczyny.",
      "fix": "Zakończ trening, nie odbieraj niczego siłą. Przy bólu albo nagłej zmianie najpierw lekarz weterynarii; przy agresji z historią pogryzienia lub nasilającej się obronie zabawki skonsultuj certyfikowanego behawiorystę."
    },
    "en": {
      "symptom": "The dog stiffens or growls when play ends",
      "why": "This may point to discomfort or guarding the toy; the response alone does not establish a cause.",
      "fix": "End training and take nothing by force. With pain or a sudden change, see your veterinarian first; with aggression and a bite history or escalating toy guarding, consult a certified behaviour professional."
    }
  }
]
```

### `Pettrainer/Resources/Content/exercises-stay-60.json`

```json
{
  "id": "stay-60",
  "category": "impulse_control",
  "sortOrder": 22,
  "pose": "stand",
  "requires": [
    "stay"
  ],
  "gear": [
    "treats"
  ],
  "names": {
    "pl": {
      "name": "zostań przez minutę",
      "description": "Pies wybiera pozycję, Ty zostajesz blisko. Po jednym „zostań” wydłużaj czas, przeplatając krótsze próby. Celem jest 60 sekund, bez oddalania się."
    },
    "en": {
      "name": "stay for a minute",
      "description": "Let the dog choose a position, you stay nearby. After one “stay”, build duration and mix in shorter attempts. Aim for 60 seconds without moving away."
    }
  },
  "tagline": {
    "pl": "Dowolna pozycja, spokojny czas",
    "en": "Any comfortable position, an easy pace"
  },
  "safety": {
    "pl": "Przerwij próbę od razu, gdy pies się wycofuje, zastyga, jest wyraźnie zestresowany albo zmienia pozycję, bo jest mu niewygodnie; nie trzeba kończyć pięciu powtórzeń. Nie sadzaj ani nie przytrzymuj psa, żeby dotrwał do czasu. Ból, sztywnienie lub nagła zmiana ruchu to najpierw lekarz weterynarii. Agresja z historią pogryzienia albo nasilająca się obrona zasobów wymaga certyfikowanego behawiorysty, nie mocniejszego nacisku. Obraz stojącego psa to tylko przykład — siedzenie i leżenie są tak samo dopuszczalne.",
    "en": "End the attempt immediately if the dog withdraws, freezes, is clearly distressed or changes position because they are uncomfortable; there is no need to finish five repetitions. Do not put the dog into a sit or hold them in place to run out the clock. Pain, stiffness or a sudden change in movement starts with your veterinarian. Aggression with a bite history or escalating resource guarding needs a certified behaviour professional, not more pressure. The standing dog in the picture is only an example — sitting and lying down count equally."
  },
  "safetySummary": {
    "pl": "Wycofanie, zamarcie, dyskomfort lub sztywność: przerwij; nie przytrzymuj ani nie wymuszaj. Ból, nagła zmiana lub sztywność: najpierw weterynarz. Agresja z pogryzieniem/nasilająca się obrona zasobów: certyfikowany behawiorysta.",
    "en": "Withdrawal, freezing, discomfort or stiffness: stop; never hold the dog or force the set. Pain, sudden change or stiffness: veterinarian first. Bite-history aggression/escalating guarding: certified behaviour professional."
  },
  "steps": [
    {
      "ordinal": 1,
      "motion": "hold",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Pozwól psu wybrać wygodną pozycję; powiedz raz «zostań» i nagródź dziesięć sekund spokojnego pozostawania w niej.",
        "setup": [
          "Cichy pokój, opiekun blisko psa",
          "Pies sam wybiera stanie, siad albo leżenie",
          "Nagroda gotowa do podania przy psie"
        ],
        "reps": [
          "Gdy pies wybierze pozycję, powiedz «zostań» raz",
          "Od tej chwili policz spokojnie dziesięć sekund",
          "Wróć do psa, jeśli się poruszyłeś, oznacz i nagródź w wybranej pozycji"
        ],
        "note": "Nie wymagaj siadu tylko dlatego, że tak wygląda poprzednie ćwiczenie. Jeśli pies wstaje wcześniej, następnym razem nagródź krótszą chwilę; nie poprawiaj go ręką. Jeśli 10 sekund jest jeszcze za trudne, ćwicz krótsze przygotowawcze przerwy; nie zaliczaj ich jako tego kroku.",
        "criterion": "Po jednym «zostań» pies pozostaje przez 10 sekund w samodzielnie wybranej pozycji."
      },
      "en": {
        "title": "",
        "instruction": "Let the dog choose a comfortable position; say “stay” once and reward ten calm seconds in it.",
        "setup": [
          "A quiet room, the handler close to the dog",
          "The dog chooses standing, sitting or lying down",
          "A reward ready to deliver beside the dog"
        ],
        "reps": [
          "Once the dog chooses a position, say “stay” once",
          "Only then count ten calm seconds",
          "Return to the dog if you moved, mark and reward in the chosen position"
        ],
        "note": "Do not demand a sit just because the earlier exercise starts there. If the dog gets up sooner, reward a shorter pause next time; do not reposition them by hand. If ten seconds is still too much, practise shorter preparatory pauses; do not score them as this rung.",
        "criterion": "After one “stay”, the dog remains in their freely chosen position for 10 seconds."
      }
    },
    {
      "ordinal": 2,
      "motion": "hold",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "W tej samej spokojnej sytuacji poproś o 20 sekund, przeplatając je łatwiejszymi próbami.",
        "setup": [
          "Opiekun nadal stoi blisko",
          "Pozycja wybrana przez psa, bez ustawiania go ręką"
        ],
        "reps": [
          "Powiedz «zostań» raz, gdy pies sam zajmie pozycję",
          "Policz 20 sekund dopiero od tego momentu",
          "Wróć, oznacz i nagródź, zanim poprosisz o swobodne poruszenie się"
        ],
        "note": "Między dłuższymi próbami wracaj do krótszych. Jeśli pies się ruszy, przerwij tę próbę bez sygnału błędu i następnym razem skróć czekanie.",
        "criterion": "Po jednym «zostań» pies pozostaje w wybranej pozycji przez 20 sekund."
      },
      "en": {
        "title": "",
        "instruction": "In the same calm setting, ask for 20 seconds and mix in easier attempts.",
        "setup": [
          "The handler still stands close",
          "The dog's own chosen position, not placed there by hand"
        ],
        "reps": [
          "Say “stay” once when the dog takes their position",
          "Count 20 seconds only from that moment",
          "Return, mark and reward before inviting the dog to move freely"
        ],
        "note": "Mix shorter attempts between longer ones. If the dog moves, end this attempt without an error signal and shorten the wait next time.",
        "criterion": "After one “stay”, the dog remains in the chosen position for 20 seconds."
      }
    },
    {
      "ordinal": 3,
      "motion": "hold",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Proś o 30 sekund, nie dodając odległości ani nowych bodźców.",
        "setup": [
          "Ten sam cichy pokój i bliska odległość",
          "Pies sam wybiera wygodną pozycję"
        ],
        "reps": [
          "Powiedz «zostań» raz po wyborze pozycji",
          "Policz 30 sekund bez oddalania się",
          "Oznacz i nagródź przy psie, gdy nadal spokojnie pozostaje"
        ],
        "note": "Czas rośnie, ale wszystko inne pozostaje łatwe. Jeśli pozycja przestaje być wygodna, zakończ próbę i pozwól psu odpocząć.",
        "criterion": "Pies pozostaje przez 30 sekund w swojej wybranej pozycji, a opiekun jest blisko."
      },
      "en": {
        "title": "",
        "instruction": "Ask for 30 seconds without adding distance or a new distraction.",
        "setup": [
          "The same quiet room and close distance",
          "The dog chooses a comfortable position themselves"
        ],
        "reps": [
          "Say “stay” once after the position is chosen",
          "Count 30 seconds without moving away",
          "Mark and reward beside the dog while they remain comfortable"
        ],
        "note": "Time grows while everything else stays easy. If the position stops being comfortable, end the attempt and let the dog rest.",
        "criterion": "The dog remains in their chosen position for 30 seconds while the handler stays close."
      }
    },
    {
      "ordinal": 4,
      "motion": "hold",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Wydłuż spokojne pozostawanie do 45 sekund, z krótszymi próbami między długimi.",
        "setup": [
          "Cicho, bez nowego rozproszenia",
          "Pies w swojej wybranej pozycji, opiekun blisko"
        ],
        "reps": [
          "Powiedz «zostań» raz, gdy pies zajmie pozycję",
          "Policz 45 sekund od tej chwili",
          "Oznacz i nagródź przy psie, gdy nadal pozostaje spokojny"
        ],
        "note": "Nie rób pięciu kolejnych długich prób tylko dlatego, że zestaw ma pięć pól. Jeśli pies chce odejść, skończ i wróć do krótszego czasu kiedy indziej.",
        "criterion": "Pies pozostaje w wybranej pozycji przez 45 sekund bez przymusu."
      },
      "en": {
        "title": "",
        "instruction": "Build the calm stay to 45 seconds, with shorter attempts between longer ones.",
        "setup": [
          "Quiet, with no new distraction",
          "The dog in their chosen position, the handler close"
        ],
        "reps": [
          "Say “stay” once after the dog settles into position",
          "Count 45 seconds from then",
          "Mark and reward beside the dog while they remain comfortable"
        ],
        "note": "Do not do five long attempts in a row merely because the set has five slots. If the dog wants to leave, stop and return to a shorter duration another time.",
        "criterion": "The dog remains in the chosen position for 45 seconds without force."
      }
    },
    {
      "ordinal": 5,
      "motion": "hold",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Po jednym «zostań» policz pełne 60 sekund w dowolnie wybranej pozycji przy co najwyżej niewielkim rozproszeniu.",
        "setup": [
          "Spokojne miejsce z co najwyżej niewielkim rozproszeniem",
          "Pies sam wybiera pozycję; opiekun pozostaje blisko"
        ],
        "reps": [
          "Gdy pies wybierze pozycję, powiedz «zostań» raz",
          "Od tej chwili policz pełne 60 sekund, nie zwiększając odległości",
          "Wróć do psa, oznacz i nagródź, gdy wciąż spokojnie pozostaje"
        ],
        "note": "Minuta to cel końcowy z kantonalnego dokumentu, a nie liczba nakazana przez źródło metody. Ukończenie ćwiczenia w aplikacji nie jest zaliczeniem kursu przez instruktora.",
        "criterion": "Pies pozostaje przez co najmniej 60 sekund w swobodnie wybranej pozycji przy co najwyżej niewielkim rozproszeniu."
      },
      "en": {
        "title": "",
        "instruction": "After one “stay”, count a full 60 seconds in any chosen position with at most low distraction.",
        "setup": [
          "A calm place with at most low distraction",
          "The dog chooses a position; the handler stays close"
        ],
        "reps": [
          "When the dog chooses a position, say “stay” once",
          "Only then count a full 60 seconds without increasing the distance",
          "Return, mark and reward while the dog remains comfortable"
        ],
        "note": "One minute is the endpoint in the canton document, not a number prescribed by the teaching source. Completing the app exercise is not an instructor's course assessment.",
        "criterion": "The dog remains in a freely chosen position for at least 60 seconds with at most low distraction."
      }
    }
  ]
}
```

### `Pettrainer/Resources/Content/mistakes-stay-60.json`

```json
[
  {
    "pl": {
      "symptom": "Pies wstaje przed końcem odliczania",
      "why": "Może to oznaczać, że dzisiejszy czas jest dla niego zbyt długi albo jest już zmęczony.",
      "fix": "Zakończ próbę bez sygnału błędu. Następnym razem wróć do krótszego czasu i zrób przerwę, zamiast ustawiać psa z powrotem ręką."
    },
    "en": {
      "symptom": "The dog gets up before the count ends",
      "why": "The duration may be too long today, or the dog may be tired.",
      "fix": "End the attempt without an error signal. Next time return to a shorter duration and take a break instead of placing the dog back by hand."
    }
  },
  {
    "pl": {
      "symptom": "Pies pozostaje tylko w siadzie, choć leżenie wydaje się wygodniejsze",
      "why": "Być może wcześniejszy trening za długo podpowiadał siad jako jedyną poprawną odpowiedź.",
      "fix": "Pozwól psu samemu wybrać wygodną pozycję przed hasłem; nagradzaj ten wybór, bez przesuwania łap lub dociskania ciała."
    },
    "en": {
      "symptom": "The dog stays only in a sit although lying down looks more comfortable",
      "why": "Earlier practice may have suggested for too long that sitting is the only acceptable answer.",
      "fix": "Let the dog choose a comfortable position before the cue; reward that choice without moving their paws or pressing their body."
    }
  },
  {
    "pl": {
      "symptom": "Pies sztywnieje albo niechętnie zmienia pozycję",
      "why": "Może to być dyskomfort lub ból, ale sam wygląd nie ustala przyczyny.",
      "fix": "Przerwij ćwiczenie. Przy sztywnieniu, bólu lub nagłej zmianie ruchu skonsultuj lekarza weterynarii przed dalszym treningiem; nie wydłużaj czasu, żeby to sprawdzić."
    },
    "en": {
      "symptom": "The dog stiffens or hesitates to change position",
      "why": "This may involve discomfort or pain, but appearance alone cannot establish the cause.",
      "fix": "Stop the exercise. With stiffness, pain or a sudden movement change, consult a veterinarian before more practice; do not lengthen the duration as a test."
    }
  }
]
```

### `Pettrainer/Resources/Content/exercises-recall-15m.json`

```json
{
  "id": "recall-15m",
  "category": "advanced",
  "sortOrder": 23,
  "pose": "come",
  "requires": [
    "come"
  ],
  "gear": [
    "treats",
    "longline"
  ],
  "names": {
    "pl": {
      "name": "przywołanie z 15 metrów",
      "description": "Zacznij od 5 m w ciszy, z dala od ruchu i psów, z linką luźno przypiętą do szelek. Zwiększaj dystans, nagradzając powrót i pozostanie obok; celem jest 15 m."
    },
    "en": {
      "name": "recall from 15 metres",
      "description": "Start at 5 m in a quiet place away from traffic and dogs, with a slack line on a harness. Increase distance, rewarding return and staying beside you; the aim is 15 m."
    }
  },
  "tagline": {
    "pl": "Wraca i zostaje przy Tobie",
    "en": "Returns and stays nearby"
  },
  "safety": {
    "pl": "Ćwicz tylko w bezpiecznym, spokojnym miejscu z długą linką przypiętą do wygodnych szelek; nie wypuszczaj psa luzem ani nie pracuj przy ruchu ulicznym, innych psach lub splątanej lince, żeby uzyskać 15 metrów. Nie szarp ani nie przyciągaj psa linką. Odsunięcie się, zamarcie lub wyraźny stres kończą próbę od razu, bez obowiązku kończenia pięciu powtórzeń. Ból albo nagła zmiana zachowania to najpierw lekarz weterynarii. Agresja z historią pogryzienia albo nasilająca się obrona zasobów wymagają certyfikowanego behawiorysty; nie rozwiązuj ich samodzielnym przywoływaniem wśród ludzi lub psów.",
    "en": "Practise only in a safe quiet place with a long line attached to a comfortable harness; do not let the dog off lead or work near traffic, other dogs or a tangled line just to reach 15 metres. Never jerk or reel the dog in with the line. Moving away, freezing or clear distress ends the attempt immediately, with no obligation to finish five repetitions. Pain or a sudden behaviour change starts with your veterinarian. Aggression with a bite history or escalating resource guarding needs a certified behaviour professional; do not try to resolve it by solo recall practice among people or dogs."
  },
  "safetySummary": {
    "pl": "Wycofanie, zamarcie lub stres: przerwij; linka ma być luźna, nie przyciągaj psa ani nie wymuszaj. Ból/nagła zmiana: weterynarz. Agresja z pogryzieniem/nasilająca się obrona zasobów: certyfikowany behawiorysta.",
    "en": "Withdrawal, freezing or distress: stop; keep the line slack, never reel the dog in or force the set. Pain/sudden change: veterinarian. Bite-history aggression/escalating guarding: certified behaviour professional."
  },
  "steps": [
    {
      "ordinal": 1,
      "motion": "recallRoute",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Z pięciu metrów powiedz raz «do mnie» i nagródź bezpośredni powrót do Ciebie.",
        "setup": [
          "Spokojna, bezpieczna przestrzeń z odmierzoną odległością 5 metrów",
          "Długa linka przypięta do szelek, luźna i bez splątania",
          "Nagroda gotowa przy Twoim boku"
        ],
        "reps": [
          "Pozwól psu odejść na 5 metrów w bezpiecznym kierunku",
          "Powiedz «do mnie» raz i poczekaj bez ciągnięcia linki",
          "Oznacz bezpośredni powrót do Ciebie i nagródź przy sobie"
        ],
        "note": "Jeśli pies nie wraca, nie ponaglaj go ani nie przyciągaj. Spokojnie podejdź, skróć dystans w następnym podejściu i pozwól mu znów wybrać powrót.",
        "criterion": "Pies wraca bezpośrednio z 5 metrów po jednym przywołaniu."
      },
      "en": {
        "title": "",
        "instruction": "From five metres, say “come” once and reward a direct return to you.",
        "setup": [
          "A calm safe space with five metres measured out",
          "A loose, untangled long line attached to a harness",
          "A reward ready at your side"
        ],
        "reps": [
          "Let the dog move five metres away in a safe direction",
          "Say “come” once and wait without pulling the line",
          "Mark a direct return to you and reward at your side"
        ],
        "note": "If the dog does not return, do not repeat or draw them in. Walk over calmly, shorten the distance next time and let them choose to return again.",
        "criterion": "The dog returns directly from five metres after one recall cue."
      }
    },
    {
      "ordinal": 2,
      "motion": "recallRoute",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Z ośmiu metrów poproś o ten sam bezpośredni powrót, nadal bez napinania linki.",
        "setup": [
          "Ta sama bezpieczna przestrzeń, 8 metrów bez przeszkód",
          "Linka ma swobodny zapas, nie ma pętli przy łapach"
        ],
        "reps": [
          "Poczekaj, aż pies sam odejdzie na 8 metrów",
          "Powiedz «do mnie» raz",
          "Oznacz bezpośredni powrót i nagródź przy Twoim boku"
        ],
        "note": "Nie dodawaj jednocześnie większego rozproszenia. Jeśli linka się napina lub plącze, zatrzymaj próbę i ułóż ją bez szarpania.",
        "criterion": "Pies wraca bezpośrednio z 8 metrów po jednym przywołaniu."
      },
      "en": {
        "title": "",
        "instruction": "From eight metres, ask for the same direct return while keeping the line slack.",
        "setup": [
          "The same safe space, eight metres without obstacles",
          "Enough slack in the line, no loops around paws"
        ],
        "reps": [
          "Wait until the dog chooses to move eight metres away",
          "Say “come” once",
          "Mark a direct return and reward at your side"
        ],
        "note": "Do not add a bigger distraction at the same time. If the line tightens or tangles, stop the attempt and arrange it without a jerk.",
        "criterion": "The dog returns directly from eight metres after one recall cue."
      }
    },
    {
      "ordinal": 3,
      "motion": "recallRoute",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Z dziesięciu metrów nagródź powrót i spokojne pozostanie przy Tobie do drugiej nagrody.",
        "setup": [
          "10 metrów w bezpiecznej przestrzeni",
          "Dwie małe nagrody w dłoni lub saszetce",
          "Najpierw przy wygodnym dystansie przećwicz krótką przerwę przed drugą nagrodą"
        ],
        "reps": [
          "Powiedz «do mnie» raz, gdy pies jest 10 metrów dalej",
          "Oznacz bezpośredni powrót i podaj pierwszą nagrodę",
          "Po krótkiej przerwie podaj drugą nagrodę, gdy pies nadal jest przy Tobie"
        ],
        "note": "Druga nagroda pomaga psu nie odchodzić natychmiast po powrocie. Jeśli odchodzi, skróć odstęp między nagrodami; nie chwytaj go za obrożę. Najpierw utrwal pozostawanie przy łatwiejszym dystansie, dopiero potem łącz je z 10 metrami.",
        "criterion": "Pies wraca bezpośrednio z 10 metrów i pozostaje przy opiekunie do drugiej nagrody."
      },
      "en": {
        "title": "",
        "instruction": "From ten metres, reward the return and a calm stay by you until a second reward.",
        "setup": [
          "Ten metres in a safe space",
          "Two small rewards in your hand or pouch",
          "First practise a brief pause before the second reward at a comfortable distance"
        ],
        "reps": [
          "Say “come” once when the dog is ten metres away",
          "Mark the direct return and give the first reward",
          "After a short pause give the second reward while the dog is still beside you"
        ],
        "note": "The second reward helps the dog avoid leaving immediately after returning. If they leave, shorten the gap between rewards; do not grab the collar. Establish remaining nearby at an easier distance before combining it with ten metres.",
        "criterion": "The dog returns directly from ten metres and remains by the handler until a second reward."
      }
    },
    {
      "ordinal": 4,
      "motion": "recallRoute",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "W tej samej spokojnej sytuacji poproś o 12 metrów i pozostanie przy Tobie do nagrody.",
        "setup": [
          "Bezpieczne 12 metrów z zapasem linki",
          "Brak ruchu ulicznego, innych psów i splątania"
        ],
        "reps": [
          "Pozwól psu bezpiecznie odejść na 12 metrów",
          "Powiedz «do mnie» raz i poczekaj bez napinania linki",
          "Oznacz bezpośredni powrót, nagródź przy sobie i pozwól zostać przy drugiej nagrodzie"
        ],
        "note": "Gdy dystans rośnie, otoczenie nie może stać się trudniejsze. Jeśli pies nie wraca, spokojnie do niego podejdź i skróć kolejny dystans.",
        "criterion": "Pies wraca bezpośrednio z 12 metrów i pozostaje przy opiekunie do drugiej nagrody."
      },
      "en": {
        "title": "",
        "instruction": "In the same calm setting, ask for 12 metres and remaining beside you until rewarded.",
        "setup": [
          "Twelve safe metres with spare line",
          "No traffic, other dogs or tangles"
        ],
        "reps": [
          "Let the dog move safely twelve metres away",
          "Say “come” once and wait without tightening the line",
          "Mark the direct return, reward beside you and let them remain for a second reward"
        ],
        "note": "As distance grows, the surroundings must not get harder at the same time. If the dog does not return, walk over calmly and shorten the next distance.",
        "criterion": "The dog returns directly from twelve metres and remains by the handler until a second reward."
      }
    },
    {
      "ordinal": 5,
      "motion": "recallRoute",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Z minimum 15 metrów przywołaj psa, nagródź bezpośredni powrót i pozostanie przy Tobie.",
        "setup": [
          "Bezpieczne miejsce z niewielkim rozproszeniem i odmierzone co najmniej 15 metrów",
          "Długa linka na szelkach, bez napięcia lub pętli przy łapach"
        ],
        "reps": [
          "Gdy pies jest co najmniej 15 metrów dalej, powiedz «do mnie» raz",
          "Jeśli pies już wraca, nie powtarzaj hasła. Jeśli nie zaczął wracać, poczekaj co najmniej pięć sekund; możesz powtórzyć raz tylko wtedy, gdy nadal może odpowiedzieć, w przeciwnym razie zakończ próbę i spokojnie podejdź",
          "Po bezpośrednim powrocie oznacz i nagródź przy sobie; podaj kolejną nagrodę, gdy pies nadal jest obok"
        ],
        "note": "Powtórzenie jest dozwolone, nie obowiązkowe. Nigdy nie powtarzaj hasła w kółko ani nie przyciągaj psa linką. Ukończenie w aplikacji nie zastępuje oceny instruktora.",
        "criterion": "Przy niewielkim rozproszeniu pies wraca bezpośrednio z co najmniej 15 metrów na sygnał powtórzony najwyżej raz i pozostaje przy opiekunie."
      },
      "en": {
        "title": "",
        "instruction": "Recall the dog from at least 15 metres and reward a direct return and staying beside you.",
        "setup": [
          "A safe place with low distraction and at least 15 metres measured",
          "A long line on a harness, with no tension or loops around paws"
        ],
        "reps": [
          "When the dog is at least 15 metres away, say “come” once",
          "If the dog is already returning, do not repeat the cue. If they have not started, wait at least five seconds; you may repeat once only if they can still respond, otherwise end the attempt and walk over calmly",
          "After a direct return, mark and reward beside you; give another reward while the dog stays nearby"
        ],
        "note": "A repetition of the cue is permitted, not required. Never call over and over or reel the dog in. Completing the app exercise is not an instructor's assessment.",
        "criterion": "With low distraction, the dog returns directly from at least 15 metres on a cue repeated at most once and remains by the handler."
      }
    }
  ]
}
```

### `Pettrainer/Resources/Content/mistakes-recall-15m.json`

```json
[
  {
    "pl": {
      "symptom": "Pies nie wraca z większej odległości",
      "why": "Może być dziś zbyt daleko albo otoczenie jest trudniejsze, niż wyglądało z bliska.",
      "fix": "Spokojnie podejdź do psa; nie ciągnij go linką. Następnym razem wróć do krótszego dystansu bez zwiększania rozproszenia."
    },
    "en": {
      "symptom": "The dog does not return from the longer distance",
      "why": "The distance may be too much today, or the surroundings may be harder than they looked up close.",
      "fix": "Walk over calmly; do not pull the dog with the line. Next time return to a shorter distance without increasing distraction."
    }
  },
  {
    "pl": {
      "symptom": "Pies wraca, ale od razu odchodzi",
      "why": "Być może powrót zbyt często oznaczał natychmiastowy koniec przyjemnych rzeczy.",
      "fix": "Po powrocie nagródź raz, a po krótkiej przerwie ponownie przy sobie. Nie chwytaj psa za obrożę, żeby wymusić pozostanie."
    },
    "en": {
      "symptom": "The dog returns but immediately leaves again",
      "why": "Returning may too often have meant the immediate end of enjoyable things.",
      "fix": "Reward once on arrival and again after a short pause beside you. Do not grab the collar to force the dog to stay."
    }
  },
  {
    "pl": {
      "symptom": "Linka się plącze albo napina",
      "why": "Może brakować miejsca lub zapasu linki na bezpieczny powrót.",
      "fix": "Zatrzymaj próbę i rozplącz linkę bez szarpania. Wybierz krótszy odcinek i więcej wolnej przestrzeni; przy bólu albo nagłej zmianie chodu najpierw lekarz weterynarii."
    },
    "en": {
      "symptom": "The line tangles or becomes tight",
      "why": "There may not be enough room or slack for a safe return.",
      "fix": "Stop the attempt and untangle the line without jerking. Choose a shorter stretch and more open space; pain or a sudden gait change starts with your veterinarian."
    }
  }
]
```

### `Pettrainer/Resources/Content/exercises-side-switch.json`

```json
{
  "id": "side-switch",
  "category": "advanced",
  "sortOrder": 24,
  "pose": "stand",
  "requires": [
    "leash"
  ],
  "gear": [
    "treats",
    "lead"
  ],
  "names": {
    "pl": {
      "name": "zmień stronę",
      "description": "W spokojnym miejscu prowadź psa łukiem za Tobą; ćwicz obie strony, potem wygaszaj smakołyk i dodaj sygnał. Celem jest dobrowolna zmiana po jednym haśle i geście."
    },
    "en": {
      "name": "switch sides",
      "description": "In a quiet place, guide the dog in an arc behind you; practise both sides, then fade the treat and add a cue. Aim for a voluntary side change on one cue and gesture."
    }
  },
  "tagline": {
    "pl": "Druga strona bez szarpania",
    "en": "The other side without a pull"
  },
  "safety": {
    "pl": "Ćwicz w przestronnym, spokojnym miejscu, z luźną smyczą i drogą za Tobą wolną dla psa; nie przeciskaj go między nogami ani nie ciągnij przez ulicę. Odsunięcie się, zamarcie albo wyraźny stres kończą próbę od razu, bez obowiązku kończenia pięciu powtórzeń. Ból, kulawizna lub nagła zmiana ruchu to najpierw lekarz weterynarii. Agresja z historią pogryzienia albo nasilająca się obrona zasobów wymaga certyfikowanego behawiorysty; nie trenuj wtedy mijania bodźców samodzielnie. Ruch pokazany na diagramie jest drogą psa za opiekunem, nie pociągnięciem smyczą.",
    "en": "Practise in a roomy quiet place with a slack lead and a clear route behind you; do not squeeze the dog between your legs or pull them across a road. Moving away, freezing or clear distress ends the attempt immediately, with no obligation to finish five repetitions. Pain, lameness or a sudden movement change starts with your veterinarian. Aggression with a bite history or escalating resource guarding needs a certified behaviour professional; do not practise passing triggers on your own in those cases. The diagram shows the dog's route behind the handler, never a pull on the lead."
  },
  "safetySummary": {
    "pl": "Wycofanie, zamarcie lub stres: przerwij; nie ciągnij smyczą ani przy jezdni. Kulawizna/ból/nagła zmiana: weterynarz. Agresja z pogryzieniem/nasilająca się obrona: certyfikowany behawiorysta.",
    "en": "Withdrawal, freezing or distress: stop; never pull the dog or practise by roads. Lameness/pain/sudden change: veterinarian. Bite-history aggression/escalating guarding: certified behaviour professional."
  },
  "steps": [
    {
      "ordinal": 1,
      "motion": "sideSwitchLR",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Gdy pies stoi po Twojej lewej stronie, poprowadź smakołyk szerokim łukiem za sobą na prawą stronę.",
        "setup": [
          "Spokojne miejsce z wolną przestrzenią za Tobą",
          "Pies po Twojej lewej stronie, smycz luźna",
          "Smakołyk blisko nosa w prawej dłoni"
        ],
        "reps": [
          "Stań nieruchomo i pokaż smakołyk przy nosie psa",
          "Powoli zatocz nim szeroki łuk za swoimi nogami",
          "Gdy pies sam stanie po prawej stronie, oznacz i nagródź tam"
        ],
        "note": "Nie idź w psa i nie skracaj smyczy, żeby go przeprowadzić. Jeśli nie chce przejść, nagródź krótszy fragment łuku w następnej próbie. Przed próbą bez psa przećwicz szeroki ruch ręki; smycz trzymaj luźno drugą ręką i przełóż ją dopiero po nagrodzie.",
        "criterion": "Pies dobrowolnie przechodzi z lewej na prawą stronę opiekuna za smakołykiem."
      },
      "en": {
        "title": "",
        "instruction": "With the dog on your left, guide a treat in a wide arc behind you to your right side.",
        "setup": [
          "A calm place with space behind you",
          "The dog on your left, lead slack",
          "A treat near their nose in your right hand"
        ],
        "reps": [
          "Stand still and show the treat at the dog's nose",
          "Slowly trace a wide arc behind your legs",
          "When the dog chooses to stand on your right, mark and reward there"
        ],
        "note": "Do not step into the dog or shorten the lead to move them. If they will not cross, pay a shorter part of the arc next time. Rehearse the wide hand movement without the dog first; keep the lead slack in the other hand and transfer it only after rewarding.",
        "criterion": "The dog voluntarily moves from the handler's left to their right, following the treat."
      }
    },
    {
      "ordinal": 2,
      "motion": "sideSwitchRL",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Z prawej strony poprowadź psa łukiem za sobą na lewą, nadal bez ruchu smyczą.",
        "setup": [
          "Ta sama wolna przestrzeń",
          "Pies po prawej, smycz luźna",
          "Smakołyk blisko nosa w lewej dłoni"
        ],
        "reps": [
          "Pokaż smakołyk przy nosie",
          "Zatocz szeroki łuk za swoimi nogami w lewo",
          "Oznacz i nagródź, gdy pies sam stanie po lewej stronie"
        ],
        "note": "Drugi kierunek może wymagać krótszego łuku na początku; nie ustawiaj psa rękami. Każde powtórzenie dotyczy tylko jednej strony. Przećwicz ten sam ruch bez psa, a smycz przełóż do drugiej dłoni dopiero po nagrodzie.",
        "criterion": "Pies dobrowolnie przechodzi z prawej na lewą stronę opiekuna za smakołykiem."
      },
      "en": {
        "title": "",
        "instruction": "From the right, guide the dog in an arc behind you to the left, without moving the lead.",
        "setup": [
          "The same free space",
          "The dog on your right, lead slack",
          "A treat near their nose in your left hand"
        ],
        "reps": [
          "Show the treat at the nose",
          "Trace a wide arc behind your legs to the left",
          "Mark and reward when the dog chooses to stand on your left"
        ],
        "note": "The second direction may need a shorter arc at first; do not position the dog by hand. Each repetition works one direction only. Rehearse the same movement without the dog and move the lead to the other hand only after rewarding.",
        "criterion": "The dog voluntarily moves from the handler's right to their left, following the treat."
      }
    },
    {
      "ordinal": 3,
      "motion": "sideSwitchLR",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Przeprowadź psa z lewej na prawą stronę tym samym gestem pustej dłoni; nagródź z drugiej ręki.",
        "setup": [
          "Pies po lewej, smycz luźna",
          "Dłoń prowadząca pusta, nagroda w drugiej ręce"
        ],
        "reps": [
          "Pustą dłonią zatocz znany szeroki łuk za sobą",
          "Poczekaj, aż pies sam przejdzie na prawą stronę",
          "Oznacz i nagródź z drugiej ręki po prawej stronie"
        ],
        "note": "Nie pokazuj jedzenia w ręce prowadzącej. Jeśli pies się zatrzymuje, wróć na chwilę do łuku ze smakołykiem.",
        "criterion": "Pies przechodzi z lewej na prawą stronę za pustym gestem; nagroda przychodzi z drugiej ręki."
      },
      "en": {
        "title": "",
        "instruction": "Guide the dog from left to right with the same empty-hand movement; reward from the other hand.",
        "setup": [
          "The dog on your left, lead slack",
          "The guiding hand empty, the reward in the other hand"
        ],
        "reps": [
          "Trace the familiar wide arc behind you with an empty hand",
          "Wait for the dog to choose to cross to your right",
          "Mark and reward from the other hand on the right"
        ],
        "note": "Keep food out of the guiding hand. If the dog stops, return briefly to the arc with a treat.",
        "criterion": "The dog moves left to right following an empty gesture, paid from the other hand."
      }
    },
    {
      "ordinal": 4,
      "motion": "sideSwitchRL",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Powtórz pusty gest z prawej na lewą stronę, bez prowadzenia smyczą.",
        "setup": [
          "Pies po prawej, smycz luźna",
          "Dłoń prowadząca pusta, nagroda w drugiej ręce"
        ],
        "reps": [
          "Zatocz pustą dłonią łuk za sobą w lewo",
          "Poczekaj na dobrowolne przejście psa",
          "Oznacz i nagródź po lewej stronie"
        ],
        "note": "Wciąż stoisz w miejscu. Jeśli łuk jest za trudny, wróć do krótszego fragmentu zamiast popychać psa.",
        "criterion": "Pies przechodzi z prawej na lewą stronę za pustym gestem."
      },
      "en": {
        "title": "",
        "instruction": "Repeat the empty gesture from right to left, without steering with the lead.",
        "setup": [
          "The dog on your right, lead slack",
          "The guiding hand empty, reward in the other hand"
        ],
        "reps": [
          "Trace the arc left behind you with the empty hand",
          "Wait for the dog's voluntary crossing",
          "Mark and reward on the left"
        ],
        "note": "You still stand in place. If the arc is too hard, return to a shorter part instead of pushing the dog.",
        "criterion": "The dog moves right to left following an empty gesture."
      }
    },
    {
      "ordinal": 5,
      "motion": "sideSwitchLR",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Powiedz «zmień» raz, odczekaj chwilę i pokaż mały gest z lewej na prawą stronę.",
        "setup": [
          "Pies po lewej, luźna smycz",
          "Mały gest pustej dłoni za Tobą"
        ],
        "reps": [
          "Powiedz «zmień» raz przed gestem",
          "Odczekaj chwilę i pokaż mały łuk dłonią za sobą",
          "Oznacz przejście psa na prawą stronę i nagródź tam"
        ],
        "note": "Hasło jest sygnałem przed gestem; nie powtarzaj go w kółko. Gdy pies nie przechodzi, wróć do większego pustego gestu w następnej próbie.",
        "criterion": "Jedno «zmień» i mały gest dają dobrowolne przejście z lewej na prawą stronę."
      },
      "en": {
        "title": "",
        "instruction": "Say “switch” once, pause, then show a small left-to-right gesture.",
        "setup": [
          "The dog on your left, lead slack",
          "A small empty-hand gesture behind you"
        ],
        "reps": [
          "Say “switch” once before the gesture",
          "Pause briefly and show a small hand arc behind you",
          "Mark the move to your right and reward there"
        ],
        "note": "The word is a cue before the gesture; do not repeat it over and over. If the dog does not cross, return to a larger empty gesture next time.",
        "criterion": "One “switch” plus a small gesture produces a voluntary move from left to right."
      }
    },
    {
      "ordinal": 6,
      "motion": "sideSwitchRL",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Na hasło «zmień» i mały gest pies przechodzi z prawej na lewą stronę.",
        "setup": [
          "Pies po prawej, smycz luźna",
          "Mały pusty gest w stronę lewej"
        ],
        "reps": [
          "Powiedz «zmień» raz, zanim poruszysz ręką",
          "Po chwili pokaż mały łuk dłonią za sobą w lewo",
          "Oznacz dobrowolne przejście na lewą stronę i nagródź tam"
        ],
        "note": "Cel kantonalny dopuszcza najwyżej jedno powtórzenie sygnału, ale nie jest ono potrzebne, jeśli pies już reaguje. Sukces aplikacji nie jest podpisem instruktora.",
        "criterion": "Jedno «zmień» i mały gest dają dobrowolne przejście z prawej na lewą stronę."
      },
      "en": {
        "title": "",
        "instruction": "On “switch” plus a small gesture, the dog moves from your right to your left.",
        "setup": [
          "The dog on your right, lead slack",
          "A small empty gesture toward the left"
        ],
        "reps": [
          "Say “switch” once before moving your hand",
          "After a moment show a small hand arc behind you to the left",
          "Mark the voluntary move to the left and reward there"
        ],
        "note": "The canton goal allows at most one cue repetition, but it is unnecessary when the dog already responds. Success in the app is not an instructor's signature.",
        "criterion": "One “switch” plus a small gesture produces a voluntary move from right to left."
      }
    }
  ]
}
```

### `Pettrainer/Resources/Content/mistakes-side-switch.json`

```json
[
  {
    "pl": {
      "symptom": "Pies nie chce przejść za Twoimi nogami",
      "why": "Być może droga jest zbyt ciasna albo ręka znika za szybko z pola widzenia.",
      "fix": "Zostań w miejscu, zwiększ odstęp i nagródź krótszy fragment łuku. Nie wpychaj psa między nogi i nie prowadź go smyczą."
    },
    "en": {
      "symptom": "The dog will not go behind your legs",
      "why": "The route may be too narrow, or the guiding hand may disappear from view too quickly.",
      "fix": "Stand still, make more room and reward a shorter part of the arc. Do not squeeze the dog between your legs or steer with the lead."
    }
  },
  {
    "pl": {
      "symptom": "Pies idzie tylko wtedy, gdy widzi smakołyk",
      "why": "Może jeszcze polegać na widocznym jedzeniu zamiast na ruchu pustej dłoni.",
      "fix": "Wróć do łatwego łuku; pokaż ten sam ruch pustą ręką i podaj nagrodę z drugiej, gdy pies dojdzie na drugą stronę."
    },
    "en": {
      "symptom": "The dog only crosses when the treat is visible",
      "why": "They may still rely on visible food rather than the empty-hand movement.",
      "fix": "Return to an easy arc; show the same movement with an empty hand and reward from the other once the dog reaches the opposite side."
    }
  },
  {
    "pl": {
      "symptom": "Pies sztywnieje przy zmianie strony",
      "why": "Może to wynikać z dyskomfortu ruchu, ciasnego przejścia albo bólu; jedna reakcja nie rozstrzyga przyczyny.",
      "fix": "Zatrzymaj ćwiczenie. Przy bólu, kulawiźnie lub nagłej zmianie ruchu najpierw lekarz weterynarii; nie zwiększaj trudności, żeby sprawdzić, co się stanie."
    },
    "en": {
      "symptom": "The dog stiffens during a side change",
      "why": "Movement discomfort, a narrow route or pain may be involved; one response cannot establish a cause.",
      "fix": "Stop the exercise. With pain, lameness or a sudden change in movement, see your veterinarian first; do not make it harder to see what happens."
    }
  }
]
```

### `Pettrainer/Resources/Content/exercises-loose-lead-50m.json`

```json
{
  "id": "loose-lead-50m",
  "category": "advanced",
  "sortOrder": 25,
  "pose": "stand",
  "requires": [
    "leash"
  ],
  "gear": [
    "lead",
    "treats"
  ],
  "names": {
    "pl": {
      "name": "50 metrów na luźnej smyczy",
      "description": "Zacznij od 5 m na cichej trasie poza ruchem, nagradzaj luźną smycz przy boku. Stopniowo wydłużaj ją; celem jest ciągłe 50 m, bez ciągnięcia."
    },
    "en": {
      "name": "50 metres on a slack lead",
      "description": "Start with 5 m on a quiet route away from traffic, rewarding a slack lead at your side. Gradually lengthen it; aim for 50 continuous metres without pulling."
    }
  },
  "tagline": {
    "pl": "Dystans bez napięcia",
    "en": "Distance without lead tension"
  },
  "safety": {
    "pl": "Zacznij w spokojnym miejscu na wygodnych, nieuciskających szelkach lub obroży i zwykłej smyczy. Przerwij próbę, gdy pies się wycofuje, zastyga, wyraźnie się stresuje albo smycz się napina; stań spokojnie, nigdy nie szarp smyczą i nie ciągnij psa, aby ukończyć odcinek. Nie trzeba kończyć pięciu powtórzeń. Ból, kulawizna lub nagła zmiana chodu to najpierw lekarz weterynarii. Agresja z historią pogryzienia albo nasilająca się obrona zasobów wymagają certyfikowanego behawiorysty, nie samodzielnej ekspozycji przy przechodniach. Nie ćwicz w ruchu ulicznym tylko po to, by odmierzyć 50 metrów.",
    "en": "Start in a quiet place with a comfortable non-tightening harness or collar and a regular lead. End the attempt if the dog withdraws, freezes, is clearly distressed or the lead tightens; stop calmly, never jerk the lead or pull the dog to finish the stretch. There is no need to complete five repetitions. Pain, lameness or a sudden gait change starts with your veterinarian. Aggression with a bite history or escalating resource guarding needs a certified behaviour professional, not solo exposure near passers-by. Do not practise among traffic just to measure 50 metres."
  },
  "safetySummary": {
    "pl": "Napięcie smyczy, wycofanie, zamarcie lub stres: zatrzymaj próbę bez szarpania; nie wymuszaj. Kulawizna/ból/nagła zmiana: weterynarz. Agresja z pogryzieniem/nasilająca się obrona: certyfikowany behawiorysta.",
    "en": "Lead tension, withdrawal, freezing or distress: stop without jerking; do not force reps. Lameness/pain/sudden change: veterinarian. Bite-history aggression/escalating guarding: certified behaviour professional."
  },
  "steps": [
    {
      "ordinal": 1,
      "motion": "slackWalk",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Przejdź pięć odmierzonych metrów, nagradzając psa przy Twoim boku, gdy smycz jest luźna.",
        "setup": [
          "Spokojna, bezpieczna przestrzeń z odcinkiem 5 metrów",
          "Wygodny sprzęt, zwykła luźna smycz, nagroda przy boku psa"
        ],
        "reps": [
          "Stań z psem po wygodnej dla niego stronie",
          "Idź 5 metrów, nagradzając przy boku za luźną smycz",
          "Zatrzymaj się i oznacz po przejściu całego odcinka bez napięcia"
        ],
        "note": "Jeśli smycz się napnie przed końcem, zatrzymaj próbę bez korekty lub sygnału błędu. Następnym razem poproś o krótszy odcinek.",
        "criterion": "Pies przechodzi ciągłe 5 metrów przy opiekunie z luźną smyczą."
      },
      "en": {
        "title": "",
        "instruction": "Walk a measured five metres, rewarding the dog at your side while the lead stays slack.",
        "setup": [
          "A calm safe place with a measured five-metre stretch",
          "Comfortable equipment, a regular slack lead and rewards at the dog's side"
        ],
        "reps": [
          "Stand with the dog on a comfortable side",
          "Walk five metres, rewarding beside you for a slack lead",
          "Stop and mark after the whole stretch without tension"
        ],
        "note": "If the lead tightens before the end, stop the attempt without a correction or error signal. Ask for less distance next time.",
        "criterion": "The dog walks a continuous five metres beside the handler with a slack lead."
      }
    },
    {
      "ordinal": 2,
      "motion": "slackWalk",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Wydłuż ten sam spokojny spacer do dziesięciu metrów bez napięcia smyczy.",
        "setup": [
          "Odmierzone 10 metrów bez nowych rozproszeń",
          "Nagrody w zasięgu ręki przy stronie psa"
        ],
        "reps": [
          "Rusz spokojnie z luźną smyczą",
          "Przejdź 10 metrów, nagradzając przy boku za luz",
          "Oznacz tylko ciągły odcinek z luźną smyczą"
        ],
        "note": "Nie wydłużaj jednocześnie odstępu między nagrodami i trasy. Jeśli pies chce węszyć, przerwij próbę i daj mu na to przestrzeń.",
        "criterion": "Pies przechodzi ciągłe 10 metrów przy opiekunie z luźną smyczą."
      },
      "en": {
        "title": "",
        "instruction": "Lengthen the same calm walk to ten metres without tension in the lead.",
        "setup": [
          "A measured ten metres with no new distractions",
          "Rewards within reach on the dog's side"
        ],
        "reps": [
          "Set off calmly with the lead slack",
          "Walk ten metres, rewarding at your side for slack",
          "Mark only a continuous stretch on a loose lead"
        ],
        "note": "Do not lengthen both the distance between rewards and the route at once. If the dog wants to sniff, end the attempt and give them room to do so.",
        "criterion": "The dog walks a continuous ten metres beside the handler with a slack lead."
      }
    },
    {
      "ordinal": 3,
      "motion": "slackWalk",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Przejdź 20 metrów, utrzymując smycz luźną i nagradzając obok psa.",
        "setup": [
          "Odmierzone 20 metrów w spokojnym miejscu",
          "Smycz ma swobodny łuk, nie jest skrócona na sztywno"
        ],
        "reps": [
          "Zacznij od psa obok Ciebie",
          "Przejdź 20 metrów z nagrodami podawanymi przy jego boku",
          "Oznacz ciągły odcinek bez napięcia"
        ],
        "note": "Dwadzieścia metrów to nie to samo co dwadzieścia kroków ze starszego ćwiczenia. Jeśli smycz się napina, spokojnie stań i zakończ tę próbę bez szarpnięcia.",
        "criterion": "Pies przechodzi ciągłe 20 metrów przy opiekunie z luźną smyczą."
      },
      "en": {
        "title": "",
        "instruction": "Walk 20 metres with the lead slack and rewards delivered beside the dog.",
        "setup": [
          "A measured 20 metres in a quiet place",
          "The lead has a loose curve rather than being held tight"
        ],
        "reps": [
          "Start with the dog beside you",
          "Walk 20 metres, delivering rewards at their side",
          "Mark a continuous stretch without tension"
        ],
        "note": "Twenty metres is not the same as twenty steps in the earlier exercise. If the lead tightens, stop calmly and end this attempt without a jerk.",
        "criterion": "The dog walks a continuous 20 metres beside the handler with a slack lead."
      }
    },
    {
      "ordinal": 4,
      "motion": "slackWalk",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Na tej samej trasie przejdź spokojnie 35 metrów bez napinania smyczy.",
        "setup": [
          "Odmierzone 35 metrów z możliwością odejścia",
          "Brak nowych osób lub psów na trasie"
        ],
        "reps": [
          "Rusz spokojnie, gdy pies jest gotów",
          "Przejdź 35 metrów z nagrodami przy jego boku",
          "Oznacz, jeśli cała trasa pozostała na luźnej smyczy"
        ],
        "note": "Jeśli potrzebna jest przerwa, zrób ją; niedokończony odcinek nie jest powodem do ciągnięcia psa dalej. Następnym razem skróć dystans.",
        "criterion": "Pies przechodzi ciągłe 35 metrów przy opiekunie z luźną smyczą."
      },
      "en": {
        "title": "",
        "instruction": "On the same route, walk a calm 35 metres without tightening the lead.",
        "setup": [
          "A measured 35 metres with an exit",
          "No new people or dogs along the route"
        ],
        "reps": [
          "Start calmly when the dog is ready",
          "Walk 35 metres with rewards at their side",
          "Mark if the whole route stayed on a slack lead"
        ],
        "note": "If a break is needed, take it; an unfinished stretch is no reason to pull the dog onward. Shorten the distance next time.",
        "criterion": "The dog walks a continuous 35 metres beside the handler with a slack lead."
      }
    },
    {
      "ordinal": 5,
      "motion": "slackWalk",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Przy niewielkim rozproszeniu przejdź odmierzony odcinek 50 metrów na luźnej smyczy.",
        "setup": [
          "Odmierzona, bezpieczna trasa 50 metrów przy niewielkim rozproszeniu",
          "Wygodna smycz z luzem, nagroda przy boku psa"
        ],
        "reps": [
          "Rozpocznij, gdy pies może iść przy Tobie bez napięcia",
          "Przejdź ciągłe 50 metrów, nagradzając spokojny luz przy boku",
          "Oznacz po zakończeniu trasy bez napięcia smyczy"
        ],
        "note": "Pięćdziesiąt metrów pochodzi z celów kantonu, nie ze źródła metody. Ukończenie tego ćwiczenia w aplikacji nie zastępuje potwierdzenia przez uprawnioną osobę prowadzącą.",
        "criterion": "Pies przechodzi ciągłe 50 metrów przy niewielkim rozproszeniu na luźnej smyczy."
      },
      "en": {
        "title": "",
        "instruction": "With low distraction, walk a measured 50-metre stretch on a slack lead.",
        "setup": [
          "A measured safe 50-metre route with low distraction",
          "Comfortable slack lead, reward at the dog's side"
        ],
        "reps": [
          "Begin when the dog can move beside you without tension",
          "Walk a continuous 50 metres, rewarding calm slack at their side",
          "Mark after the route ends with no lead tension"
        ],
        "note": "Fifty metres comes from the canton objectives, not the teaching source. Completing this app exercise does not replace confirmation by an authorized instructor.",
        "criterion": "The dog walks a continuous 50 metres with low distraction on a slack lead."
      }
    }
  ]
}
```

### `Pettrainer/Resources/Content/mistakes-loose-lead-50m.json`

```json
[
  {
    "pl": {
      "symptom": "Smycz napina się przed końcem odcinka",
      "why": "Może to oznaczać, że dystans lub rozproszenie wzrosły szybciej niż gotowość psa.",
      "fix": "Zatrzymaj się spokojnie bez szarpnięcia, zakończ tę próbę i kolejnym razem wróć do krótszego odcinka w łatwiejszym miejscu."
    },
    "en": {
      "symptom": "The lead tightens before the stretch ends",
      "why": "The distance or distraction may have grown faster than the dog's readiness.",
      "fix": "Stop calmly without a jerk, end this attempt and return to a shorter stretch in an easier place next time."
    }
  },
  {
    "pl": {
      "symptom": "Pies zatrzymuje się, żeby powąchać podłoże",
      "why": "Bywa, że trasa jest za długa na jedną spokojną próbę albo pies potrzebuje przerwy na węszenie.",
      "fix": "Pozwól na przerwę i nie ciągnij psa dalej. W następnym podejściu odmierz krótszy odcinek; nie licz przerwy jako ciągłych metrów."
    },
    "en": {
      "symptom": "The dog stops to sniff the ground",
      "why": "The route may be too long for one calm attempt, or the dog may need a sniffing break.",
      "fix": "Allow a break and do not pull the dog on. Measure a shorter stretch next time; do not count the break as continuous metres."
    }
  },
  {
    "pl": {
      "symptom": "Pies nagle zaczyna ciągnąć lub kuleć",
      "why": "Może to wiązać się z bólem albo zmianą zdrowia, której nie rozstrzygnie samo ćwiczenie.",
      "fix": "Przerwij ćwiczenie. Przy kulawiźnie, bólu lub nagłej zmianie zachowania najpierw skontaktuj się z lekarzem weterynarii; nie próbuj dotrwać do 50 metrów."
    },
    "en": {
      "symptom": "The dog suddenly starts pulling or limping",
      "why": "Pain or a health change may be involved; this exercise cannot establish the cause.",
      "fix": "Stop the exercise. With lameness, pain or a sudden behaviour change, consult your veterinarian first; do not push through to 50 metres."
    }
  }
]
```

### `Pettrainer/Resources/Content/exercises-muzzle-10s.json`

```json
{
  "id": "muzzle-10s",
  "category": "foundation",
  "sortOrder": 26,
  "pose": "stand",
  "requires": [
    "muzzle"
  ],
  "gear": [
    "treats",
    "basket-muzzle"
  ],
  "names": {
    "pl": {
      "name": "pysk w kagańcu przez 10 sekund",
      "description": "Pokaż pusty kosz z rozpiętymi paskami. Pies dobrowolnie wkłada pysk; stopniowo wydłużaj z 3 do 10 s, nagradzając z przodu. Celem jest 10 s bez unikania; pies może odejść."
    },
    "en": {
      "name": "nose in the muzzle for 10 seconds",
      "description": "Present an empty basket with straps undone. The dog chooses nose-in; gradually build from 3 to 10 seconds, rewarding at the front. Aim for 10 seconds without avoidance; the dog may leave."
    }
  },
  "tagline": {
    "pl": "Nos wchodzi sam i może wyjść",
    "en": "The nose goes in and may come out"
  },
  "safety": {
    "pl": "Kaganiec koszowy musi pozwalać psu dyszeć, pić i przyjmować nagrody, bez ucisku na pysk lub oczy. Pies zawsze może sam wycofać pysk: nie wciskaj go, nie trzymaj głowy ani nie zapinaj pasków, żeby odliczyć czas. Wycofanie, zamarcie, pocieranie kagańca lub wyraźny stres kończą próbę od razu — zdejmij kaganiec spokojnie, nie odliczaj dalej ani nie kończ na siłę pięciu powtórzeń. Ból, otarcie lub nagła zmiana zachowania to najpierw lekarz weterynarii. Agresja z historią pogryzienia, nasilająca się obrona zasobów lub lęk przy dotykaniu pyska wymagają certyfikowanego behawiorysty przed samodzielnym treningiem. Kaganiec nie leczy lęku i nie zastępuje bezpiecznego dystansu.",
    "en": "The basket muzzle must allow panting, drinking and rewards, without pressure on the mouth or eyes. The dog may withdraw their nose at any time: never push it in, hold the head or fasten the straps to run out the clock. Withdrawal, freezing, rubbing the muzzle or clear distress ends the attempt right away — remove it calmly, do not keep counting or force five repetitions to finish. Pain, chafing or a sudden behaviour change starts with your veterinarian. Aggression with a bite history, escalating resource guarding or fear of face touch needs a certified behaviour professional before solo training. A muzzle does not treat fear or replace safe distance."
  },
  "safetySummary": {
    "pl": "Wycofanie, zamarcie, pocieranie lub stres: przerwij; nie przytrzymuj pyska ani nie wymuszaj prób. Otarcie/ból/nagła zmiana: weterynarz. Lęk dotyku pyska lub agresja z pogryzieniem/nasilająca się obrona: certyfikowany behawiorysta.",
    "en": "Withdrawal, freezing, rubbing or distress: stop; never hold the muzzle or force reps. Chafing/pain/sudden change: veterinarian. Face-touch fear or bite-history aggression/escalating guarding: certified behaviour professional."
  },
  "steps": [
    {
      "ordinal": 1,
      "motion": "muzzleTarget",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Pokaż pusty, nieruchomy kaganiec i nagródź trzy sekundy dobrowolnego trzymania pyska w środku.",
        "setup": [
          "Cichy pokój, kaganiec koszowy na wysokości nosa",
          "Pasy luźne i rozpięte, nic nie leży w koszu",
          "Nagroda gotowa do podania przez szczelinę z przodu kosza przy pysku"
        ],
        "reps": [
          "Poczekaj, aż pies sam włoży nos do nieruchomego kagańca",
          "Od tej chwili policz trzy sekundy, nie przytrzymując pyska",
          "Oznacz i podaj nagrodę przez szczelinę z przodu kosza przy pysku, pozwalając psu wyjąć nos"
        ],
        "note": "Nie zaczynaj liczyć od pokazania kagańca. Gdy pies wycofa nos wcześniej, przerwij próbę bez sygnału błędu i wróć do łatwiejszego etapu poprzedniego ćwiczenia. Jeśli trzy sekundy są jeszcze za trudne, ćwicz krótsze przygotowawcze próby bez zaliczania ich jako tego kroku.",
        "criterion": "Pies sam wkłada nos do niezapiętego kagańca i pozostaje przez 3 sekundy bez oznak unikania."
      },
      "en": {
        "title": "",
        "instruction": "Show an empty still muzzle and reward three seconds of voluntary nose-in.",
        "setup": [
          "A quiet room, basket muzzle at nose height",
          "Straps loose and undone, nothing preloaded inside",
          "Reward ready through a gap at the front of the basket near the mouth"
        ],
        "reps": [
          "Wait for the dog to put their nose into the still muzzle themselves",
          "Only then count three seconds without holding the face",
          "Mark and give the reward through a gap at the front of the basket near the mouth, allowing the dog to withdraw"
        ],
        "note": "Do not start counting when you show the muzzle. If the nose comes out early, end the attempt without an error signal and return to an easier rung of the earlier exercise. If three seconds is still too much, practise shorter preparatory attempts without scoring them as this rung.",
        "criterion": "The dog inserts their nose into the unfastened muzzle and stays for 3 seconds without avoidance."
      }
    },
    {
      "ordinal": 2,
      "motion": "muzzleTarget",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Wydłuż dobrowolne pozostawanie pyska w niezapiętym kagańcu do pięciu sekund.",
        "setup": [
          "Ten sam cichy pokój i pusty kaganiec",
          "Pasy rozpięte, nagroda przez szczelinę z przodu kosza przy pysku"
        ],
        "reps": [
          "Poczekaj na samodzielne włożenie nosa",
          "Policz pięć sekund od tej chwili, nie przesuwając kagańca ku psu",
          "Oznacz, nagródź przez szczelinę z przodu kosza przy pysku i pozwól psu wyjść"
        ],
        "note": "Przeplataj dłuższe próby krótszymi, jeśli pies zaczyna się spieszyć z wyjściem. Nie używaj zapięcia jako pomocy.",
        "criterion": "Pies sam pozostaje z nosem w niezapiętym kagańcu przez 5 sekund bez oznak unikania."
      },
      "en": {
        "title": "",
        "instruction": "Lengthen voluntary nose-in with the unfastened muzzle to five seconds.",
        "setup": [
          "The same quiet room and empty muzzle",
          "Straps undone, reward through a gap at the front of the basket near the mouth"
        ],
        "reps": [
          "Wait for the dog to insert their nose on their own",
          "Count five seconds from then without moving the muzzle toward the dog",
          "Mark, reward through a gap at the front of the basket near the mouth and let the dog leave"
        ],
        "note": "Mix shorter attempts between longer ones if the dog starts hurrying out. Never use fastening as help.",
        "criterion": "The dog voluntarily keeps their nose in the unfastened muzzle for 5 seconds without avoidance."
      }
    },
    {
      "ordinal": 3,
      "motion": "muzzleTarget",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Poproś o siedem spokojnych sekund w pustym, niezapiętym kagańcu.",
        "setup": [
          "Kaganiec trzymany nieruchomo na wysokości nosa",
          "Pasy rozpięte; pies stoi swobodnie"
        ],
        "reps": [
          "Poczekaj, aż pies sam włoży nos",
          "Od kontaktu pyska z wnętrzem policz siedem sekund",
          "Oznacz i nagródź przez szczelinę z przodu kosza przy pysku, pozostawiając psu możliwość wyjścia"
        ],
        "note": "Jeśli pies zastyga lub pociera kaganiec, nie uznawaj bezruchu za spokój — skończ próbę i sprawdź dopasowanie z weterynarzem przy bólu lub otarciu.",
        "criterion": "Pies dobrowolnie trzyma nos w niezapiętym kagańcu przez 7 spokojnych sekund bez unikania."
      },
      "en": {
        "title": "",
        "instruction": "Ask for seven calm seconds in the empty, unfastened muzzle.",
        "setup": [
          "The muzzle held still at nose height",
          "Straps undone; the dog standing freely"
        ],
        "reps": [
          "Wait for the dog to put their nose in on their own",
          "Count seven seconds from contact inside the basket",
          "Mark and pay through a gap at the front of the basket near the mouth, leaving the dog free to withdraw"
        ],
        "note": "If the dog freezes or rubs the muzzle, do not mistake stillness for calm — end the attempt and check fit with a veterinarian if there is pain or chafing.",
        "criterion": "The dog voluntarily keeps their nose in the unfastened muzzle for 7 calm seconds without avoidance."
      }
    },
    {
      "ordinal": 4,
      "motion": "muzzleTarget",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Policz minimum dziesięć sekund od samodzielnego włożenia pyska do niezapiętego kagańca.",
        "setup": [
          "Pusty kaganiec koszowy, pasy rozpięte",
          "Spokojne miejsce, nagroda gotowa przez szczelinę z przodu kosza przy pysku"
        ],
        "reps": [
          "Poczekaj na dobrowolne włożenie nosa",
          "Od tej chwili policz pełne 10 sekund, pozwalając psu odejść w każdej chwili",
          "Oznacz i nagródź przez szczelinę z przodu kosza przy pysku, potem odsuń kaganiec od psa"
        ],
        "note": "Dziesięć sekund jest progiem z celów kantonu, a nie zgodą na przytrzymywanie. Ukończenie w aplikacji nie jest potwierdzeniem kursu przez uprawnioną osobę.",
        "criterion": "Pies dobrowolnie, bez oznak unikania trzyma pysk w kagańcu przez co najmniej 10 sekund."
      },
      "en": {
        "title": "",
        "instruction": "Count at least ten seconds from the dog's own insertion into the unfastened muzzle.",
        "setup": [
          "An empty basket muzzle, straps undone",
          "A calm place, reward ready through a gap at the front of the basket near the mouth"
        ],
        "reps": [
          "Wait for voluntary nose insertion",
          "Only then count a full 10 seconds, letting the dog leave at any time",
          "Mark and reward through a gap at the front of the basket near the mouth, then draw the muzzle away from the dog"
        ],
        "note": "Ten seconds is the canton goal, not permission to restrain. Completing it in the app is not confirmation of the course by an authorized instructor.",
        "criterion": "The dog voluntarily keeps their snout in the muzzle without avoidance for at least 10 seconds."
      }
    }
  ]
}
```

### `Pettrainer/Resources/Content/mistakes-muzzle-10s.json`

```json
[
  {
    "pl": {
      "symptom": "Pies wyjmuje nos przed upływem czasu",
      "why": "Być może dzisiejszy czas jest za długi albo kaganiec nie leży wygodnie.",
      "fix": "Zakończ próbę bez przytrzymywania; następnym razem wróć do krótszego czasu. Przy otarciu, bólu lub nagłej zmianie najpierw lekarz weterynarii."
    },
    "en": {
      "symptom": "The dog removes their nose before the time is up",
      "why": "The duration may be too long today, or the muzzle may not fit comfortably.",
      "fix": "End the attempt without holding the dog; return to a shorter duration next time. Chafing, pain or a sudden change starts with your veterinarian."
    }
  },
  {
    "pl": {
      "symptom": "Pies zostaje tylko wtedy, gdy jedzenie leży w kagańcu",
      "why": "Może nadal szukać nagrody w środku, zamiast samodzielnie wybierać włożenie pyska.",
      "fix": "Pokaż pusty kaganiec i nagródź przez szczelinę z przodu kosza przy pysku po włożeniu nosa. Gdy to dziś za trudne, wróć do wcześniejszego etapu, nie wciskaj kagańca na pysk."
    },
    "en": {
      "symptom": "The dog stays only if food is preloaded inside",
      "why": "They may still be looking for food inside rather than choosing to insert their nose.",
      "fix": "Show an empty muzzle and reward through a gap at the front of the basket near the mouth after insertion. If that is too hard today, return to an earlier rung; never push the muzzle onto the face."
    }
  },
  {
    "pl": {
      "symptom": "Pies zastyga lub pociera kaganiec",
      "why": "Może to oznaczać dyskomfort albo zły rozmiar, kształt czy materiał, ale sama reakcja nie rozstrzyga przyczyny.",
      "fix": "Zakończ próbę i spokojnie zdejmij kaganiec, gdy tylko jest to bezpieczne. Przy bólu lub otarciu skonsultuj lekarza weterynarii; nie czekaj, aż minie dziesięć sekund."
    },
    "en": {
      "symptom": "The dog freezes or rubs the muzzle",
      "why": "Discomfort or unsuitable size, shape or material may be involved, but the response alone does not identify the cause.",
      "fix": "End the attempt and calmly remove the muzzle as soon as it is safe. Consult your veterinarian for pain or chafing; do not wait out the ten seconds."
    }
  }
]
```

## B4. Bilingual/welfare gate notes and open challenges

- `play-end`: the final criterion scores one entire short game, not only toy release. Rung 4 now
  requires voluntary release before the calm held-toy pause is scored; if it does not happen,
  end without pulling. Review whether the two object states are readable at phone size and whether
  PL/EN keep the same first-cue/no-crowding rule.
- `stay-60`: duration begins **after** the dog chooses a comfortable posture, not when the owner
  speaks while the dog is still moving. The standing glyph is an example only; no positional gate.
- `recall-15m`: source supports long-line safety, at least five seconds before considering a
  repeated cue, and several small rewards to keep a dog nearby. Rung 5 allows **at most one**
  optional repeat only when the dog can still respond; otherwise the attempt ends and the owner
  approaches calmly. Challenge whether this conditional action is clear to a lay owner. No
  repeated calling, long-line pull or collar restraint.
- `side-switch`: left/right is from the **handler's** perspective; mirrored diagrams must match
  each named direction. Rungs 5–6 keep a small gesture after the word; there is no cue-only endpoint.
- `loose-lead-50m`: only a continuous measured segment scores; a sniff break ends that attempt
  without punishment and is not added to the distance. Five completed reps are a bookkeeping set,
  not an instruction to do five consecutive 50-metre walks.
- `muzzle-10s`: basket stays unfastened, the dog may withdraw at any time, and the timer starts
  on voluntary insertion. A frozen dog cannot score calm success. No food marker appears inside.
- Every `why` is tentative in both languages. Any pain/sudden change goes to the veterinarian
  first; bite-history aggression/escalating guarding/head-touch fear is professional territory.
  No section claims the app certifies a canton course, and advisory `requires` never locks entry.

## B5. Checksum ledger (only after independent approval and bundling)

Independent Batch B reviewer returned ZB1–ZB6 (blockers) and ZB7–ZB9 (optional). The user
selected **all nine**. The revised twelve JSON blocks above are the only candidate bytes; none
have been bundled. Dispositions:

| ID | Applied correction |
| --- | --- |
| ZB1 | Recall rung 5 repeats only if the dog has **not begun** returning, after at least five seconds, and only if a response remains likely; PL/EN both say **may**, never must. No cue when already returning. |
| ZB2 | Final recall setup and criterion explicitly say low distraction / `niewielkie rozproszenie` in both locales. |
| ZB3 | `muzzle-10s` instructions, setups, notes/cards, B1/B2 and `sources.md` now locate reward delivery through a gap at the **front/end of the basket near the mouth**, not the large nose-entry opening. |
| ZB4 | `playEndHeld` for rungs 1–2 and 4 (still toy in one hand), `playEndSetAside` for rungs 3/5 (toy aside, empty hands after voluntary release). Rung 4 now waits for release and scores no crowding while the toy is still held; no release → end without pulling. |
| ZB5 | Safety and guarding-card fix refer to **aggression with a bite history**, not only a growl, and keep escalating toy guarding as a separate professional trigger. |
| ZB6 | Recall rung 1 PL/EN actions both say a direct return to the handler, without different trigger-route qualifiers. |
| ZB7 | Corrected `skontaktuj się z lekarzem weterynarii`; stay card describes lying down as *looking* more comfortable, not a known preference. |
| ZB8 | Stay and muzzle first rungs explicitly allow shorter **unscored preparatory attempts**. Recall rung 3 first establishes the second-reward pause at an already comfortable distance, then combines it with ten metres. |
| ZB9 | Side-switch notes rehearse the wide hand path without the dog, keep the lead slack in the other hand and transfer it only after rewarding. No steering with the lead. |

These are editorial dispositions, not a claim of new test coverage. The corrected copy needs a
read-only follow-up before any resource write.

| Resource | Before | Bundled SHA-256 |
| --- | --- | --- |
| `exercises/play-end.json` | new | `075c27595cf62d35f8918151bc5ca5e6fa43a68ad43f6235bec7ae0d99f8d0b8` |
| `mistakes/play-end.json` | new | `9495def3cb5de88f7d203065567898cd2a496f8786c99dec3ecca794592f18d6` |
| `exercises/stay-60.json` | new | `de6c4638e95d5c61384d7b2e7df791fd4359dfb6b3973c87cdf6c2018048dce6` |
| `mistakes/stay-60.json` | new | `2f17e101577a1d49d63e5ffc4a8a8a0ba22163fa1c4669408e0c413eefa4ff06` |
| `exercises/recall-15m.json` | new | `ff239dc761c05f7f9e7e9452c7e888828c99cfdfeb4f19c6fd3e071f6bf8717f` |
| `mistakes/recall-15m.json` | new | `9fea6e0075f87819abea629641b8512226e2f7d6019a3c215cfbca3e6b895180` |
| `exercises/side-switch.json` | new | `c192694079b6dc24d774a01a86770caf7dd9454436653474ff5772fb318e89f6` |
| `mistakes/side-switch.json` | new | `d1ce3c036d7be28bd31128e0587e97db348b5fd577b2221c5c65d31483ec4bb8` |
| `exercises/loose-lead-50m.json` | new | `849a9b5b7565b80a7f4b82a4661852230f85d052bb44e585c577129a1958bb7e` |
| `mistakes/loose-lead-50m.json` | new | `d75a43db3a38ac31b628bc6ad5615705a21d4f729ee66c1f73505a2ab7309763` |
| `exercises/muzzle-10s.json` | new | `b733762a1ed1420bf64a057267b88a5c0a88b6d2ba4bbe6a4b93b5b9bc2976aa` |
| `mistakes/muzzle-10s.json` | new | `b4ed3717b375fcc304483d9ae9dcb353d8d943dd97454b721c4e5e0ef3a584f7` |

## B6. Compact goal-code→exercise marker map (current bytes)

The ordinary catalogue marks exercise IDs from this compact map; there is no separate guide or
course checklist. Existing practice links remain, and the six Batch B additions plus five Batch C
practice IDs are included. These dots mark preparation only, not legal obligation or completion.

The source, date and all sixteen official codes/order remain unchanged. The current map checksum is
`310e350c571f1499196fe797212480c737bca60da3d77717ba7a9ddd9b6901c8`. The five social IDs link to exercises that teach safe helper-based preparation;
the group exercise is specifically an open-lane pass alongside people, not a claim of navigating
a crowd or automatically meeting the official endpoint.

---

# Batch C — five controlled encounter scenarios (drafting only)

**No resources are bundled.** These are five separate, freely accessible practice IDs with their
own per-dog/exercise/environment history. Zurich `4.2.1a–e` sets the final outcome: the leashed
dog stays on the side away from the people/dog while the lead is slack. The canton does **not**
teach a complete setup. Dogs Trust full sources read in `sources.md` support: reward at the dog's
side on a slack lead, consenting helper at a workable distance, gradual movement, and immediate
withdrawal/exit rather than confrontation. A trainer-led controlled scenario is a product safety
adaptation, not a claim that the teaching pages prescribed five legal rungs.

## C1. Claim → source and safe boundary

| ID | Official endpoint | Method support and explicit limitation |
| --- | --- | --- |
| `pass-person` | `4.2.1a`: pass an oncoming person with dog far-side and slack lead | Dogs Trust *Settle* helper walking past, *Walking nicely* reward/stop on tension, *Reactive dogs* distance/exit. A consenting helper in a wide practice space replaces an unsuspecting passerby; no forced close pass. |
| `pass-seated-dog` | `4.2.1b`: pass a person with their seated dog, far-side/slack | Dogs Trust *Walking nicely* specifically supports moving away and practising a distant pass after a dog is calmer; *Reactive dogs* says avoid forced contact. A calm, consenting second handler with a seated dog is an adaptation, not a published step-by-step seated-dog protocol. |
| `pass-jogger` | `4.2.1c`: cross an **oncoming** jogger, far-side/slack | Dogs Trust *Reactive dogs* names joggers/moving people as triggers and distance/exit; *Settle* gradually adds helper movement. A known helper jogging slowly at a safe distance is a product adaptation; do not test against unsuspecting runners. |
| `greeting-calm` | `4.2.1d`: owner greets a person while dog remains far-side/slack | Dogs Trust *Jumping up* practises helper approach and a brief conversation while rewarding calm; the later **dog** greeting is explicitly excluded. Dog may stand/sit freely; no stranger touches it. |
| `pass-moving-group` | `4.2.1e`: official endpoint is walking through a **moving group of at most five**, dog far-side/slack; app exercise is preparation only | Dogs Trust *Settle* supports gradual helper movement but publishes no through-group protocol. The app therefore teaches an open-lane walk alongside helpers moving together on one side, never entry between people. This safer preparation does not claim to complete the official through-group endpoint. |

## C2. Implemented rung/diagram contract

| ID / new motion | Proposed short observable sequence | Diagram, help and voice |
| --- | --- | --- |
| `pass-person` / `passPerson` | 1 stationary helper, short far-side slack pass at ample gap; 2 helper approaches slowly at ample gap; 3 one controlled oncoming pass; 4 repeat with a comfortable, never forced, working gap | Separate helper, handler and dog; the handler remains between helper and dog. Shared handler/dog travel arrow, no food dot. |
| `pass-seated-dog` / `passSeatedDog` | 1 calm observation from a chosen ample distance; 2 short slack-lead movement parallel at wide gap; 3 one wide pass; 4 controlled far-side pass if both dogs remain relaxed | Separate helper and seated-dog shapes; the owner's dog remains far-side. No food dot; never draw a taut lead. |
| `pass-jogger` / `passJogger` | 1 helper walks slowly oncoming at wide gap; 2 first establish a wider walking gap, then slow jog at that same gap; 3 wide oncoming pass; 4 oncoming jogger at safe workable gap | Helper, handler and dog remain distinct; the route keeps dog far-side. No chase arrow or food lure. |
| `greeting-calm` / `greetingCalm` | 1 person approaches at a safe distance; 2 handler says a brief hello; 3 a short conversation; 4 owner greets while dog remains calmly far-side/slack | Dog does NOT greet the helper. No fixed sit marker or food dot. |
| `pass-moving-group` / `passMovingGroup` | 1 one helper moves far away; 2 two helpers move together on one side of the route; 3 three helpers with the same open adjacent lane; 4 up to five, still on one side, without narrowing the lane | Helper/group on one side, handler and dog walking together in adjacent open lane. No ring, corridor or people behind dog; count comes from copy, no food lure. |

**Welfare gate for all five:** the dog can leave; no forced approach, punishment, lead jerk,
uncontrolled stranger/dog recruitment, traffic or five-rep obligation. A dog freezing, hiding,
lunging or refusing reward ends the attempt; suspected pain/sudden change routes to the vet first;
bite-history aggression or escalating resource guarding stops DIY practice for a certified
behaviour professional. The official endpoint is not a requirement to train a distressed dog up to
it. Point-of-use PL/EN safety copy and troubleshooting are included with the resources below.

## C3. Paired exercise/troubleshooting resources — bundled after scope-aligned corrections

### `Pettrainer/Resources/Content/exercises-pass-person.json`

```json
{
  "id": "pass-person",
  "category": "advanced",
  "sortOrder": 27,
  "pose": "stand",
  "requires": [
    "leash",
    "side-switch"
  ],
  "gear": [
    "lead",
    "treats",
    "helper"
  ],
  "names": {
    "pl": {
      "name": "minięcie przechodnia",
      "description": "Umów dorosłego pomocnika i szeroką trasę z wyjściem. Zacznij przy stojącej osobie, potem dodaj powolne podejście i minięcie; pies po dalszej stronie. Celem jest spokojne minięcie w wygodnym odstępie."
    },
    "en": {
      "name": "pass an oncoming person",
      "description": "Arrange an adult helper, wide route and exit. Start beside a still person, then add a slow approach and pass with the dog far-side. Aim for a calm pass at a comfortable gap."
    }
  },
  "tagline": {
    "pl": "Osoba mija, smycz jest luźna",
    "en": "The person passes; the lead stays slack"
  },
  "safety": {
    "pl": "To ćwiczenie jest dla psa, który już czuje się swobodnie w takim widoku lub ruchu; nie służy do leczenia lęku ani reaktywności. Powtarzające się szczekanie, rzucanie się, warczenie, kłapanie zębami lub nasilająca się reakcja oznaczają koniec samodzielnych prób z bodźcem i potrzebę konsultacji z wykwalifikowanym behawiorystą. Przy bólu lub nagłej zmianie zachowania najpierw skontaktuj się z lekarzem weterynarii. Nie używaj przypadkowych przechodniów jako pomocników. Wybierz zgadzającą się dorosłą osobę, szeroką przestrzeń, bezpieczny odstęp i wyjście; pies idzie po stronie dalszej od niej. Wycofanie, zamarcie, napięcie smyczy lub wyraźny stres kończą próbę od razu — odejdź bez szarpania, nie kończ na siłę pięciu powtórzeń. Ból lub nagła zmiana zachowania to najpierw lekarz weterynarii. Agresja z historią pogryzienia albo nasilająca się obrona zasobów wymaga certyfikowanego behawiorysty, nie samodzielnego mijania ludzi.",
    "en": "This exercise is for a dog already comfortable with this sight or movement; it is not treatment for fear or reactivity. Repeated barking, lunging, growling, snapping or escalating reactions mean stop DIY trigger practice and seek a qualified behaviour professional. Consult a veterinarian first for pain or a sudden behaviour change. Do not use unsuspecting passers-by as helpers. Choose a consenting adult, wide space, a safe gap and an exit; the dog walks on the far side. Withdrawal, freezing, lead tension or clear distress ends the attempt right away — leave without jerking and never force five repetitions to finish. Pain or a sudden behaviour change starts with your veterinarian. Aggression with a bite history or escalating resource guarding needs a certified behaviour professional, not solo passing practice."
  },
  "safetySummary": {
    "pl": "Wycofanie, zamarcie, stres lub napięcie smyczy: przerwij i odejdź, bez wymuszania. Ból/nagła zmiana: weterynarz. Reaktywność/agresja z pogryzieniem lub nasilającą się obroną: certyfikowany behawiorysta.",
    "en": "Withdrawal, freezing, distress or lead tension: stop and leave; no forced pass. Pain/sudden change: veterinarian. Reactivity, bite-history aggression or escalating guarding: certified behaviour professional."
  },
  "steps": [
    {
      "ordinal": 1,
      "motion": "passPerson",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Przejdź obok nieruchomej osoby pomagającej z dużym odstępem.",
        "setup": [
          "Znana osoba stoi przy szerokiej trasie",
          "Pies po dalszej stronie, smycz luźna, wyjście wolne"
        ],
        "reps": [
          "Przejdź krótką trasą, nagradzając przy boku",
          "Oznacz jedno spokojne minięcie bez napięcia smyczy"
        ],
        "note": "Osoba jeszcze nie nadchodzi. Przy napięciu psa przerwij próbę i następnym razem zwiększ odstęp.",
        "criterion": "Pies raz mija stojącą osobę z dużym odstępem, po dalszej stronie na luźnej smyczy."
      },
      "en": {
        "title": "",
        "instruction": "Walk past a still helper with ample space.",
        "setup": [
          "A familiar helper stands by a wide route",
          "Dog on far side, lead slack, exit clear"
        ],
        "reps": [
          "Walk a short route, rewarding at the dog's side",
          "Mark one calm pass with no lead tension"
        ],
        "note": "The helper is not approaching yet. If the dog tenses, end the attempt and give more space next time.",
        "criterion": "The dog passes a still person once at an ample gap, on the far side with a slack lead."
      }
    },
    {
      "ordinal": 2,
      "motion": "passPerson",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Osoba idzie powoli z przeciwka daleko od Was; zrób kilka kroków po dalszej stronie.",
        "setup": [
          "Umówiona osoba rusza przewidywalnie z dużej odległości",
          "Pies po dalszej stronie na szerokiej trasie"
        ],
        "reps": [
          "Poproś osobę o powolny ruch z przeciwka",
          "Przejdź kilka kroków na luźnej smyczy i oznacz, zanim odstęp się zmniejszy"
        ],
        "note": "To nie jest bliskie minięcie. Jeśli pies nie może przyjąć nagrody, odejdź i następnym razem ułatw ustawienie.",
        "criterion": "Pies robi kilka kroków po stronie dalszej od nadchodzącej osoby z dużym odstępem i luźną smyczą."
      },
      "en": {
        "title": "",
        "instruction": "The helper approaches slowly from far away; take a few steps on the far side.",
        "setup": [
          "The agreed helper moves predictably from ample distance",
          "Dog on the far side of a wide route"
        ],
        "reps": [
          "Ask the helper to walk slowly towards you",
          "Take a few slack-lead steps and mark before the gap narrows"
        ],
        "note": "This is not a close pass. If the dog cannot accept a reward, leave and make the setup easier next time.",
        "criterion": "The dog takes a few steps on the far side of an oncoming person with ample distance and a slack lead."
      }
    },
    {
      "ordinal": 3,
      "motion": "passPerson",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Zrób jedno szerokie minięcie powoli nadchodzącej osoby.",
        "setup": [
          "Oboje uzgodniliście szeroką trasę i możliwość odejścia",
          "Pies po dalszej stronie, bez napięcia smyczy"
        ],
        "reps": [
          "Przejdź z psem po stronie dalszej, nagradzając obok niego",
          "Oznacz, gdy osoba minie Was bez napięcia smyczy"
        ],
        "note": "Jedno minięcie to jedno powtórzenie; nie musisz zmniejszać odstępu ani szukać nieznanej osoby.",
        "criterion": "Pies mija raz powoli nadchodzącą osobę po dalszej stronie, z dużym odstępem i luźną smyczą."
      },
      "en": {
        "title": "",
        "instruction": "Make one wide pass of the slowly oncoming helper.",
        "setup": [
          "Both of you agreed on a wide route and exit",
          "Dog on the far side, lead slack"
        ],
        "reps": [
          "Pass with the dog on the far side, rewarding beside them",
          "Mark once the helper has passed with no lead tension"
        ],
        "note": "One pass is one repetition; you need not shrink the gap or find an unfamiliar person.",
        "criterion": "The dog passes a slowly oncoming person once on the far side, with ample space and a slack lead."
      }
    },
    {
      "ordinal": 4,
      "motion": "passPerson",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Przy odstępie wygodnym dla psa miniecie nadchodzącą osobę po dalszej stronie.",
        "setup": [
          "Ta sama osoba zgadza się pomóc",
          "Szeroka trasa z wyjściem, luźna smycz"
        ],
        "reps": [
          "Ustaw psa po stronie dalszej przed podejściem osoby",
          "Przejdź jedno minięcie, nagródź przy boku i oznacz spokojny koniec"
        ],
        "note": "Odstęp wyznacza komfort psa, nie jeden obowiązkowy metr. Aplikacja nie potwierdza zaliczenia kursu.",
        "criterion": "Pies mija nadchodzącą osobę po stronie dalszej od niej na luźnej smyczy bez oznak stresu."
      },
      "en": {
        "title": "",
        "instruction": "At a gap comfortable for the dog, pass the oncoming person on the far side.",
        "setup": [
          "The same person agrees to help",
          "Wide route with an exit, slack lead"
        ],
        "reps": [
          "Place the dog on the far side before the helper approaches",
          "Make one pass, reward at their side and mark the calm finish"
        ],
        "note": "The dog's comfort sets the gap, not one mandatory metre. You can practise on your own with an agreed helper.",
        "criterion": "The dog passes an oncoming person on the far side with a slack lead and no signs of distress."
      }
    }
  ]
}
```

### `Pettrainer/Resources/Content/mistakes-pass-person.json`

```json
[
  {
    "pl": {
      "symptom": "Pies napina smycz przy nadchodzącej osobie",
      "why": "Może to oznaczać zbyt mały odstęp na spokojne przejście.",
      "fix": "Zakończ próbę i odejdź bez szarpania. Następnym razem zwiększ odstęp; nie wymuszaj mijania."
    },
    "en": {
      "symptom": "The dog tightens the lead as the person approaches",
      "why": "The gap may be too small for a calm pass.",
      "fix": "End the attempt and leave without jerking. Give the helper more space next time; never force a pass."
    }
  },
  {
    "pl": {
      "symptom": "Pies zastyga lub przestaje przyjmować nagrody",
      "why": "Może być zbyt zestresowany na ten dystans; sama reakcja nie ustala przyczyny.",
      "fix": "Przerwij ćwiczenie i odejdź. Przy bólu lub nagłej zmianie najpierw lekarz weterynarii, przy agresji z historią pogryzienia — certyfikowany behawiorysta."
    },
    "en": {
      "symptom": "The dog freezes or stops taking rewards",
      "why": "They may be too distressed for this distance; the response alone does not identify a cause.",
      "fix": "Stop and leave. Pain or a sudden change starts with your veterinarian; aggression with a bite history needs a certified behaviour professional."
    }
  },
  {
    "pl": {
      "symptom": "Pomagająca osoba nie może utrzymać umówionej trasy",
      "why": "Być może ustawienie jest zbyt nieprzewidywalne dla psa.",
      "fix": "Nie używaj przypadkowego przechodnia. Skończ próbę i umów prostszą, szerszą trasę z osobą, która się zgadza."
    },
    "en": {
      "symptom": "The helper cannot keep to the agreed route",
      "why": "The setup may be too unpredictable for the dog.",
      "fix": "Do not use an unsuspecting passer-by. End the attempt and arrange an easier, wider route with a consenting helper. Repeated barking, lunging, growling or snapping means stop DIY attempts and consult a qualified behaviour professional."
    }
  }
]
```

### `Pettrainer/Resources/Content/exercises-pass-seated-dog.json`

```json
{
  "id": "pass-seated-dog",
  "category": "advanced",
  "sortOrder": 28,
  "pose": "stand",
  "requires": [
    "leash",
    "side-switch"
  ],
  "gear": [
    "lead",
    "treats",
    "helper"
  ],
  "names": {
    "pl": {
      "name": "minięcie osoby z siedzącym psem",
      "description": "Umów spokojnego siedzącego psa, odstęp i wyjścia dla obu. Odległa obserwacja przechodzi w kroki równoległe i szerokie minięcie; Twój pies pozostaje po dalszej stronie, bez kontaktu."
    },
    "en": {
      "name": "pass a person with a seated dog",
      "description": "Arrange a calm seated dog, ample gap and exits for both teams. Build from distant observation to parallel steps and a wide pass, keeping your dog far-side with no contact."
    }
  },
  "tagline": {
    "pl": "Dwa zespoły, bez przymusu",
    "en": "Two teams, no forced contact"
  },
  "safety": {
    "pl": "To ćwiczenie jest dla psa, który już czuje się swobodnie w takim widoku lub ruchu; nie służy do leczenia lęku ani reaktywności. Powtarzające się szczekanie, rzucanie się, warczenie, kłapanie zębami lub nasilająca się reakcja oznaczają koniec samodzielnych prób z bodźcem i potrzebę konsultacji z wykwalifikowanym behawiorystą. Przy bólu lub nagłej zmianie zachowania najpierw skontaktuj się z lekarzem weterynarii. Nie używaj nieznanego psa do próby. Ćwicz tylko z drugim opiekunem, który się zgodził, i z psem spokojnym na smyczy, w szerokiej przestrzeni z dużym odstępem oraz wyjściem. Twój pies jest po stronie dalszej; nigdy nie zbliżaj obu psów nos w nos. Jeśli którykolwiek pies wstaje, napina się, zastyga, warczy lub chce odejść, zakończ próbę bez szarpania i nie kończ na siłę pięciu powtórzeń. Podejrzenie bólu lub nagła zmiana zachowania to najpierw lekarz weterynarii. Agresja z historią pogryzienia albo nasilająca się obrona zasobów wymaga certyfikowanego behawiorysty, nie samodzielnego mijania psów.",
    "en": "This exercise is for a dog already comfortable with this sight or movement; it is not treatment for fear or reactivity. Repeated barking, lunging, growling, snapping or escalating reactions mean stop DIY trigger practice and seek a qualified behaviour professional. Consult a veterinarian first for pain or a sudden behaviour change. Do not use an unfamiliar dog as a test. Practise only with a consenting second handler and a calm leashed dog, in wide space with ample distance and an exit. Your dog stays on the far side; never bring the two dogs nose to nose. If either dog stands, tenses, freezes, growls or wants to leave, end the attempt without jerking and do not force five repetitions to finish. Suspected pain or a sudden behaviour change starts with your veterinarian. Aggression with a bite history or escalating resource guarding needs a certified behaviour professional, not solo practice passing dogs."
  },
  "safetySummary": {
    "pl": "Jeśli którykolwiek pies wstaje, warczy, napina się, zastyga lub chce odejść: przerwij i odejdź. Ból/nagła zmiana: weterynarz. Reaktywność/agresja z pogryzieniem lub nasilającą się obroną: certyfikowany behawiorysta.",
    "en": "If either dog stands, growls, tenses, freezes or wants to leave: stop and leave. Pain/sudden change: veterinarian. Reactivity, bite-history aggression or escalating guarding: certified behaviour professional."
  },
  "steps": [
    {
      "ordinal": 1,
      "motion": "passSeatedDog",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Z daleka zobacz osobę z siedzącym psem i nagródź spokojne pozostanie po dalszej stronie.",
        "setup": [
          "Drugi opiekun zgadza się pomóc, jego pies spokojnie siedzi na smyczy",
          "Duży odstęp i wolna droga odejścia dla obu zespołów"
        ],
        "reps": [
          "Stań daleko ze swoim psem po stronie dalszej",
          "Oznacz spokojną chwilę na luźnej smyczy i odejdź, nie podchodząc bliżej"
        ],
        "note": "To przygotowanie bez mijania. Gdy drugi pies wstaje lub którykolwiek pies się napina, przerwij próbę.",
        "criterion": "Twój pies spokojnie obserwuje z wybranego, dużego odstępu po stronie dalszej od drugiego opiekuna i jego siedzącego psa, na luźnej smyczy."
      },
      "en": {
        "title": "",
        "instruction": "See the person with a seated dog from far away and reward staying calm on the far side.",
        "setup": [
          "The second handler agrees to help, their calm dog sits on a lead",
          "Ample distance and a clear exit for both teams"
        ],
        "reps": [
          "Stand far away with your dog on the far side",
          "Mark a calm moment on a slack lead and leave without moving closer"
        ],
        "note": "This prepares without passing. If the second dog stands or either dog tenses, end the attempt.",
        "criterion": "Your dog calmly observes from a chosen ample gap on the side away from the other handler and their seated dog, with a slack lead."
      }
    },
    {
      "ordinal": 2,
      "motion": "passSeatedDog",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Przejdź kilka kroków z daleka równolegle do drugiego zespołu.",
        "setup": [
          "Drugi pies spokojnie siedzi przy opiekunie",
          "Szeroka równoległa trasa, Twój pies po stronie dalszej"
        ],
        "reps": [
          "Przejdź kilka kroków szeroką trasą, nagradzając luźną smycz",
          "Oznacz spokojny ruch i odejdź, zanim zmniejszy się odstęp"
        ],
        "note": "Jeśli pies szczeka, rzuca się, warczy lub nie może się odwrócić, zakończ samodzielne próby i skonsultuj się z wykwalifikowanym behawiorystą; nie wracaj po prostu do łatwiejszego bodźca.",
        "criterion": "Pies idzie kilka kroków równolegle z dużego odstępu, po dalszej stronie od osoby z siedzącym psem i na luźnej smyczy."
      },
      "en": {
        "title": "",
        "instruction": "Walk a few parallel steps far from the other team.",
        "setup": [
          "The second dog calmly sits by their handler",
          "A wide parallel route, your dog on the far side"
        ],
        "reps": [
          "Walk a few steps on the wide route, rewarding a slack lead",
          "Mark calm movement and leave before the gap narrows"
        ],
        "note": "If the dog barks, lunges, growls or cannot turn away, stop DIY attempts and consult a qualified behaviour professional; do not simply return to an easier trigger attempt.",
        "criterion": "The dog walks a few parallel steps at an ample gap, on the side away from the person with a seated dog and with a slack lead."
      }
    },
    {
      "ordinal": 3,
      "motion": "passSeatedDog",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Zrób jedno szerokie minięcie osoby z siedzącym psem, bez kontaktu między psami.",
        "setup": [
          "Oba zespoły uzgodniły szeroki odstęp i wyjście",
          "Drugi pies siedzi, Twój jest po dalszej stronie"
        ],
        "reps": [
          "Przejdź szeroką trasą z luźną smyczą, nagradzając przy boku",
          "Oznacz po jednym minięciu, jeśli oba psy są nadal spokojne"
        ],
        "note": "Jedno minięcie to jedna próba. Jeśli nie ma szerokiej bezpiecznej trasy, pomiń ją; nie wymuszaj siedzenia drugiego psa.",
        "criterion": "Pies raz mija osobę z siedzącym psem przy dużym odstępie, po dalszej stronie na luźnej smyczy."
      },
      "en": {
        "title": "",
        "instruction": "Make one wide pass of the person with a seated dog, with no dog-to-dog contact.",
        "setup": [
          "Both teams agreed on a wide gap and an exit",
          "The other dog sits, yours stays on the far side"
        ],
        "reps": [
          "Walk the wide route with a slack lead, rewarding at your side",
          "Mark after one pass if both dogs remain calm"
        ],
        "note": "One pass is one attempt. If there is no safe wide route, skip it; never force the other dog to sit.",
        "criterion": "The dog passes a person with a seated dog once at an ample gap, on the far side with a slack lead."
      }
    },
    {
      "ordinal": 4,
      "motion": "passSeatedDog",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Przy odstępie wygodnym dla obu psów spokojnie miniecie drugi zespół.",
        "setup": [
          "Umówiony drugi zespół może przerwać w każdej chwili",
          "Szeroka droga, Twój pies po dalszej stronie, smycz luźna"
        ],
        "reps": [
          "Przejdź bez zbliżania psów nos w nos, nagradzając przy boku",
          "Oznacz po minięciu, jeśli drugi pies wciąż siedzi i oba są spokojne"
        ],
        "note": "Odstęp wyznacza gotowość obu psów, nie arbitralna liczba metrów. Możesz ćwiczyć samodzielnie z umówioną osobą pomagającą.",
        "criterion": "Pies mija osobę z siedzącym psem po dalszej stronie na luźnej smyczy; oba psy pozostają spokojne."
      },
      "en": {
        "title": "",
        "instruction": "At a gap comfortable for both dogs, calmly pass the other team.",
        "setup": [
          "The consenting second team can stop at any time",
          "Wide route, your dog on the far side, lead slack"
        ],
        "reps": [
          "Pass without bringing the dogs nose to nose, rewarding at your side",
          "Mark after passing if the other dog remains seated and both are calm"
        ],
        "note": "Both dogs' readiness sets the gap, not an arbitrary number of metres. You can practise on your own with an agreed helper.",
        "criterion": "The dog passes a person with a seated dog on the far side with a slack lead; both dogs remain calm."
      }
    }
  ]
}
```

### `Pettrainer/Resources/Content/mistakes-pass-seated-dog.json`

```json
[
  {
    "pl": {
      "symptom": "Drugi pies wstaje lub zaczyna się niepokoić",
      "why": "Może to oznaczać, że układ był za trudny; jeden ruch nie ustala przyczyny.",
      "fix": "Zakończ próbę i odejdź, dając obu zespołom przerwę. Nie wymuszaj siedzenia ani bliższego mijania."
    },
    "en": {
      "symptom": "The second dog stands or becomes worried",
      "why": "The setup may have been too difficult; one movement does not establish the cause.",
      "fix": "End the attempt and leave so both teams can take a break. Do not force a sit or closer pass."
    }
  },
  {
    "pl": {
      "symptom": "Mój pies napina smycz lub ciągnie do drugiego psa",
      "why": "Być może odstęp jest za mały lub ruch przed nim za szybki.",
      "fix": "Spokojnie odejdź i zwiększ odległość; wróć do łatwiejszej próby tylko gdy oba psy są gotowe. Nie przyciągaj smyczą. Jeśli powtarza się szczekanie, rzucanie się, warczenie lub kłapanie, zakończ samodzielne próby i skonsultuj się z wykwalifikowanym behawiorystą."
    },
    "en": {
      "symptom": "My dog tightens the lead or heads toward the other dog",
      "why": "The gap may be too small or the movement before it too fast.",
      "fix": "Leave calmly and increase distance; return to an easier attempt only when both dogs are ready. Do not pull with the lead. Repeated barking, lunging, growling or snapping means stop DIY attempts and consult a qualified behaviour professional."
    }
  },
  {
    "pl": {
      "symptom": "Pies warczy, kłapie zębami albo zastyga",
      "why": "Może za tym stać strach, ból lub frustracja, ale sam objaw nie ustala przyczyny.",
      "fix": "Przerwij i rozdziel zespoły na bezpieczną odległość. Przy bólu lub nagłej zmianie najpierw lekarz weterynarii; agresja z historią pogryzienia wymaga certyfikowanego behawiorysty, nie kolejnej samodzielnej próby."
    },
    "en": {
      "symptom": "The dog growls, snaps or freezes",
      "why": "Fear, pain or frustration may be involved, but one sign cannot establish a cause.",
      "fix": "Stop and separate the teams by a safe distance. Pain or a sudden change starts with your veterinarian; aggression with a bite history needs a certified behaviour professional, not another solo attempt."
    }
  }
]
```

### `Pettrainer/Resources/Content/exercises-pass-jogger.json`

```json
{
  "id": "pass-jogger",
  "category": "advanced",
  "sortOrder": 29,
  "pose": "stand",
  "requires": [
    "leash",
    "side-switch"
  ],
  "gear": [
    "lead",
    "treats",
    "helper"
  ],
  "names": {
    "pl": {
      "name": "minięcie nadbiegającej osoby",
      "description": "Zacznij w szerokim miejscu z wyjściem, z dala od ruchu, gdy pomocnik idzie z przeciwka. Poszerz odstęp przed krótkim truchtem, potem dodaj minięcie; pies po dalszej stronie. Celem jest spokój, nie prędkość."
    },
    "en": {
      "name": "pass an oncoming jogger",
      "description": "Start in a wide place with an exit, away from traffic, while the helper walks oncoming. Widen the gap before a brief jog, then add a pass; the dog stays far-side. Aim for calm, not speed."
    }
  },
  "tagline": {
    "pl": "Ruch z przeciwka, bez pościgu",
    "en": "Oncoming movement, no chase"
  },
  "safety": {
    "pl": "To ćwiczenie jest dla psa, który już czuje się swobodnie w takim widoku lub ruchu; nie służy do leczenia lęku ani reaktywności. Powtarzające się szczekanie, rzucanie się, warczenie, kłapanie zębami lub nasilająca się reakcja oznaczają koniec samodzielnych prób z bodźcem i potrzebę konsultacji z wykwalifikowanym behawiorystą. Przy bólu lub nagłej zmianie zachowania najpierw skontaktuj się z lekarzem weterynarii. Nie używaj nieznajomych biegaczy ani ruchu ulicznego do prób. Umów ruch dorosłej osoby pomagającej w szerokiej przestrzeni, z dużym odstępem i wyjściem; Twój pies jest po stronie dalszej na luźnej smyczy. Zastyganie, pogoń, szarpanie, wycofanie lub wyraźny stres kończą próbę od razu — odejdź spokojnie, nie kończ na siłę pięciu powtórzeń. Ból lub nagła zmiana zachowania to najpierw lekarz weterynarii. Agresja z historią pogryzienia albo nasilająca się obrona zasobów wymaga certyfikowanego behawiorysty zamiast samodzielnego mijania osób w ruchu.",
    "en": "This exercise is for a dog already comfortable with this sight or movement; it is not treatment for fear or reactivity. Repeated barking, lunging, growling, snapping or escalating reactions mean stop DIY trigger practice and seek a qualified behaviour professional. Consult a veterinarian first for pain or a sudden behaviour change. Do not test with unsuspecting joggers or near traffic. Agree the adult helper's movement in a wide space with ample distance and an exit; your dog stays on the far side with a slack lead. Freezing, chasing, pulling, withdrawal or clear distress ends the attempt immediately — leave calmly and never force five repetitions to finish. Pain or a sudden behaviour change starts with your veterinarian. Aggression with a bite history or escalating resource guarding needs a certified behaviour professional instead of solo passing practice around moving people."
  },
  "safetySummary": {
    "pl": "Pogoń, napięcie smyczy, wycofanie, zamarcie lub stres: stop i odejdź; nie wymuszaj. Ból/nagła zmiana: weterynarz. Reaktywność/agresja z pogryzieniem lub nasilającą się obroną: certyfikowany behawiorysta.",
    "en": "Chasing, lead tension, withdrawal, freezing or distress: stop and leave; do not force a pass. Pain/sudden change: veterinarian. Reactivity, bite-history aggression or escalating guarding: certified behaviour professional."
  },
  "steps": [
    {
      "ordinal": 1,
      "motion": "passJogger",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Osoba pomagająca idzie z przeciwka daleko od Was; nagródź kilka kroków po dalszej stronie.",
        "setup": [
          "Umówiona osoba idzie powoli szeroką trasą",
          "Pies po dalszej stronie, duży odstęp, smycz luźna"
        ],
        "reps": [
          "Przejdź kilka kroków, gdy osoba idzie z przeciwka",
          "Oznacz spokojny ruch i luźną smycz, potem odejdź"
        ],
        "note": "To jeszcze marsz, nie bieg. Jeśli pies się napina, zwiększ odstęp zamiast prosić osobę o szybszy ruch.",
        "criterion": "Pies robi kilka kroków po dalszej stronie od idącej z przeciwka osoby przy dużym odstępie i luźnej smyczy."
      },
      "en": {
        "title": "",
        "instruction": "The helper walks towards you far away; reward a few steps on the far side.",
        "setup": [
          "An agreed helper walks slowly on a wide route",
          "Dog on far side, ample gap, lead slack"
        ],
        "reps": [
          "Walk a few steps while the helper approaches",
          "Mark calm movement and a slack lead, then leave"
        ],
        "note": "This is walking, not jogging yet. If the dog tenses, increase distance instead of asking the helper to speed up.",
        "criterion": "The dog takes a few steps on the far side of a person walking towards them at ample distance with a slack lead."
      }
    },
    {
      "ordinal": 2,
      "motion": "passJogger",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Osoba przez chwilę truchta daleko od Was; pies pozostaje po dalszej stronie na luźnej smyczy.",
        "setup": [
          "Pomagająca osoba zgadza się na krótki przewidywalny trucht",
          "Najpierw ustal większy odstęp, gdy osoba nadal idzie; wyjście wolne"
        ],
        "reps": [
          "Ustal większy odstęp podczas marszu, zanim zmienisz ruch",
          "Przy tym samym odstępie poproś o krótki, wolny trucht na tej samej trasie"
        ],
        "note": "To przygotowanie nie obejmuje mijania z przeciwka — ten wariant jest w następnym kroku. Jeśli pies chce gonić lub odejść, skończ próbę.",
        "criterion": "Pies robi kilka kroków po dalszej stronie od osoby truchtającej z daleka, z luźną smyczą."
      },
      "en": {
        "title": "",
        "instruction": "The helper jogs briefly far away; the dog stays on the far side with the lead slack.",
        "setup": [
          "The helper agrees to a brief predictable jog",
          "First establish a wider gap while the helper is still walking; exit clear"
        ],
        "reps": [
          "Set the wider gap during walking before changing movement",
          "At that same gap, ask for a brief slow jog on the same route"
        ],
        "note": "This preparation is not an oncoming pass; that variant is in the next step. If the dog wants to chase or leave, end the attempt.",
        "criterion": "The dog takes a few steps on the far side of a distant jogging helper with a slack lead."
      }
    },
    {
      "ordinal": 3,
      "motion": "passJogger",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Zrób jedno szerokie minięcie osoby truchtającej z przeciwka.",
        "setup": [
          "Ustalona trasa powolnego truchtu osoby pomagającej",
          "Duży odstęp, pies po stronie dalszej, wyjście wolne"
        ],
        "reps": [
          "Poproś osobę o przewidywalny trucht z przeciwka",
          "Przejdź po dalszej stronie na luźnej smyczy i oznacz po minięciu"
        ],
        "note": "Biegacz nie musi przyspieszać. Jeśli ruch staje się zbyt trudny, odejdź i w następnej próbie wróć do większego odstępu.",
        "criterion": "Pies mija raz powoli truchtającą z przeciwka osobę po dalszej stronie, z dużym odstępem i luźną smyczą."
      },
      "en": {
        "title": "",
        "instruction": "Make one wide pass of a slowly oncoming jogger.",
        "setup": [
          "The helper's slow jogging route agreed in advance",
          "Ample gap, dog on far side, exit clear"
        ],
        "reps": [
          "Ask the helper to jog predictably toward the crossing point",
          "Walk on the far side with a slack lead and mark after passing"
        ],
        "note": "The jogger need not speed up. If movement becomes too hard, leave and return to more space next time.",
        "criterion": "The dog passes a slowly oncoming jogger once on the far side with ample distance and a slack lead."
      }
    },
    {
      "ordinal": 4,
      "motion": "passJogger",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Przy odstępie bezpiecznym dla psa miniecie nadbiegającą osobę po stronie dalszej.",
        "setup": [
          "Znana osoba i trasa uzgodnione wcześniej",
          "Szeroka przestrzeń, pies po dalszej stronie, smycz luźna"
        ],
        "reps": [
          "Rozpocznij tylko, gdy pies jest spokojny",
          "Przejdź jedno minięcie z luźną smyczą, nagradzając przy boku; oznacz po przejściu"
        ],
        "note": "Nie ma obowiązkowej prędkości ani małego odstępu; zacznij od tempa wygodnego dla psa i szerokiej trasy.",
        "criterion": "Pies mija osobę biegnącą z przeciwka po dalszej stronie na luźnej smyczy bez oznak stresu."
      },
      "en": {
        "title": "",
        "instruction": "At a gap safe for the dog, pass the oncoming jogger on the far side.",
        "setup": [
          "A familiar helper and route agreed in advance",
          "A wide space, dog on far side, lead slack"
        ],
        "reps": [
          "Begin only when the dog is comfortable",
          "Make one pass with a slack lead, reward beside the dog and mark after passing"
        ],
        "note": "No speed or small gap is required; start at a pace comfortable for the dog and use a wide route.",
        "criterion": "The dog passes an oncoming jogger on the far side with a slack lead and no signs of distress."
      }
    }
  ]
}
```

### `Pettrainer/Resources/Content/mistakes-pass-jogger.json`

```json
[
  {
    "pl": {
      "symptom": "Pies chce pobiec za biegaczem",
      "why": "Szybki ruch może być dla niego zbyt pobudzający na tym dystansie.",
      "fix": "Przerwij próbę i odejdź, nie szarp smyczy. Następnym razem wróć do spokojnego marszu osoby pomagającej lub zwiększ odstęp."
    },
    "en": {
      "symptom": "The dog tries to chase the jogger",
      "why": "Fast movement may be too exciting at this distance.",
      "fix": "End the attempt and leave without jerking the lead. Next time return to the helper walking or increase the gap."
    }
  },
  {
    "pl": {
      "symptom": "Osoba biegnie szybciej niż było umówione",
      "why": "Ustawienie może stać się mniej przewidywalne, niż pies potrafi dziś znieść.",
      "fix": "Zakończ próbę i poproś o wolniejszy, uzgodniony ruch przy kolejnym podejściu. Nie używaj nieznanego biegacza."
    },
    "en": {
      "symptom": "The helper runs faster than agreed",
      "why": "The setup may have become less predictable than the dog can handle today.",
      "fix": "End the attempt and ask for slower, agreed movement next time. Do not use an unsuspecting jogger."
    }
  },
  {
    "pl": {
      "symptom": "Pies zastyga albo nagle odmawia ruchu",
      "why": "Może się obawiać ruchu lub odczuwać ból; jedna reakcja nie wyjaśnia przyczyny.",
      "fix": "Odejdź i skończ trening. Przy bólu lub nagłej zmianie zachowania najpierw lekarz weterynarii; przy agresji z historią pogryzienia — certyfikowany behawiorysta."
    },
    "en": {
      "symptom": "The dog freezes or suddenly will not move",
      "why": "Movement may worry them or pain may be involved; one response does not establish the cause.",
      "fix": "Leave and stop training. Pain or a sudden behaviour change starts with your veterinarian; aggression with a bite history needs a certified behaviour professional."
    }
  }
]
```

### `Pettrainer/Resources/Content/exercises-greeting-calm.json`

```json
{
  "id": "greeting-calm",
  "category": "advanced",
  "sortOrder": 30,
  "pose": "stand",
  "requires": [
    "leash",
    "side-switch"
  ],
  "gear": [
    "lead",
    "treats",
    "helper"
  ],
  "names": {
    "pl": {
      "name": "spokój, gdy witasz inną osobę",
      "description": "Umów dorosłego i wyjście; pies po dalszej stronie. Zacznij od „cześć”, potem dodaj kilka sekund rozmowy bez zmniejszania odstępu. Celem jest spokój, nie siad ani dotyk."
    },
    "en": {
      "name": "calm while you greet someone",
      "description": "Arrange an adult and exit; the dog stays far-side. Begin with hello, then add a few seconds of conversation without closing the gap. Aim for calm, with no required sit or touch."
    }
  },
  "tagline": {
    "pl": "Witasz się Ty, nie pies",
    "en": "You greet, not the dog"
  },
  "safety": {
    "pl": "To ćwiczenie jest dla psa, który już czuje się swobodnie w takim widoku lub ruchu; nie służy do leczenia lęku ani reaktywności. Powtarzające się szczekanie, rzucanie się, warczenie, kłapanie zębami lub nasilająca się reakcja oznaczają koniec samodzielnych prób z bodźcem i potrzebę konsultacji z wykwalifikowanym behawiorystą. Przy bólu lub nagłej zmianie zachowania najpierw skontaktuj się z lekarzem weterynarii. Umawiaj się tylko z dorosłą osobą, która zgodziła się pomóc, w przestronnym miejscu z wolną drogą odejścia. Pies pozostaje po stronie dalszej na luźnej smyczy; nie zmuszaj go do siadu, kontaktu ani dotyku obcej osoby. Wycofanie, zamarcie, napięcie smyczy, skakanie ze stresu lub wyraźny niepokój kończą próbę od razu — odejdź bez szarpania, nie kończ na siłę pięciu powtórzeń. Ból lub nagła zmiana zachowania to najpierw lekarz weterynarii. Agresja z historią pogryzienia albo nasilająca się obrona zasobów wymaga certyfikowanego behawiorysty, nie samodzielnego witania ludzi z psem u boku.",
    "en": "This exercise is for a dog already comfortable with this sight or movement; it is not treatment for fear or reactivity. Repeated barking, lunging, growling, snapping or escalating reactions mean stop DIY trigger practice and seek a qualified behaviour professional. Consult a veterinarian first for pain or a sudden behaviour change. Arrange practice only with a consenting adult in a roomy place with a clear exit. The dog stays on the far side on a slack lead; do not force a sit, contact or touch from the other person. Withdrawal, freezing, lead tension, stress-related jumping or clear worry ends the attempt immediately — leave without jerking and never force five repetitions to finish. Pain or a sudden behaviour change starts with your veterinarian. Aggression with a bite history or escalating resource guarding needs a certified behaviour professional, not solo practice greeting people with the dog beside you."
  },
  "safetySummary": {
    "pl": "Wycofanie, zamarcie, niepokój, napięcie smyczy lub skakanie ze stresu: zakończ powitanie i odejdź. Ból/nagła zmiana: weterynarz. Reaktywność/agresja z pogryzieniem lub obroną: certyfikowany behawiorysta.",
    "en": "Withdrawal, freezing, worry, lead tension or stress-jumping: end the greeting and leave. Pain/sudden change: veterinarian. Reactivity, bite-history aggression or escalating guarding: certified behaviour professional."
  },
  "steps": [
    {
      "ordinal": 1,
      "motion": "greetingCalm",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Osoba pomagająca zbliża się powoli, ale zatrzymuje daleko; Twój pies jest po dalszej stronie.",
        "setup": [
          "Znana osoba zgodziła się pomóc",
          "Pies po dalszej stronie, szeroki odstęp i wyjście"
        ],
        "reps": [
          "Poproś osobę o spokojne podejście tylko do uzgodnionego miejsca",
          "Oznacz chwilę z luźną smyczą i wszystkimi łapami psa na ziemi"
        ],
        "note": "Jeszcze nie witacie się. Jeśli pies nie może pozostać spokojny, nie przywołuj go bliżej; zwiększ odstęp następnym razem.",
        "criterion": "Pies spokojnie pozostaje po dalszej stronie na luźnej smyczy, gdy osoba zatrzymuje się daleko."
      },
      "en": {
        "title": "",
        "instruction": "The helper approaches slowly but stops far away; your dog is on the far side.",
        "setup": [
          "A familiar person agreed to help",
          "Dog on far side, wide gap and exit"
        ],
        "reps": [
          "Ask the helper to approach only to the agreed point",
          "Mark a moment with slack lead and all the dog's paws on the ground"
        ],
        "note": "No one greets yet. If the dog cannot stay calm, do not bring them closer; increase the gap next time.",
        "criterion": "The dog stays calm on the far side with a slack lead as the person stops far away."
      }
    },
    {
      "ordinal": 2,
      "motion": "greetingCalm",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Powiedz osobie krótkie «cześć» z wygodnej odległości, bez zachęcania psa do kontaktu.",
        "setup": [
          "Znana osoba stoi w wygodnej dla psa odległości",
          "Pies po dalszej stronie na luźnej smyczy"
        ],
        "reps": [
          "Powiedz jedno krótkie powitanie",
          "Oznacz, gdy pies stoi lub siedzi spokojnie po Twojej stronie, bez napinania smyczy"
        ],
        "note": "Nie wymagaj siadu: pies może wybrać wygodną postawę. Jeśli nie chce być w tym miejscu, odejdź.",
        "criterion": "Pies pozostaje spokojny po stronie dalszej na luźnej smyczy podczas krótkiego powitania opiekuna."
      },
      "en": {
        "title": "",
        "instruction": "Say a brief hello to the person from a comfortable distance without inviting the dog to interact.",
        "setup": [
          "A familiar person stands at a distance comfortable for the dog",
          "Dog on far side with a slack lead"
        ],
        "reps": [
          "Say one short greeting",
          "Mark when the dog stands or sits calmly on your side without lead tension"
        ],
        "note": "Do not require a sit: the dog may choose a comfortable posture. If they do not want to stay here, leave.",
        "criterion": "The dog remains calm on the far side with a slack lead during the handler's brief greeting."
      }
    },
    {
      "ordinal": 3,
      "motion": "greetingCalm",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Porozmawiaj z osobą przez kilka sekund, nagradzając spokojnego psa po dalszej stronie.",
        "setup": [
          "Osoba pomagająca nie dotyka psa",
          "Odstęp nadal wystarcza, wyjście jest wolne"
        ],
        "reps": [
          "Rozpocznij krótką rozmowę bez zbliżania się",
          "Przez kilka sekund nagradzaj psa przy boku za luźną smycz i spokojne łapy na ziemi"
        ],
        "note": "Zwiększasz tylko czas rozmowy, nie bliskość osoby. Jeśli pies napina się, zakończ rozmowę i odejdź.",
        "criterion": "Pies spokojnie pozostaje po dalszej stronie z luźną smyczą podczas kilku sekund rozmowy opiekuna."
      },
      "en": {
        "title": "",
        "instruction": "Speak to the person for a few seconds while rewarding a calm dog on the far side.",
        "setup": [
          "The helper does not touch the dog",
          "The gap remains workable and the exit clear"
        ],
        "reps": [
          "Begin a short conversation without approaching",
          "For a few seconds reward at your side for a slack lead and calm paws on the ground"
        ],
        "note": "Only conversation time grows, not closeness. If the dog tenses, end the conversation and leave.",
        "criterion": "The dog stays calm on the far side with a slack lead during a few seconds of the handler's conversation."
      }
    },
    {
      "ordinal": 4,
      "motion": "greetingCalm",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Przy odstępie wygodnym dla psa przywitaj się z osobą, pozostawiając psa po stronie dalszej na luźnej smyczy.",
        "setup": [
          "Dorosła osoba zgadza się na krótkie powitanie opiekuna",
          "Pies po stronie dalszej, wolna droga odejścia"
        ],
        "reps": [
          "Powiedz krótkie powitanie i przez chwilę porozmawiaj",
          "Oznacz i nagródź spokojnego psa po dalszej stronie z luźną smyczą"
        ],
        "note": "To Ty witasz się z człowiekiem, nie pies. Jeśli pies chce odejść, zakończ rozmowę; aplikacja nie potwierdza zaliczenia kursu.",
        "criterion": "Pies zachowuje się spokojnie, gdy opiekun wita inną osobę, po stronie dalszej od niej i na luźnej smyczy."
      },
      "en": {
        "title": "",
        "instruction": "At a gap comfortable for the dog, greet the person while keeping the dog on the far side with a slack lead.",
        "setup": [
          "A consenting adult agrees to a brief handler greeting",
          "Dog on far side, clear exit"
        ],
        "reps": [
          "Say a brief greeting and speak for a moment",
          "Mark and reward a calm dog on the far side with a slack lead"
        ],
        "note": "You greet the person, not the dog. If the dog wants to leave, end the conversation; the app does not confirm course completion.",
        "criterion": "The dog remains calm while the handler greets another person, on the side away from them with a slack lead."
      }
    }
  ]
}
```

### `Pettrainer/Resources/Content/mistakes-greeting-calm.json`

```json
[
  {
    "pl": {
      "symptom": "Pies skacze, gdy osoba się zbliża",
      "why": "Może być zbyt pobudzony lub zaniepokojony bliskością tej osoby; zachowanie samo nie ustala przyczyny.",
      "fix": "Przerwij próbę, poproś osobę o odejście i zwiększ odstęp. Nie dociskaj psa do siadu ani nie napinaj smyczy."
    },
    "en": {
      "symptom": "The dog jumps as the person approaches",
      "why": "The closeness may be exciting or worrying; the behaviour alone cannot identify the cause.",
      "fix": "End the attempt, ask the helper to move away and increase the gap. Do not push the dog into a sit or tighten the lead."
    }
  },
  {
    "pl": {
      "symptom": "Osoba chce pogłaskać psa",
      "why": "Być może nie rozumie, że celem jest powitanie opiekuna, a nie kontakt z psem.",
      "fix": "Wyjaśnij przed próbą, że pies nie musi się witać; jeśli pomocnik nie może tego uszanować, zakończ próbę."
    },
    "en": {
      "symptom": "The helper wants to pet the dog",
      "why": "They may not realise that the goal is the handler's greeting, not dog contact.",
      "fix": "Explain before the attempt that the dog need not greet them; if the helper cannot respect this, end the attempt."
    }
  },
  {
    "pl": {
      "symptom": "Pies zastyga podczas rozmowy",
      "why": "Może odczuwać stres lub ból, ale bezruch nie jest dowodem spokoju.",
      "fix": "Zakończ rozmowę i odejdź. Przy bólu lub nagłej zmianie zachowania najpierw lekarz weterynarii; agresja z historią pogryzienia wymaga certyfikowanego behawiorysty."
    },
    "en": {
      "symptom": "The dog freezes during the conversation",
      "why": "Stress or pain may be involved, but stillness is not proof of calm.",
      "fix": "End the conversation and leave. Pain or a sudden behaviour change starts with your veterinarian; aggression with a bite history needs a certified behaviour professional."
    }
  }
]
```

### `Pettrainer/Resources/Content/exercises-pass-moving-group.json`

```json
{
  "id": "pass-moving-group",
  "category": "advanced",
  "sortOrder": 31,
  "pose": "stand",
  "requires": [
    "leash",
    "side-switch"
  ],
  "gear": [
    "lead",
    "treats",
    "helper"
  ],
  "names": {
    "pl": {
      "name": "spokojne przejście obok ruchomej grupy",
      "description": "Zacznij z jedną osobą w otwartej przestrzeni z wyjściem. Dodawaj grupę po jednej stronie; idź z psem otwartym pasem obok, pies po zewnętrznej stronie. Celem jest minięcie obok najwyżej pięciu, nie między nimi."
    },
    "en": {
      "name": "walk calmly alongside a moving group",
      "description": "Start with one helper in an open space with an exit. Add a group on one side; walk the adjacent open lane with the dog on the outer side. Aim for a pass beside at most five, never through them."
    }
  },
  "tagline": {
    "pl": "Otwarta trasa obok umówionej grupy",
    "en": "An open route beside an agreed group"
  },
  "safety": {
    "pl": "To ćwiczenie jest dla psa, który już czuje się swobodnie w takim widoku lub ruchu; nie służy do leczenia lęku ani reaktywności. Powtarzające się szczekanie, rzucanie się, warczenie, kłapanie zębami lub nasilająca się reakcja oznaczają koniec samodzielnych prób z bodźcem i potrzebę konsultacji z wykwalifikowanym behawiorystą. Przy bólu lub nagłej zmianie zachowania najpierw skontaktuj się z lekarzem weterynarii. Nie zabieraj psa w przypadkowy tłum, żeby wykonać to ćwiczenie. Potrzebujesz zgadzających się dorosłych pomocników, szeroko otwartej trasy i wyjścia, bez ciasnego korytarza; grupa porusza się wspólnie po jednej stronie szerokiej trasy, a opiekun z psem idą sąsiednim, otwartym pasem; pies jest po zewnętrznej stronie opiekuna, dalej od ludzi. Jeśli grupa zacieśnia przejście, pies się wycofuje, zastyga, napina smycz albo wyraźnie się stresuje, zakończ próbę i odejdź bez szarpania — nie kończ na siłę pięciu powtórzeń. Ból lub nagła zmiana zachowania to najpierw lekarz weterynarii. Agresja z historią pogryzienia albo nasilająca się obrona zasobów wymaga certyfikowanego behawiorysty, nie samodzielnej ekspozycji w grupie. Jeśli nie da się zapewnić otwartej, bezpiecznej drogi, pomiń to ćwiczenie albo wybierz łatwiejszą wersję z mniejszą liczbą pomocników w otwartej przestrzeni.",
    "en": "This exercise is for a dog already comfortable with this sight or movement; it is not treatment for fear or reactivity. Repeated barking, lunging, growling, snapping or escalating reactions mean stop DIY trigger practice and seek a qualified behaviour professional. Consult a veterinarian first for pain or a sudden behaviour change. Do not take the dog into an unsuspecting crowd to perform this exercise. Use consenting adult helpers, a wide open route and an exit, never a narrow corridor; the group moves together on one side of a broad route while handler and dog use the adjacent open lane; the dog walks on the handler’s outer side, farther from people. If the group closes the route, the dog withdraws, freezes, tightens the lead or is clearly distressed, end the attempt and leave without jerking — never force five repetitions to finish. Pain or a sudden behaviour change starts with your veterinarian. Aggression with a bite history or escalating resource guarding needs a certified behaviour professional, not solo group exposure. If no open safe route can be arranged, skip this exercise or practise an easier version with fewer helpers in a wide open space."
  },
  "safetySummary": {
    "pl": "Zwężenie pasa, wycofanie, zamarcie, napięta smycz lub stres: przerwij i odejdź, bez wymuszania. Ból/nagła zmiana: weterynarz. Reaktywność/agresja z pogryzieniem lub obroną: certyfikowany behawiorysta.",
    "en": "Lane narrowing, withdrawal, freezing, tight lead or distress: stop and leave; do not force a pass. Pain/sudden change: veterinarian. Reactivity, bite-history aggression or escalating guarding: certified behaviour professional."
  },
  "steps": [
    {
      "ordinal": 1,
      "motion": "passMovingGroup",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Jedna osoba pomagająca idzie daleko od Was; przejdź kilka kroków z psem po dalszej stronie.",
        "setup": [
          "Umówiona dorosła osoba porusza się powoli",
          "Szeroka otwarta przestrzeń, pies po dalszej stronie, wyjście wolne"
        ],
        "reps": [
          "Poproś osobę o przewidywalny ruch z dużego odstępu",
          "Przejdź kilka kroków na luźnej smyczy i oznacz spokojny ruch"
        ],
        "note": "To przygotowanie z jedną osobą, nie przejście przez grupę. Jeśli pies chce odejść, pozwól mu i zakończ próbę.",
        "criterion": "Pies idzie kilka kroków po dalszej stronie od jednej poruszającej się osoby, z dużym odstępem i luźną smyczą."
      },
      "en": {
        "title": "",
        "instruction": "One helper moves far away; take a few steps with the dog on the far side.",
        "setup": [
          "An agreed adult helper moves slowly",
          "Wide open space, dog on far side, exit clear"
        ],
        "reps": [
          "Ask the helper for predictable movement at ample distance",
          "Walk a few slack-lead steps and mark calm movement"
        ],
        "note": "This is preparation with one person, not a group crossing. If the dog wants to leave, allow it and end the attempt.",
        "criterion": "The dog walks a few steps on the far side of one moving person, at an ample gap with a slack lead."
      }
    },
    {
      "ordinal": 2,
      "motion": "passMovingGroup",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Dwie umówione osoby idą razem po jednej stronie szerokiej trasy; przejdź z psem sąsiednim otwartym pasem.",
        "setup": [
          "Dwoje dorosłych pomocników zna trasę i może przerwać",
          "Grupa po jednej stronie, szeroki pusty pas obok, pies po zewnętrznej stronie opiekuna"
        ],
        "reps": [
          "Poproś obie osoby o powolny ruch z dużym odstępem",
          "Przejdź krótkim otwartym odcinkiem i oznacz luźną smycz"
        ],
        "note": "Dodajesz jedną osobę, nie zmniejszasz jednocześnie dystansu. Jeśli trasa się zwęża, odejdź.",
        "criterion": "Pies idzie obok dwóch poruszających się osób w szerokim pasie, po zewnętrznej stronie opiekuna, na luźnej smyczy."
      },
      "en": {
        "title": "",
        "instruction": "Two agreed helpers walk together on one side of a wide route; walk with the dog in the adjacent open lane.",
        "setup": [
          "Two adults know the route and can stop",
          "Group on one side, wide empty lane beside it, dog on the handler’s outer side"
        ],
        "reps": [
          "Ask both helpers to move slowly at ample distance",
          "Walk a short open stretch and mark a slack lead"
        ],
        "note": "Add one person without shrinking the gap at the same time. If the route narrows, leave.",
        "criterion": "The dog walks beside two moving people in a wide lane, on the handler’s outer side, with a slack lead."
      }
    },
    {
      "ordinal": 3,
      "motion": "passMovingGroup",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Trzy umówione osoby idą razem po jednej stronie szerokiej trasy; przejdź z psem sąsiednim otwartym pasem.",
        "setup": [
          "Troje dorosłych pomaga, idąc w przewidywalnym kierunku",
          "Grupa po jednej stronie, szeroki pusty pas obok, pies po zewnętrznej stronie opiekuna"
        ],
        "reps": [
          "Uzgodnij otwartą trasę i możliwość przerwania ruchu",
          "Przejdź jeden krótki odcinek obok grupy, nagradzając przy boku za luźną smycz"
        ],
        "note": "To przejście obok grupy, nie przez środek. Nie próbuj zamkniętego szyku ani zwężania pasa.",
        "criterion": "Pies idzie obok poruszającej się grupy trzech osób w szerokim pasie, na dalszej stronie opiekuna, ze smyczą luźną."
      },
      "en": {
        "title": "",
        "instruction": "Three agreed helpers walk together on one side of a wide route; walk with the dog in the adjacent open lane.",
        "setup": [
          "Three adults help, moving in a predictable direction",
          "Group on one side, wide empty lane beside it, dog on the handler’s outer side"
        ],
        "reps": [
          "Agree the open route and a way to stop movement",
          "Walk one short stretch alongside the group, rewarding at the dog’s side for a slack lead"
        ],
        "note": "This is a pass alongside the group, not through its middle. Never use a closed formation or narrow the lane.",
        "criterion": "The dog walks beside a moving group of three in a wide lane, on the far side of the handler, with a slack lead."
      }
    },
    {
      "ordinal": 4,
      "motion": "passMovingGroup",
      "sound": false,
      "pl": {
        "title": "",
        "instruction": "Idź otwartym pasem obok najwyżej pięciu umówionych osób poruszających się razem po jednej stronie.",
        "setup": [
          "Do pięciu dorosłych pomocników zna trasę i może przerwać",
          "Grupa pozostaje po jednej stronie trasy; szeroki wolny pas i wyjście, pies po zewnętrznej stronie opiekuna"
        ],
        "reps": [
          "Zacznij tylko, gdy grupa utrzyma otwarty pas obok siebie",
          "Przejdź raz obok grupy, nagródź przy boku po wyjściu"
        ],
        "note": "To spokojne minięcie obok grupy, nie przejście między ludźmi. Pięć to maksymalna liczba pomocników, nie cel do osiągnięcia; mniejsza grupa też wystarczy do ćwiczenia.",
        "criterion": "Pies przechodzi raz szerokim, otwartym pasem obok poruszającej się grupy najwyżej pięciu osób, po stronie dalszej od ludzi i na luźnej smyczy."
      },
      "en": {
        "title": "",
        "instruction": "Walk along the open lane beside at most five consenting helpers moving together on one side.",
        "setup": [
          "Up to five adult helpers know the route and can stop",
          "Group stays on one side of the route; wide open lane and exit, dog on the handler’s outer side"
        ],
        "reps": [
          "Begin only if the group can keep the lane beside it open",
          "Walk alongside the group once and reward at the dog’s side after leaving"
        ],
        "note": "This is a calm pass alongside the group, not between people. Five is the maximum number of helpers, not a target; a smaller group is enough for practice.",
        "criterion": "The dog makes one pass along a wide, open lane beside a moving group of at most five, on the side away from the people with a slack lead."
      }
    }
  ]
}
```

### `Pettrainer/Resources/Content/mistakes-pass-moving-group.json`

```json
[
  {
    "pl": {
      "symptom": "Ludzie zbliżają się i zamykają przejście",
      "why": "Może to oznaczać, że układ stał się zbyt ciasny i nieprzewidywalny.",
      "fix": "Zatrzymaj ruch grupy, odejdź szeroką drogą i zakończ próbę. Nie przeprowadzaj psa przez ciasny szpaler."
    },
    "en": {
      "symptom": "The people move closer and close the route",
      "why": "The setup may have become too narrow and unpredictable.",
      "fix": "Ask the group to stop, leave by the wide exit and end the attempt. Never move the dog through a tight corridor."
    }
  },
  {
    "pl": {
      "symptom": "Pies przestaje przyjmować nagrody lub zastyga",
      "why": "Może być przeciążony ruchem albo odczuwać ból; sama reakcja nie daje diagnozy.",
      "fix": "Przerwij i odejdź. Przy bólu lub nagłej zmianie najpierw lekarz weterynarii; przy agresji z historią pogryzienia — certyfikowany behawiorysta, nie ponowna samodzielna próba."
    },
    "en": {
      "symptom": "The dog stops taking rewards or freezes",
      "why": "The movement may be overwhelming or pain may be involved; the response is not a diagnosis.",
      "fix": "Stop and leave. Pain or a sudden change starts with your veterinarian; aggression with a bite history needs a certified behaviour professional, not another solo attempt."
    }
  },
  {
    "pl": {
      "symptom": "Nie mogę zebrać grupy z wolną drogą odejścia",
      "why": "Być może to miejsce lub układ osób nie nadaje się do bezpiecznej praktyki.",
      "fix": "Nie próbuj tego w przypadkowym tłumie. Pomiń to ćwiczenie albo wybierz łatwiejszą wersję z mniejszą liczbą umówionych osób w otwartej przestrzeni."
    },
    "en": {
      "symptom": "I cannot arrange a group with an open exit",
      "why": "The place or arrangement may not be suitable for safe practice.",
      "fix": "Do not try it in an unsuspecting crowd. Skip the exercise or practise an easier version with fewer consenting helpers in a wide space."
    }
  }
]
```

## C4. Bilingual/welfare and source limitations for the editorial gate

- Every `condition` at the final rung retains the official far-side/slack-lead requirement; the
  jogger is **oncoming**, the other person's dog is **seated**, the **owner** greets the person,
  and the last group is **moving, at most five people**. In earlier rungs the helper count,
  movement or distance is a product approximation, never a canton number.
- All helpers consent and can stop. No dog is required to greet; the dog can withdraw. The four
  passing/greeting skills do not teach behaviour modification for a reactive or bite-history dog.
  An instructor/behaviour professional must decide if direct encounter practice is appropriate.
- The seated-dog and group ladders are **not verbatim protocols** in the cited teaching sources.
  They adapt supported gradual helper/distance/slack-lead principles. Reviewer must challenge
  whether each rung is source-supported enough to bundle; block the specific ID if not.
- The generic group illustration cannot honestly encode one, two, three and five people in one
  motion. Either add count-specific marks or draw a neutral open moving-group scene and rely on
  explicit count in PL/EN copy, never imply a closed crowd around the dog.
- A missed pass resets silently and next time lowers criteria; there is no five-attempt mandate,
  no forced closeness, lead jerk, error marker or claim that the app certifies a canton goal.

## C5. Checksum ledger (bundled copy)

| Resource | Before | Bundled SHA-256 |
| --- | --- | --- |
| `exercises/play-end.json` | new | `8ffb814743d0815b46470ba0738611d29e1143e3bd3605e61bdd96e2f7e01d6e` |
| `mistakes/play-end.json` | new | `9495def3cb5de88f7d203065567898cd2a496f8786c99dec3ecca794592f18d6` |
| `exercises/stay-60.json` | new | `f48b826191ee5efc73336bd5b1b59b83662a00b9d64dc0d38d6b354722dc89cb` |
| `mistakes/stay-60.json` | new | `2f17e101577a1d49d63e5ffc4a8a8a0ba22163fa1c4669408e0c413eefa4ff06` |
| `exercises/recall-15m.json` | new | `3b7fb101afc90086e6e419c23d20a21c13ada803f6974fc8f668559ce5fd2fcf` |
| `mistakes/recall-15m.json` | new | `9fea6e0075f87819abea629641b8512226e2f7d6019a3c215cfbca3e6b895180` |
| `exercises/side-switch.json` | new | `186d4dc10b29a437ee5be0cdfbc666268af0a4970d97051262d3fae42a9e4134` |
| `mistakes/side-switch.json` | new | `d1ce3c036d7be28bd31128e0587e97db348b5fd577b2221c5c65d31483ec4bb8` |
| `exercises/loose-lead-50m.json` | new | `49eb10c5909e14f28d2a980748f3a92bbcf93d84e0c01100472180730f16d6d2` |
| `mistakes/loose-lead-50m.json` | new | `d75a43db3a38ac31b628bc6ad5615705a21d4f729ee66c1f73505a2ab7309763` |
| `exercises/muzzle-10s.json` | new | `0ace40ef3ab675e1ed742c4bc0f7baa54e8bcb5d787fb4c0ec623b532382e033` |
| `mistakes/muzzle-10s.json` | new | `b4ed3717b375fcc304483d9ae9dcb353d8d943dd97454b721c4e5e0ef3a584f7` |
| `exercises/pass-person.json` | new | `cfd96ee26bb5c746483fbcba2f740a5338af3fadb0a5763ab8ea21d979d81fc2` |
| `mistakes/pass-person.json` | new | `9ea2d45cbdb52d1da29dbbf7f5a0bd0906710be25f810c8a3ea26310ddc4235c` |
| `exercises/pass-seated-dog.json` | new | `49f4e033d6455eebe2ad6a653cf05153789b1a4dedfe4fbfa063a9d79c7da494` |
| `mistakes/pass-seated-dog.json` | new | `b2e0aa6401ac85ee5f2a2ed779d8630eafd55f59d229743f2839fe8c1cd85601` |
| `exercises/pass-jogger.json` | new | `df62b33dfe4705df09df75d000a3416936fa28b28702cffca0bbbe797b7a3198` |
| `mistakes/pass-jogger.json` | new | `090c659353fc828cc0d8812f328c6aeeaf711353d5182675459658aca2ebde14` |
| `exercises/greeting-calm.json` | new | `33b37f68b8963fdf7dfd740078f6b3225a7e4436fb2c3b50a82629d1d53f6d14` |
| `mistakes/greeting-calm.json` | new | `107c22fde893d5cf098d9728fccbccbb47b723e75b4ce5239e41ca2359adf26a` |
| `exercises/pass-moving-group.json` | new | `ccfd2976e604f766ebfd75ba4da2c1157729423d498a5191279e9b234689274a` |
| `mistakes/pass-moving-group.json` | new | `742f1cc370c05de202853c2ae777256613904f54a418662c55d711bf57f1a6d0` |
