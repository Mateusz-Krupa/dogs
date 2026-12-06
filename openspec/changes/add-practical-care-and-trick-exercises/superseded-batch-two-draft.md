# Superseded batch-two draft — alternative motion set (NOT a bundling source)

This is the duplicate draft that was deleted from `content-review.md` during the copy gate on
2026-12-05. It used the motion set `muzzlePresent`/`muzzleTarget`/`muzzleNoseIn`/`muzzleStraps`/
`muzzleWear`/`muzzleWalk` with a single `chinRest` motion and chin pose `sit`, after corrections
R14–R24 of the first editorial round. The gate consolidated the batch onto the appendix motion set
(`muzzleTarget`/`muzzleApproach`/`muzzleStrap`/`muzzleFastened`/`muzzleWalk`, chin pose `stand`),
which is now the canonical copy in `content-review.md` §§7–12. Two ideas from this draft survived
there: the per-claim provenance table style and the single-motion chin fade with an explicit
`LureStages` boundary. Nothing may be extracted from this file for bundling.

## Copy as it stood when deleted (PL/EN, sha of each block in the ledger note)

### Resources/Content/exercises/muzzle.json

```json
{
  "id": "muzzle",
  "category": "foundation",
  "sortOrder": 15,
  "pose": "stand",
  "requires": [],
  "gear": [
    "treats",
    "basket-muzzle"
  ],
  "names": {
    "pl": {
      "name": "dobrowolny kaganiec",
      "description": "Pies sam wkłada nos do kagańca koszowego i spokojnie w nim zostaje. Dzięki temu wizyta u weterynarza albo nagła sytuacja nie zamieniają się w siłowanie — nikt niczego nie musi wciskać na pysk."
    },
    "en": {
      "name": "voluntary muzzle",
      "description": "The dog puts its own nose into a basket muzzle and stays relaxed in it. That is what keeps a vet visit or an emergency from turning into a wrestling match — nobody has to force anything onto the muzzle."
    }
  },
  "tagline": {
    "pl": "Nos wchodzi sam",
    "en": "The nose goes in by itself"
  },
  "safety": {
    "pl": "Kaganiec musi być koszowy: pies powinien w nim dyszeć, pić i przyjmować nagrody, a jego kształt nie może ograniczać widzenia ani ruchu pyska. Nos wchodzi do środka sam — nie wciskaj go i nie zapinaj na siłę. Kaganiec nie zmienia tego, co pies czuje: nie leczy lęku ani reaktywności, więc trudnych sytuacji nadal unikaj. Sygnał stresu w zapiętym kagańcu znaczy: spokojnie odpiąć od razu i skończyć tę próbę, a nie odliczać do końca. Zapiętego kagańca nie zostawiaj na psie bez nadzoru i nie używaj go jako kary. Sztywnienie, ból albo nagła zmiana zachowania to najpierw lekarz weterynarii. Warczenie, kłapnięcie zębami albo historia pogryzienia, obrona zasobów przy misce albo trudność z dotykiem pyska to osobna sprawa: wymaga certyfikowanego behawiorysty, zanim zaczniesz ten trening.",
    "en": "The muzzle must be a basket type: the dog has to be able to pant, drink and take rewards through it, and the fit may not obscure vision or restrict the mouth. The nose goes in by itself — never push it in and never fasten it by force. A muzzle does not change how the dog feels: it does not treat fear or reactivity, so hard situations still need avoiding. A distress signal in a fastened muzzle means undo it calmly right now and end this attempt — not wait out the clock. Never leave a fastened muzzle on an unsupervised dog and never use it as a punishment. Stiffening, pain or a sudden behaviour change starts with your veterinarian. Growling, a teeth-snap or a bite history, guarding around the food bowl, or difficulty with a touched muzzle are a separate matter: they need a certified behaviour professional before this training begins."
  },
  "steps": [
    {
      "ordinal": 1,
      "motion": "muzzlePresent",
      "pose": "look",
      "pl": {
        "title": "",
        "instruction": "Pokaż kaganiec z dystansu i nagradzaj samo spojrzenie w jego stronę.",
        "setup": [
          "Cichy pokój, pies swobodnie stoi",
          "Koszowy kaganiec w Twojej ręce, na wysokości klatki piersiowej",
          "Smakołyki gotowe do rzucenia na podłogę"
        ],
        "reps": [
          "Unieś kaganiec spokojnie i trzymaj go nieruchomo",
          "Gdy pies na niego spojrzy — oznacz i rzuć smakołyk z dala od kagańca",
          "Opuść kaganiec i powtórz po chwili"
        ],
        "note": "Nagroda ląduje z dala od kagańca, żeby to pies wybierał dystans. Jeśli odwraca głowę albo napina się, kaganiec jest za blisko albo unoszony za wysoko.",
        "criterion": "Pies sam patrzy w stronę pokazanego kagańca."
      },
      "en": {
        "title": "",
        "instruction": "Show the muzzle from a distance and pay the glance toward it.",
        "setup": [
          "A quiet room, the dog standing freely",
          "A basket muzzle in your hand at chest height",
          "Treats ready to toss to the floor"
        ],
        "reps": [
          "Lift the muzzle calmly and hold it still",
          "When the dog glances at it — mark and toss a treat away from the muzzle",
          "Lower the muzzle and repeat after a moment"
        ],
        "note": "The reward lands away from the muzzle so the dog gets to choose the distance. If they look away or stiffen, the muzzle is too close or lifted too high.",
        "criterion": "The dog looks toward the shown muzzle on their own."
      }
    },
    {
      "ordinal": 2,
      "motion": "muzzleTarget",
      "pl": {
        "title": "",
        "instruction": "Rozłóż smakołyki wokół kagańca leżącego na podłodze i nagradzaj samo podejście do otworu.",
        "setup": [
          "Ten sam pokój",
          "Kaganiec leży na podłodze otworem do góry",
          "Kilka smakołyków obok wejścia"
        ],
        "reps": [
          "Połóż kaganiec i stań spokojnie obok",
          "Gdy pies podejdzie go powąchać — oznacz i nagródź",
          "Na koniec włóż smakołyk odrobinę do środka"
        ],
        "note": "Zostaw kaganiec na podłodze — nie podnoś go do pyska. Nie wzywaj i nie prowadź psa do środka: decyzja ma należeć do niego.",
        "criterion": "Pies sam podchodzi do otworu leżącego kagańca."
      },
      "en": {
        "title": "",
        "instruction": "Lay a ring of treats around the muzzle on the floor and pay the approach itself.",
        "setup": [
          "The same room",
          "The muzzle lying on the floor with its opening up",
          "A few treats beside the opening"
        ],
        "reps": [
          "Put the muzzle down and stand calmly nearby",
          "When the dog comes to sniff it — mark and reward",
          "Finally, place one treat just inside the opening"
        ],
        "note": "Leave the muzzle on the floor — do not lift it toward the face. Don't call or lead the dog in: the decision has to stay theirs.",
        "criterion": "The dog approaches the opening of the floor muzzle by themselves."
      }
    },
    {
      "ordinal": 3,
      "motion": "muzzleTarget",
      "pl": {
        "title": "",
        "instruction": "Trzymaj kaganiec nieruchomo na wysokości nosa, smarowidło najpierw na krawędzi, potem coraz głębiej, aż pies sam włoży do niego nos.",
        "setup": [
          "Kaganiec trzymany stabilnie, na wysokości nosa psa",
          "Odrobina pasty na krawędzi otworu, potem głębiej w koszu",
          "Pies stoi swobodnie"
        ],
        "reps": [
          "Podaj kaganiec ze smarowidłem na krawędzi i trzymaj spokojnie",
          "Gdy pies kończy lizać, delikatnie cofnij kaganiec do siebie",
          "Za każdym razem, gdy nos znajdzie się w środku — oznacz i nagródź"
        ],
        "note": "Ruch zawsze od psa, nigdy do psa. Jeśli cofa głowę, smarowidło było za blisko otworu albo kaganiec podszedł zbyt blisko pyska.",
        "criterion": "Pies sam wkłada nos do nieruchomego, niezapiętego kagańca."
      },
      "en": {
        "title": "",
        "instruction": "Hold the muzzle still at nose height, paste first on the rim and then deeper, until the dog puts their own nose inside.",
        "setup": [
          "The muzzle held steadily at the dog's nose height",
          "A little paste on the edge of the opening, then deeper in the basket",
          "The dog standing freely"
        ],
        "reps": [
          "Offer the muzzle with paste on the rim and hold it calmly",
          "As the dog finishes licking, ease the muzzle back toward you",
          "Each time the nose goes inside — mark and reward"
        ],
        "note": "The movement is always away from the dog, never toward them. If the head comes back, the paste was too close to the opening or the muzzle came too close to the face.",
        "criterion": "The dog puts their nose into the still, unfastened muzzle on their own."
      }
    },
    {
      "ordinal": 4,
      "motion": "muzzleNoseIn",
      "pl": {
        "title": "",
        "instruction": "Pokaż pusty kaganiec i poczekaj; nagrodę podaj przez tylny otwór dopiero po wkłożeniu nosa.",
        "setup": [
          "Pusty kaganiec trzymany spokojnie na wysokości nosa",
          "Smakołyk albo pasta w drugiej ręce, do podania od tyłu koszyka"
        ],
        "reps": [
          "Pokaż pusty kaganiec i czekaj",
          "Gdy pies sam wsunie nos, szukając nagrody — oznacz",
          "Wciśnij nagrodę przez otwór z tyłu kagańca"
        ],
        "note": "Brak nosa w środku nie jest porażką: w następnym podejściu włóż na chwilę smakołyk do środka i znowu spróbuj z pustym. Nie przytrzymuj kagańca na pysku w oczekiwaniu.",
        "criterion": "Pies wkłada nos do pustego kagańca z własnej inicjatywy."
      },
      "en": {
        "title": "",
        "instruction": "Show an empty muzzle and wait; deliver the reward through the rear opening only after the nose goes in.",
        "setup": [
          "An empty muzzle held calmly at nose height",
          "A treat or paste in your other hand, to be given through the back of the basket"
        ],
        "reps": [
          "Show the empty muzzle and wait",
          "When the dog puts their nose in on their own, looking for a reward — mark",
          "Push the reward through the gap at the back of the muzzle"
        ],
        "note": "No nose inside is not a failure: drop a treat in for the next attempt, then try empty again. Never hold the muzzle on the face while you wait.",
        "criterion": "The dog puts their nose into the empty muzzle on their own initiative."
      }
    },
    {
      "ordinal": 5,
      "motion": "muzzleNoseIn",
      "pl": {
        "title": "",
        "instruction": "Policz w głowie do jednego, zanim oznaczysz nos w kagańcu; nagroda nadal przez tylny otwór.",
        "setup": [
          "Pusty kaganiec w dłoni, nieruchomo",
          "Tempo spokojne, żadnego naciskania"
        ],
        "reps": [
          "Poczekaj, aż pies włoży nos",
          "Policz spokojnie do jednego",
          "Oznacz i podaj nagrodę przez tył koszyka"
        ],
        "note": "Jeśli nos wychodzi, zanim zdążysz oznaczyć, sekunda jest dziś za długa — wróć na chwilę do kroku czwartego i skróć czekanie.",
        "criterion": "Nos zostaje w kagańcu przez sekundę."
      },
      "en": {
        "title": "",
        "instruction": "Count one in your head before you mark the nose in the muzzle; the reward still goes through the rear opening.",
        "setup": [
          "The empty muzzle in your hand, held still",
          "A calm pace, no pressure at all"
        ],
        "reps": [
          "Wait for the dog to insert their nose",
          "Calmly count one",
          "Mark and deliver the reward through the back of the basket"
        ],
        "note": "If the nose comes out before you can mark, one second is too much for today — go back briefly to step four and shorten the wait.",
        "criterion": "The nose stays in the muzzle for one second."
      }
    },
    {
      "ordinal": 6,
      "motion": "muzzleNoseIn",
      "pl": {
        "title": "",
        "instruction": "Wydłużaj czas małymi krokami, aż nos zostanie w kagańcu przez trzy sekundy; nagroda z tyłu koszyka.",
        "setup": [
          "Pusty kaganiec w dłoni",
          "Pasy luźne i rozpięte"
        ],
        "reps": [
          "Poczekaj na nos w kagańcu",
          "Policz do trzech",
          "Oznacz i podaj nagrodę przez tylny otwór"
        ],
        "note": "Wydłużaj naprawdę po kawałku, z przerwami między próbami. Trzy sekundy to dziś koniec — nie cały spacer.",
        "criterion": "Nos zostaje w kagańcu przez trzy sekundy."
      },
      "en": {
        "title": "",
        "instruction": "Grow the time in small increments until the nose stays in for three seconds; the reward comes through the back.",
        "setup": [
          "The empty muzzle in your hand",
          "Straps loose and undone"
        ],
        "reps": [
          "Wait for the nose to go in",
          "Count to three",
          "Mark and give the reward through the rear opening"
        ],
        "note": "Lengthen in genuinely small pieces, with pauses between attempts. Three seconds is the end of today — not the whole walk.",
        "criterion": "The nose stays in the muzzle for three seconds."
      }
    },
    {
      "ordinal": 7,
      "motion": "muzzleStraps",
      "pl": {
        "title": "",
        "instruction": "Oswoj dźwięk klamry i samo dotykanie pasami: dotknij karku i przerzuć pasy luźno, nie zapinaj.",
        "setup": [
          "Nos w kagańcu",
          "Pasy rozwinięte na najdłuższą, najluźniejszą ustawienie",
          "Klamra w Twojej dłoni"
        ],
        "reps": [
          "Zepnij klamrę kilka razy na dystans, w tym samym pokoju — jeśli pies spojrzy spokojnie, nagródź",
          "Delikatnie dotknij pasami karku i pozwól im opaść",
          "Przerzuć pasy luźno przez kark i nagródź, gdy nos zostaje w środku"
        ],
        "note": "Najpierw dźwięk, potem dotyk, zapinanie na końcu. Jeśli sam dźwięk klamry napina psa, zostań przy nim przez kilka dni.",
        "criterion": "Pies zostaje z nosem w kagańcu, gdy pasy dotykają karku."
      },
      "en": {
        "title": "",
        "instruction": "Make friends with the buckle sound and the feel of the straps: touch the neck and drape them loosely, without fastening.",
        "setup": [
          "The dog's nose already in the muzzle",
          "Straps extended to their longest, loosest setting",
          "The buckle in your hand"
        ],
        "reps": [
          "Click the buckle a few times across the room — if the dog notices and stays calm, reward",
          "Touch the straps to the neck and let them fall away",
          "Drape the straps loosely over the neck and reward a dog whose nose stays inside"
        ],
        "note": "Sound first, then touch, fastening last. If the buckle sound alone makes the dog tighten, stay with the sound for a few days.",
        "criterion": "The dog keeps their nose in the muzzle while the straps touch the neck."
      }
    },
    {
      "ordinal": 8,
      "motion": "muzzleWear",
      "pl": {
        "title": "",
        "instruction": "Zepnij na sekundę i od razu odpinij; nagroda idzie od razu po odpięciu.",
        "setup": [
          "Pasy dosunięte na miarę: pies dyszy, pije i przyjmuje nagrody przez tył koszyka",
          "Smakołyki w zasięgu ręki"
        ],
        "reps": [
          "Poczekaj na nos w kagańcu",
          "Zepnij, policz do jednego i odpinij",
          "Oznacz i nagródź"
        ],
        "note": "Odepnij sam, zanim pies zacznie się uwalniać — inaczej dowie się, że klamra to początek szarpania. Jeśli wyjmuje nos przy samym dotyku sprzączki, wróć do kroku siódmego.",
        "criterion": "Pies zostaje spokojnie przez sekundę w zapiętym kagańcu."
      },
      "en": {
        "title": "",
        "instruction": "Fasten for one second and undo it right away; the reward follows immediately after the undo.",
        "setup": [
          "Straps adjusted so the dog pants, drinks and takes rewards through the back",
          "Treats within reach"
        ],
        "reps": [
          "Wait for the nose to go in",
          "Fasten, count one and undo",
          "Mark and reward"
        ],
        "note": "Undo it yourself before the dog starts escaping — otherwise they learn the buckle is the beginning of a fight. If the nose comes out at the touch of the clip, go back to step seven.",
        "criterion": "The dog stays calm for one second in the fastened muzzle."
      }
    },
    {
      "ordinal": 9,
      "motion": "muzzleWear",
      "pl": {
        "title": "",
        "instruction": "Zostaw zapięty kaganiec na trzy sekundy i odejmij go, zanim pies sam zacznie się uwalniać.",
        "setup": [
          "Kaganiec zapięty na miarę",
          "Ty sam spokojnie przy psie, niczego nie pilnujesz wzrokiem"
        ],
        "reps": [
          "Poczekaj na nos w kagańcu",
          "Zepnij i policz do trzech",
          "Odpinij, oznacz i nagródź"
        ],
        "note": "Zdejmij kaganiec, zanim pies sam zacznie go zrzucać. Trzy sekundy to dziś całe ćwiczenie.",
        "criterion": "Pies zostaje spokojnie przez trzy sekundy w zapiętym kagańcu."
      },
      "en": {
        "title": "",
        "instruction": "Leave the muzzle fastened for three seconds and take it off before the dog starts getting out of it.",
        "setup": [
          "The muzzle fastened to fit",
          "You standing calmly with the dog, not hovering"
        ],
        "reps": [
          "Wait for the nose to go in",
          "Fasten and count to three",
          "Undo, mark and reward"
        ],
        "note": "Remove the muzzle before the dog starts shrugging it off. Three seconds is the whole exercise today.",
        "criterion": "The dog stays calm for three seconds in the fastened muzzle."
      }
    },
    {
      "ordinal": 10,
      "motion": "muzzleWalk",
      "pl": {
        "title": "",
        "instruction": "Zrób dwa spokojne kroki razem z psem w zapiętym kagańcu, potem zatrzymaj się i odpiń.",
        "setup": [
          "Trzy sekundy w zapiętym kagańcu już wychodzą pewnie",
          "Smakołyki w ręce, nagroda po odpięciu"
        ],
        "reps": [
          "Zepnij kaganiec przy psu",
          "Odejdź dwa kroki — pies powinien ruszyć z Tobą",
          "Zatrzymaj się, odpinij i nagródź hojnie"
        ],
        "note": "Zawsze cofasz się od psa, nigdy nie szarpiesz go kagańcem do siebie. Dwa kroki to dziś koniec: długie noszenie kagańca to osobna sprawa, nie to ćwiczenie.",
        "criterion": "Pies robi dwa spokojne kroki w zapiętym kagańcu."
      },
      "en": {
        "title": "",
        "instruction": "Take two calm steps together with the dog wearing the fastened muzzle, then stop and undo it.",
        "setup": [
          "Three fastened seconds already go confidently",
          "Treats in hand, given after the undo"
        ],
        "reps": [
          "Fasten the muzzle with the dog in place",
          "Step away two paces — the dog should come with you",
          "Stop, undo and reward generously"
        ],
        "note": "You always move away from the dog, never haul them toward you with the muzzle. Two steps is the end of today: long wear is a separate matter, not this exercise.",
        "criterion": "The dog takes two calm steps in the fastened muzzle."
      }
    }
  ]
}
```

