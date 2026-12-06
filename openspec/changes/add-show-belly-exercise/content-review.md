# Belly-up bilingual content ledger — draft for independent review

Date reviewed: 2026-11-13 (draft only; nothing below is bundled yet)

User-approved scope: teach `pokaż brzuszek` / “show your belly” as a voluntary brief belly-up. This is not `down`, not a full roll onto the opposite side, not a held supine position, not belly handling or an examination, and not proof of trust, submission or emotional calm.

## Product adaptation and source limits

| Claim or mechanic | S1 AKC | S2 Purina UK | Product decision and boundary | Disposition |
| --- | --- | --- | --- | --- |
| Begin from an established down. | Explicitly useful if dog knows `down`. | Explicit step 1. | `requires: ["down"]`, advisory only; rung 1 starts from a comfortable down. | Supported; product wording is original. |
| Food near the nose guides a shift toward the shoulder/hip and then side-lying. | Explicit. | Explicit hip-tipping progression. | Rungs 1–2 follow this exact intermediate progression. | Supported; adaptation only splits the first transition into two observable criteria. |
| From side-lying, moving the lure toward the back can bring the dog onto its back. | Explicit. | Explicit continuation over the back. | Rung 3 stops at brief belly exposure; no complete roll. | Supported for reaching the back; explicit product limit. Source itself goes further, so full-roll text is deliberately omitted. |
| Fade lure → gesture → cue. | Explicit gradual reduction and later verbal cue. | Explicit fading and optional verbal cue. | Rungs 4–6: empty hand, word-pause-gesture, then word-only criterion. | Supported methodologically; project voice sequencing and 3-second criterion are training-copy choices, not source claims. |
| Soft, quiet space; observe preferred side; short physically demanding practice; pause if struggling; avoid dogs around. | Not needed for this field. | Explicit or explicit advice section. | Safety/notes/troubleshooting use soft nonslip surface, preferred side, short practice, stop and professional help where warranted. | Supported organizational guidance, rephrased. No age/fitness eligibility rule or guaranteed outcome. |
| Reward while the dog remains on its back. | Source says reward after rolling and does not prescribe back-feeding. | Rewards completed roll; not a supine-feeding protocol. | Product says mark then let the dog return comfortably to side/down before eating. No restraint or food placed in an inverted mouth. | Required welfare adaptation; not attributed to S1/S2. |
| Belly exposure means trust, consent, calm or clinical benefit. | Not supported. | Not supported. | Explicitly not claimed. Belly exposure is merely the trained position and does not authorize touch. | Omitted / prohibited claim. |
| Back/hip pain diagnosis, guaranteed suitability, universal ability, or a cure. | Not supported. | Gives possible discomfort but no diagnostic protocol. | Copy says signs of discomfort/sudden change may have physical causes; consult veterinarian. | Tentative referral only. No diagnosis, clinical mechanism or professional endorsement. |
| Practice in every environment or force through discomfort. | Not supported. | Advises pause and address reasons. | Environment access remains unrestricted, but troubleshooting says return to an easier version and stop if concerned. | Supported; no pressure or completion promise. |

## Proposed `Pettrainer/Resources/Content/exercises-belly-up.json`

```json
{
  "id": "belly-up",
  "category": "advanced",
  "sortOrder": 12,
  "pose": "belly-up",
  "requires": [
    "down"
  ],
  "gear": [
    "treats",
    "mat"
  ],
  "safety": {
    "pl": "Ćwicz na miękkiej, antypoślizgowej macie i zostaw psu dość miejsca do obrócenia się. Ruch ma być dobrowolny: nie popychaj, nie przewracaj, nie przytrzymuj ani nie ciągnij za łapy. Pies może w każdej chwili odejść; po oznaczeniu zachęć go do wygodnego powrotu na bok, zanim podasz nagrodę. To ćwiczenie nie oznacza zgody na dotyk brzucha ani nie jest badaniem. Przerwij, jeśli pies napina się, boi lub wykazuje dyskomfort. Nagła zmiana ruchu lub podejrzenie bólu mogą wskazywać na problem zdrowotny — skonsultuj się z lekarzem weterynarii. Przy agresji z historią ugryzień lub narastającym pilnowaniu zasobów nie próbuj ćwiczyć samodzielnie; skontaktuj się z lekarzem weterynarii lub certyfikowanym behawiorystą. Krótka seria pozostaje nieukończona, jeśli przerwiesz ją ze względu na dobrostan psa.",
    "en": "Practice on a soft, nonslip mat and leave enough room to turn. The movement must be voluntary: do not push, flip, hold or pull the dog’s legs. The dog may leave at any time; after marking, encourage a comfortable return onto its side before giving the reward. This exercise does not mean the dog consents to belly touch and is not an examination. Stop if the dog stiffens, seems afraid or shows discomfort. A sudden change in movement or possible pain may indicate a health problem — consult your veterinarian. For aggression with a bite history or escalating resource guarding, do not attempt this on your own; contact your veterinarian or a certified behaviour professional. A short set stays unfinished when you stop for the dog’s welfare."
  },
  "names": {
    "pl": {
      "name": "pokaż brzuszek",
      "description": "Pies sam, na Twoje żądanie, obraca się brzuchem ku górze i chwilę tak zostaje, aby wygodnie odebrać nagrodę. Nie jest to pełne przetoczenie na drugi bok ani leżenie na plecach na siłę. Nauczymy ruchu po małych krokach: z leżenia przez bok do krótkiego pokazania brzucha."
    },
    "en": {
      "name": "show your belly",
      "description": "At your request, the dog voluntarily turns its belly upward, then returns comfortably to its side for the reward. This is not a full roll onto the other side or a forced back position. We teach the movement in small steps: from down, through the side, to a brief belly-up."
    }
  },
  "tagline": {
    "pl": "Krótko i z własnej woli",
    "en": "Brief, by choice"
  },
  "steps": [
    {
      "ordinal": 1,
      "motion": "belly-up",
      "pl": {
        "title": "",
        "instruction": "Z leżenia delikatnie prowadź smakołyk ku biodru, aż ciężar psa przejdzie na bok.",
        "setup": [
          "Pies leży wygodnie na macie",
          "Miękkie, antypoślizgowe podłoże i dużo miejsca",
          "Obserwuj, na którą stronę pies naturalnie przechyla biodro"
        ],
        "reps": [
          "Usiądź po stronie, na którą chcesz przechylić psa",
          "Przyłóż smakołyk do nosa i prowadź go powoli ku biodru, blisko ciała",
          "Oznacz każde wyraźne przeniesienie ciężaru i nagródź, gdy pies może wygodnie odebrać jedzenie"
        ],
        "note": "Wybierz stronę, która jest dla psa łatwiejsza. Nie poprawiaj pozycji ręką i nie przechylaj go dalej, jeśli przestaje podążać za smakołykiem.",
        "criterion": "Co najmniej jedno biodro wyraźnie odrywa się od matki i ciężar przechodzi na bok."
      },
      "en": {
        "title": "",
        "instruction": "From a down, guide the treat gently toward the hip until the dog's weight shifts onto one side.",
        "setup": [
          "The dog is lying comfortably on the mat",
          "A soft, nonslip surface and plenty of space",
          "Notice which hip the dog naturally tips toward"
        ],
        "reps": [
          "Sit on the side toward which you are guiding the dog",
          "Put the treat at the nose and move it slowly toward the hip, close to the body",
          "Mark each clear weight shift and reward once the dog can take the food comfortably"
        ],
        "note": "Choose the easier side for the dog. Do not correct its position with your hand or push it farther if it stops following the treat.",
        "criterion": "At least one hip clearly lifts off the mat and the weight moves onto one side."
      }
    },
    {
      "ordinal": 2,
      "motion": "belly-up",
      "pl": {
        "title": "",
        "instruction": "Wydłuż ten sam ruch tak, aby pies położył się całym bokiem na macie.",
        "setup": [
          "To samo miękkie miejsce",
          "Ten sam wygodny kierunek przechylania"
        ],
        "reps": [
          "Przechyl psa na biodro jak w poprzednim kroku",
          "Prowadź smakołyk w łagodnym łuku wzdłuż boku, nie nad głową",
          "Oznacz przejście na bok i nagródź po powrocie do wygodnej pozycji"
        ],
        "note": "Jeśli pies wstaje, smakołyk prawdopodobnie idzie za wysoko lub za daleko. Obniż i skróć tor ruchu; nie ciągnij psa za łapami.",
        "criterion": "Tułów spoczywa na jednym boku, a biodra i łapy nie są powykręcane."
      },
      "en": {
        "title": "",
        "instruction": "Extend the same movement until the dog lies on its whole side on the mat.",
        "setup": [
          "The same soft place",
          "The same comfortable tipping direction"
        ],
        "reps": [
          "Tip the dog onto its hip as in the previous step",
          "Follow a gentle curve along the side, not over the head",
          "Mark the transition onto the side and reward once the dog is comfortable"
        ],
        "note": "If the dog stands, the treat is probably too high or too far away. Lower and shorten the path; do not pull on its legs.",
        "criterion": "The body rests on one side, with the hips and legs untwisted."
      }
    },
    {
      "ordinal": 3,
      "motion": "belly-up",
      "pl": {
        "title": "",
        "instruction": "Z boku prowadź smakołyk jeszcze odrobinę ku górze, aż brzuch na krótko znajdzie się do góry.",
        "setup": [
          "To samo miękkie miejsce",
          "Nie planuj pełnego obrotu ani dłuższego utrzymania"
        ],
        "reps": [
          "Przechyl psa na bok",
          "Powoli przesuwaj smakołyk ku tyłowi i lekko ku górze, bez pośpiechu",
          "Oznacz moment, w którym brzuch patrzy ku górze, poczekaj, aż pies sam wróci na bok, i dopiero wtedy podaj nagrodę"
        ],
        "note": "Cel jest osiągnięty, gdy brzuch wyraźnie znajdzie się ku górze na tyle długo, że zdążysz oznaczyć ruch. Nie utrzymuj psa na grzbiecie i nie przetaczaj go na drugi bok.",
        "criterion": "Brzuch wyraźnie zwraca się ku górze, pies sam utrzymuje tę krótką pozycję i może swobodnie wrócić na bok przed odebraniem nagrody."
      },
      "en": {
        "title": "",
        "instruction": "From the side, guide the treat slightly farther back and upward until the belly briefly faces up.",
        "setup": [
          "The same soft place",
          "Do not plan a complete roll or a longer held position"
        ],
        "reps": [
          "Tip the dog onto its side",
          "Slowly move the treat toward the rear and slightly upward without hurrying",
          "Mark when the belly is up, wait for the dog to return to its side, and only then give the reward"
        ],
        "note": "The goal is met when the belly is clearly upward long enough to mark. Do not hold the dog on its back or roll it onto the other side.",
        "criterion": "The belly clearly turns upward, the dog holds the brief position on its own, and it can return freely to its side before taking the reward."
      }
    },
    {
      "ordinal": 4,
      "motion": "belly-up",
      "pl": {
        "title": "",
        "instruction": "Pusty gest prowadzi, nagroda czeka w drugiej ręce.",
        "setup": [
          "Przenieś smakołyki do drugiej ręki, za plecy"
        ],
        "reps": [
          "Zrób ten sam łagodny gest pustą ręką",
          "Czekaj na krótkie zwrócenie brzucha ku górze",
          "Oznacz, poczekaj na wygodny powrót na bok i nagródź z drugiej ręki"
        ],
        "note": "Na tym etapie nie pokazuj najpierw jedzenia. Jeśli pies podąża tylko za widocznym smakołykiem, wróć na chwilę do poprzedniego kroku.",
        "criterion": "Pies wykonuje krótkie pokazanie brzucha na gest pustej ręki i odbiera nagrodę po powrocie do wygodnej pozycji."
      },
      "en": {
        "title": "",
        "instruction": "The empty hand leads, and the reward waits in the other hand.",
        "setup": [
          "Move the treats to your other hand, behind your back"
        ],
        "reps": [
          "Make the same gentle gesture with an empty hand",
          "Wait for the belly to turn briefly upward",
          "Mark it, wait for the dog to settle back onto its side, then reward from the other hand"
        ],
        "note": "Do not show the food first at this stage. If the dog follows only visible food, return briefly to the previous step.",
        "criterion": "The dog gives a brief belly-up to the empty-hand gesture and receives the reward after returning comfortably."
      }
    },
    {
      "ordinal": 5,
      "motion": "belly-up",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Powiedz „pokaż brzuszek”, odczekaj sekundę w ciszy i pokaż gest.",
        "setup": [
          "Nagroda w drugiej ręce"
        ],
        "reps": [
          "Powiedz „pokaż brzuszek” — raz",
          "Odczekaj sekundę w ciszy",
          "Zrób gest, oznacz krótkie odsłonięcie brzucha, poczekaj na powrót na bok i nagródź"
        ],
        "note": "Słowo musi wybrzmieć przed gestem. Nie powtarzaj go i nie mów w trakcie ruchu ręki.",
        "criterion": "Po sekwencji słowo–pauza–gest pies sam obraca brzuch ku górze i wygodnie wraca po nagrodę."
      },
      "en": {
        "title": "",
        "instruction": "Say “show your belly,” wait one quiet second, then give the gesture.",
        "setup": [
          "The reward in your other hand"
        ],
        "reps": [
          "Say “show your belly” — once",
          "Wait a second in silence",
          "Give the gesture, mark the brief belly-up, wait for the dog to return to its side, then reward"
        ],
        "note": "The word must land before the gesture. Do not repeat it or speak during the hand movement.",
        "criterion": "After the word-pause-gesture sequence, the dog turns its belly upward on its own and returns comfortably for the reward."
      }
    },
    {
      "ordinal": 6,
      "motion": "belly-up",
      "pl": {
        "title": "",
        "instruction": "Spróbuj samego słowa. Reakcja po geście to pudło.",
        "setup": [
          "Ręce opuszczone wzdłuż ciała",
          "Nagroda przygotowana, ale niewidoczna"
        ],
        "reps": [
          "Powiedz „pokaż brzuszek” i czekaj trzy sekundy",
          "Brzuch ku górze bez gestu — oznacz, poczekaj na powrót na bok i nagródź",
          "Jeśli pies nie zareaguje, przerwij próbę w ciszy i wróć do wcześniejszego, udanego kroku"
        ],
        "note": "Nie pokazuj natychmiast gestu i nie komentuj braku odpowiedzi. Trzy sekundy to kryterium punktowane, nie limit, w którym wolno naciskać na psa.",
        "criterion": "Samo słowo wywołuje krótkie zwrócenie brzucha ku górze w ciągu trzech sekund, bez gestu ani powtarzania komendy."
      },
      "en": {
        "title": "",
        "instruction": "Try the word alone. A belly-up that needed the gesture is a miss.",
        "setup": [
          "Hands at your sides",
          "The reward is ready but not visible"
        ],
        "reps": [
          "Say “show your belly” and wait three seconds",
          "If the belly turns upward without the gesture, mark it, wait for the dog to return to its side and reward",
          "If not, end the attempt quietly and return to the earlier successful rung"
        ],
        "note": "Do not reveal the gesture immediately or comment on the missing response. The three seconds are the scored criterion, not a countdown for pressuring the dog.",
        "criterion": "The word alone produces a brief belly-up within three seconds, with no gesture or repeated cue."
      }
    }
  ]
}
```