### Resources/Content/mistakes/muzzle.json

```json
[
  {
    "pl": {
      "symptom": "Pies nie chce włożyć nosa do kagańca",
      "why": "Najczęściej dlatego, że nagroda przestała być warta zbliżania się do czegoś nowego na pysku — albo dlatego, że kaganiec pojawił się zbyt blisko i za szybko.",
      "fix": "Zejdij niżej: kaganiec na podłodze, smakołyki coraz bliżej otworu, bez żadnego zapinania. Jeśli pies ma problem z sięgnięciem do podłogi, przywiąż kaganiec do nogi krzesła. Gdy i teraz się nie udaje, skonsultuj się z lekarzem weterynarii — może za tym stać ból pyska."
    },
    "en": {
      "symptom": "The dog won't put their nose in the muzzle",
      "why": "Most often because the reward stopped being worth bringing a new thing near the muzzle — or because the muzzle appeared too close and too fast.",
      "fix": "Go lower: muzzle on the floor, treats closer and closer to the opening, no fastening at all. If reaching the floor is hard for the dog, secure the muzzle to a chair leg. If that still fails, talk to your veterinarian — mouth pain may be behind it."
    }
  },
  {
    "pl": {
      "symptom": "Pies wkłada nos tylko wtedy, gdy widzi smarowidło",
      "why": "Prawdopodobnie nagroda zbyt długo była w tym samym miejscu, którego pies miał sięgnąć, więc patrzył na jedzenie, a nie decydował o wkładaniu nosa.",
      "fix": "Pokaż pusty kaganiec i poczekaj; nagrodę podaj przez tylny otwór dopiero po wkłożeniu nosa. Jeśli to nie wystarcza, zrób jedną krótką serię z czymś w środku i spróbuj ponownie."
    },
    "en": {
      "symptom": "The dog only inserts their nose when they can see the paste",
      "why": "Likely because the reward sat for too long in the very place the dog had to reach, so they watched the food instead of choosing to insert.",
      "fix": "Show an empty muzzle and wait; only deliver the reward through the rear gap after the nose is in. If that is not enough, do one short run with something inside and try again."
    }
  },
  {
    "pl": {
      "symptom": "Pies szarpie pasy albo zrzuca kaganiec przy zapinaniu",
      "why": "Najczęściej etap rósł szybciej, niż pies zdążył oswoić dźwięk klamry i samo dotykanie karku.",
      "fix": "Wróć do samego dźwięku klamry i luźnego przerzucania pasów, bez zapięcia, i zostań tam do spokojnych prób. Jeśli pies regularnie nie przyjmuje nawet sekundy zapiętego kagańca, poproś o pomoc certyfikowanego behawiorystę — to znak, że sytuacja jest ponad samodzielny trening."
    },
    "en": {
      "symptom": "The dog pulls at the straps or shrugs the muzzle off when it is fastened",
      "why": "Usually the step grew faster than the dog got used to the buckle sound and the feel of the neck touch.",
      "fix": "Go back to the buckle sound and loose strap draping alone, with no fastening, and stay there until attempts are calm. If the dog repeatedly will not accept even one second fastened, ask a certified behaviour professional for help — that is a sign this is beyond solo training."
    }
  },
  {
    "pl": {
      "symptom": "Pies ociera pysk o podłogę albo łapie go łapą po założeniu kagańca",
      "why": "Bywa to zwykłe uczucie czegoś nowego na pysku — ale może też znaczyć, że rozmiar, kształt albo materiał kagańca nie pasują do tego psa.",
      "fix": "Zajmij psa czymś innym, potem spokojnie zdejmij kaganiec i wróć do etapu, w którym był pewny. Jeśli skóra pod kagańcem jest zaczerwieniona albo pies nie może przez niego jeść i pić, nie kontynuuj: skonsultuj dobór kagańca z lekarzem weterynarii."
    },
    "en": {
      "symptom": "The dog rubs their muzzle on the floor or grabs at it after the muzzle goes on",
      "why": "Sometimes it is just the feel of something new on the muzzle — but it may also mean the size, shape or material does not suit this dog.",
      "fix": "Engage the dog with something else, then remove the muzzle calmly and return to the rung where they were confident. If the skin under it is reddened, or the dog cannot eat and drink through it, stop and have the muzzle fit checked by your veterinarian."
    }
  }
]
```