## Proposed `Pettrainer/Resources/Content/mistakes-belly-up.json`

```json
[
  {
    "pl": {
      "symptom": "Pies wstaje zamiast przechylić się na bok.",
      "why": "Ruch może być za duży, smakołyk za wysoko albo podłoże za śliskie.",
      "fix": "Skróć i obniż gest, sprawdź matę i zostaw więcej miejsca. Wróć do leżenia, a potem do ostatniej wersji, w której pies chętnie podążał za ręką; nie przytrzymuj go, aby dokończyć serię."
    },
    "en": {
      "symptom": "The dog stands instead of tipping onto its side.",
      "why": "The movement may be too large, the treat too high, or the surface too slippery.",
      "fix": "Shorten and lower the gesture, check the mat and leave more room. Return to the down, then to the last version the dog followed willingly; do not hold it in place to finish the set."
    }
  },
  {
    "pl": {
      "symptom": "Pies kładzie się na bok, ale nie obraca brzucha ku górze.",
      "why": "Ten etap wymaga większego przechylenia i może być dla psa mniej wygodny.",
      "fix": "Przez kilka prób zatrzymaj się wyłącznie na boku i nagradzaj samo przechylenie biodra. Później skróć gest prowadzący ku grzbietowi; nie przetaczaj psa na drugi bok na siłę."
    },
    "en": {
      "symptom": "The dog lies on its side but does not turn the belly upward.",
      "why": "This rung requires a larger tilt and may feel less comfortable.",
      "fix": "For several attempts, stop at the side and reinforce the hip shift alone. Later shorten the gesture toward the back; do not force a roll onto the other side."
    }
  },
  {
    "pl": {
      "symptom": "Pies reaguje tylko wtedy, gdy widzi smakołyk w ręce.",
      "why": "Smakołyk został za szybko zastąpiony pustym gestem.",
      "fix": "Wróć do pokazu z jedzeniem na kilka udanych prób, potem prowadź pustą ręką i podawaj nagrodę z drugiej ręki. Nie zostawiaj widocznego przysmaku przy docelowym teście słowa."
    },
    "en": {
      "symptom": "The dog responds only when it can see the food in your hand.",
      "why": "The lure was faded before the gesture had become clear.",
      "fix": "Return to visible-food guidance for several successful attempts, then lead with an empty hand and feed from the other hand. Keep the treat out of sight for the final word-only test."
    }
  },
  {
    "pl": {
      "symptom": "Pies napina się, odsuwa lub unika przejścia przez bok i brzuch.",
      "why": "Pozycja na grzbiecie bywa mniej stabilna, a nagła zmiana ruchu może również wskazywać na dyskomfort.",
      "fix": "Przerwij ćwiczenie i nie kontynuuj w tej sesji. Zapewnij miękką, antypoślizgową matę i następnym razem zatrzymaj się na łatwiejszym etapie. Jeśli unikanie jest nowe, jednostronne lub towarzyszy mu jęk / zmiana chodu, skonsultuj się z lekarzem weterynarii; przy agresji z historią ugryzień lub narastającym pilnowaniu zasobów poszukaj pomocy weterynarza i certyfikowanego behawiorysty zamiast próbować dalej."
    },
    "en": {
      "symptom": "The dog stiffens, moves away or avoids passing through the side and belly position.",
      "why": "A back position can feel less stable, and a sudden change in movement may also indicate discomfort.",
      "fix": "Stop and do not continue this session. Use a soft, nonslip mat and, when you return, stay at an easier rung. If the avoidance is new, one-sided or accompanied by vocalizing or a changed gait, consult your veterinarian. For aggression with a bite history or escalating resource guarding, seek help from a veterinarian and certified behaviour professional instead of continuing."
    }
  },
  {
    "pl": {
      "symptom": "Pies chętnie pokazuje brzuszek tylko w domu.",
      "why": "Nowe miejsce, zapachy, dźwięki i inne psy mogą utrudniać ćwiczenie fizycznie wymagającego ruchu.",
      "fix": "Zacznij w spokojnym, nieznanym psu miejscu z dużą ilością miejsca i matą, albo wróć na kilka prób do domu. Nie ćwicz w pobliżu innych psów, jeśli pies jest tam niepewny. Zmiana środowiska może sprawić, że tymczasowo potrzebny będzie wcześniejszy, łatwiejszy krok."
    },
    "en": {
      "symptom": "The dog only shows its belly readily at home.",
      "why": "A new place, smells, sounds and other dogs can make this physically demanding movement harder.",
      "fix": "Begin in a quiet place with space and a mat, or return to the home setting for a few attempts. Do not practice near other dogs if the dog is unsure there. A change of context may temporarily require an easier rung."
    }
  }
]
```

## Per-field review notes

| Field pair | Status and rationale |
| --- | --- |
| `names`, `tagline` | PL/EN aligned. Both state voluntary brief exposure, not full roll, forced back hold, touch consent, trust or calm. |
| `safety` | PL/EN aligned. Soft nonslip surface/space, voluntary movement, no pushing/flipping/holding/pulling legs, immediate withdrawal, reward after comfortable return, no touch/exam implication, fear/discomfort stop, tentative physical-problem attribution, vet/behaviour referral and incomplete-set honesty. |
| Step 1 | PL/EN criteria agree. Source-backed food near nose toward hip; observed preferred direction; no hand correction. |
| Step 2 | PL/EN criteria agree. Gentle side path; not over the head; standing means lower/shorten path. |
| Step 3 | PL/EN criteria agree. This is the requested product adaptation: brief belly exposure, no roll-through and no holding; reward only after a self-selected comfortable return. |
| Step 4 | PL/EN criteria agree. Empty hand leads, reward from other hand; no visible lure. |
| Step 5 | PL/EN criteria agree. One spoken cue, one-second quiet pause, gesture. `sound: true`. |
| Step 6 | PL/EN criteria agree. Three-second word-only scoring criterion; no cue repetition or pressure; a miss returns silently to an easier successful rung. |
| Troubleshooting | Five paired entries cover standing, stopping at side, lure dependence, withdrawal/possible discomfort and context change. Causes are phrased “may” / może in PL/EN; pain, bite-history aggression and escalating guarding route away from DIY practice. |
| Source boundary | S1/S2 support side-lying/back-exposure mechanics and progressive fading, but both continue beyond this product. Brief reveal, self-return and reward timing are welfare adaptations and do not receive unsupported clinical interpretation. |
| Locale review | Every changed/added field has an independent EN counterpart. Negative wording bans any translation drift into full roll or forced handling during copy review. |
| Hashes | Deliberately absent at draft stage. Compute current-byte SHA-256 values only after user approves exact prose and the resources are bundled; add only the two new ledger entries and rescan all registered keys for drift. |