### Resources/Content/exercises/chin-rest.json

```json
{
  "id": "chin-rest",
  "category": "foundation",
  "sortOrder": 16,
  "pose": "sit",
  "requires": [],
  "gear": ["treats"],
  "names": {
    "pl": {
      "name": "oparcie brody",
      "description": "Pies sam kładzie brodę na Twojej płaskiej, otwartej dłoni i zostaje tak przez krótką chwilę. To spokojny początek patrzenia w pysk, czyszczenia uszu i pielęgnacji — bez trzymania głowy."
    },
    "en": {
      "name": "chin rest",
      "description": "The dog lays their chin on your flat, open palm themselves and rests there for a moment. It is a calm start to looking in the mouth, cleaning ears and grooming — without holding the head."
    }
  },
  "tagline": {
    "pl": "Pysk, który daje się obejrzeć",
    "en": "A mouth you can look at"
  },
  "safety": {
    "pl": "Oparcie jest dobrowolne: podniesienie brody kończy kontakt od razu i nie ma za to konsekwencji. Nie trzymaj głowy, nie zamykaj pyska i nie dokładaj żadnego oglądania ani dotyku w tym ćwiczeniu — sama broda na dłoni nie jest zgodą na badanie. Zesztywnienie albo bezruch nie są sukcesem: to znak, żeby skończyć i wrócić do wcześniejszego etapu. Krew w ślinie, ślinienie, zaczerwienione dziąsła, opuchlizna na pysku, łapanie pyska łapą albo ruszające się zęby to najpierw lekarz weterynarii. Warczenie, kłapnięcie zębami albo historia pogryzienia wymagają certyfikowanego behawiorysty, a nie mocniejszego trzymania.",
    "en": "The rest is voluntary: lifting the chin ends the contact immediately, and there is no consequence for doing so. Do not hold the head, close the mouth or add any inspection or touch inside this exercise — a chin on the palm by itself is not consent to an examination. Stiffening or standing still is not success: it is a signal to stop and go back a step. Blood in the saliva, drooling, red gums, swelling on the muzzle, pawing at the mouth or loose teeth start with your veterinarian. Growling, a teeth-snap or a bite history needs a certified behaviour professional, not a firmer hold."
  },
  "steps": [
    {
      "ordinal": 1,
      "motion": "chinRest",
      "pl": {
        "title": "",
        "instruction": "Prowadź smakołyk tak nisko, że jedyną wygodną drogą do niego jest oparcie brody na Twojej dłoni.",
        "setup": ["Cichy pokój, pies siedzi swobodnie", "Twoja dłoń płasko, wnętrzem do góry, tuż poniżej poziomu brody", "Smakołyk w drugiej ręce, na wysokości nosa"],
        "reps": ["Trzymaj dłoń nieruchomo i nisko", "Opuść smakołyk tak, by pies musiał oprzeć brodę, żeby go dosięgnąć", "Gdy broda spocznie na dłoni — oznacz i nagródź"],
        "note": "Nigdy nie podnoś dłoni do brody psa i nie kładź jej na nim. Jeśli pies nie sięga, obniż nieco dłoń albo wybierz bardziej kuszący smakołyk.",
        "criterion": "Broda na chwilę opada na Twoją otwartą dłoń."
      },
      "en": {
        "title": "",
        "instruction": "Lower the treat so the only comfortable way to reach it is to rest the chin on your hand.",
        "setup": ["A quiet room, the dog sitting freely", "Your hand flat, palm up, just below chin level", "A treat in your other hand, at nose height"],
        "reps": ["Keep your hand still and low", "Lower the treat until the dog has to rest their chin to reach it", "When the chin settles on your palm — mark and reward"],
        "note": "Never lift your hand to the dog's chin or lay it on them. If the dog won't reach, drop your hand a little or pick a more tempting treat.",
        "criterion": "The chin drops onto your open palm for a moment."
      }
    },
    {
      "ordinal": 2,
      "motion": "chinRest",
      "pl": {
        "title": "",
        "instruction": "Powtórz ten sam ruch prowadzący, tyle że bez smakołyku w dłoni; nagroda przychodzi z drugiej ręki.",
        "setup": ["Dłoń nieruchomo pod brodą", "Druga ręka z jedzeniem przy biodrze"],
        "reps": ["Wykonaj ten sam ruch, bez jedzenia w dłoni pod brodą", "Oznacz moment, w którym broda opada", "Nagradzaj z drugiej ręki"],
        "note": "Jeśli pies zaczyna śledzić rękę z jedzeniem, trzymaj ją bez ruchu przy biodrze i wróć na chwilę do kroku pierwszego.",
        "criterion": "Broda opada na dłoń po pustym geście."
      },
      "en": {
        "title": "",
        "instruction": "Repeat the same guiding motion without the treat in that hand; the reward comes from the other hand.",
        "setup": ["Your hand still under the chin line", "The food hand resting at your hip"],
        "reps": ["Make the same movement with no food in the hand under the chin", "Mark the moment the chin drops", "Reward from your other hand"],
        "note": "If the dog starts tracking the food hand, hold it dead still at your hip and return briefly to rung one.",
        "criterion": "The chin drops onto the palm to an empty gesture."
      }
    },
    {
      "ordinal": 3,
      "motion": "chinRest",
      "pl": {
        "title": "",
        "instruction": "Tylko podaj dłoń: bez ruchu prowadzącego drugą ręką, bez zachęcania głosem.",
        "setup": ["Pies siedzi tam, gdzie zawsze", "Twoja dłoń płasko i nieruchomo"],
        "reps": ["Podaj dłoń i czekaj", "Oznacz sam kontakt brody z dłonią", "Nagradzaj z kieszeni lub z drugiej ręki"],
        "note": "Poczekaj naprawdę: pies musi mieć czas na decyzję. Jeśli w ogóle nie reaguje, wróć na jeden dzień do ruchu z jedzeniem.",
        "criterion": "Pies sam kładzie brodę na podanej dłoni."
      },
      "en": {
        "title": "",
        "instruction": "Just present the hand: no guiding movement from the other arm, no encouraging voice.",
        "setup": ["The dog sitting where they always sit", "Your hand flat and still"],
        "reps": ["Present the hand and wait", "Mark the contact of chin on palm", "Reward from a pocket or your other hand"],
        "note": "Wait for real: the dog needs time to decide. If nothing happens at all, go back to the food-guided movement for a day.",
        "criterion": "The dog lays their chin on the presented hand by themselves."
      }
    },
    {
      "ordinal": 4,
      "motion": "chinRest",
      "pl": {
        "title": "",
        "instruction": "Policz w głowie do jednego, zanim oznaczysz oparcie brody.",
        "setup": ["Dłoń pod brodą, nieruchomo", "Reszta bez zmian"],
        "reps": ["Podaj dłoń i poczekaj na oparcie", "Policz spokojnie do jednego", "Oznacz i nagródź"],
        "note": "Sekunda to dziś całe ćwiczenie. Jeśli pies podnosi brodę, oznacz wcześniej i skróć oczekiwanie.",
        "criterion": "Broda zostaje na dłoni przez sekundę."
      },
      "en": {
        "title": "",
        "instruction": "Count one in your head before you mark the chin rest.",
        "setup": ["Your hand under the chin, still", "Everything else unchanged"],
        "reps": ["Present the hand and wait for the chin to settle", "Calmly count one", "Mark and reward"],
        "note": "One second is the whole exercise today. If the chin lifts, mark earlier and shorten the wait.",
        "criterion": "The chin stays on the palm for one second."
      }
    },
    {
      "ordinal": 5,
      "motion": "chinRest",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Powiedz «broda», odczekaj sekundę i podaj dłoń; nagradzaj sekundę oparcia.",
        "setup": ["Pies w tym samym miejscu co zwykle", "Dłoń na początku schowana"],
        "reps": ["Powiedz «broda» — raz", "Odczekaj sekundę i podaj płaską dłoń", "Oznacz sekundę oparcia i nagródź"],
        "note": "Hasło pada przed gestem i tylko raz. Jeśli pies nie zareaguje, podaj dłoń i wróć do kroku czwartego.",
        "criterion": "Hasło «broda» i podana dłoń dają sekundę oparcia."
      },
      "en": {
        "title": "",
        "instruction": "Say \"chin\", wait a second, then present your hand; reward one second of rest.",
        "setup": ["The dog in the usual place", "Your hand starts out of sight"],
        "reps": ["Say \"chin\" — once", "Wait a second and present the flat hand", "Mark one second of rest and reward"],
        "note": "The cue comes before the gesture and only once. If the dog doesn't respond, present the hand and go back to rung four.",
        "criterion": "The cue \"chin\" plus the presented hand produces one second of rest."
      }
    },
    {
      "ordinal": 6,
      "motion": "chinRest",
      "sound": true,
      "pl": {
        "title": "",
        "instruction": "Na hasło i podaną dłoń prosz o dwie sekundy oparcia; nagroda od razu po.",
        "setup": ["Kącik pokoju, w którym pies jest najpewniejszy", "Sukałka w zasięgu ręki"],
        "reps": ["Powiedz «broda» i podaj dłoń", "Policz do dwóch", "Oznacz i nagródź hojnie"],
        "note": "To ostatni szczebel w tym ćwiczeniu — nie dokładaj oglądania zębów ani dotykania pyska. Pielęgnacja ma swoje osobne, niepunktowane miejsce w aplikacji.",
        "criterion": "Hasło i podana dłoń dają dwie sekundy spokojnego oparcia."
      },
      "en": {
        "title": "",
        "instruction": "On the cue and the presented hand, ask for two seconds of rest; the reward follows at once.",
        "setup": ["The corner of the room where the dog is most confident", "Treats within reach"],
        "reps": ["Say \"chin\" and present the hand", "Count to two", "Mark and reward generously"],
        "note": "This is the last rung in this exercise — do not add looking in the teeth or touching the mouth. Care routines have their own unscored place in the app.",
        "criterion": "The cue and the presented hand produce two calm seconds of rest."
      }
    }
  ]
}
```

### Resources/Content/mistakes/chin-rest.json

```json
[
  {
    "pl": {
      "symptom": "Pies podnosi głowę i odchodzi, zamiast oprzeć brodę",
      "why": "Zwykle dłoń jest za wysoko albo za blisko oczu, więc pies musi się nabierać na niewygodną pozycję.",
      "fix": "Obniż dłoń tak, by była tuż poniżej linii brody, i skróć serię. Odejście jest informacją o pozycji, a nie nieposłuszeństwem."
    },
    "en": {
      "symptom": "The dog lifts their head and leaves instead of resting the chin",
      "why": "Usually the hand is too high or too near the eyes, so the dog would have to strain into an uncomfortable position.",
      "fix": "Lower the hand to just below the chin line and shorten the run. Leaving is information about the position, not disobedience."
    }
  },
  {
    "pl": {
      "symptom": "Pies opiera brodę tylko wtedy, gdy widzi smakołyk w dłoni",
      "why": "Prawdopodobnie nagroda zbyt długo lądowała w tej samej dłoni, która była celem.",
      "fix": "Powtórz ruch bez jedzenia w dłoni pod brodą i nagradzaj z drugiej ręki albo z kieszeni."
    },
    "en": {
      "symptom": "The dog only rests their chin when they can see a treat in the hand",
      "why": "Likely because the reward kept landing in the same hand that is the target.",
      "fix": "Make the movement with no food in the hand under the chin and pay from the other hand or a pocket."
    }
  },
  {
    "pl": {
      "symptom": "Pies sztywnieje i zostaje z brodą na dłoni, ale się nie rusza",
      "why": "Najczęściej etap rósł szybciej, niż pies zdążył się z nim oswoić — bezruch bywa zamieraniem, nie spokojem.",
      "fix": "Zdejmij dłoń i skończ serię; następnym razem poproś o krócej i mniej. Jeśli sztywnienie powtarza się przy każdym dotyku pyska, skonsultuj to z lekarzem weterynarii, a potem z certyfikowanym behawiorystą."
    },
    "en": {
      "symptom": "The dog goes stiff and holds the chin on the hand without moving",
      "why": "Usually the step grew faster than the dog settled with it — stillness can be freezing rather than calm.",
      "fix": "Take the hand away and end the run; next time ask for less, for shorter. If stiffening repeats with any touch of the muzzle, take it to your veterinarian and then to a certified behaviour professional."
    }
  },
  {
    "pl": {
      "symptom": "Pies wyrywa się, gdy tylko zbliżam dłoń do pyska",
      "why": "Może za tym stać ból pyska albo zębów, a może wcześniejsze doświadczenie, w którym dotyk oznaczał przymus.",
      "fix": "Zatrzymaj się na kroku, w którym pies jest pewny, i nie dokładaj oglądania. Krew w ślinie, ślinienie, czerwone dziąsła, opuchlizna albo ruszające się zęby to sprawa lekarza weterynarii; warczenie z historią pogryzienia to sprawa certyfikowanego behawiorysty."
    },
    "en": {
      "symptom": "The dog flinches the moment my hand comes near the muzzle",
      "why": "Mouth or tooth pain may be behind it, or an earlier experience where touch meant being forced.",
      "fix": "Stay at the rung where the dog is confident and add no inspection at all. Blood in the saliva, drooling, red gums, swelling or loose teeth belong to your veterinarian; growling with a bite history belongs to a certified behaviour professional."
    }
  }
]
```
