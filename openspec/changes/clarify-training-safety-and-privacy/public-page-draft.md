# Non-published identity and safety-scope draft (task 4.2, held pending)

**Status: internal draft only. Not deployed, not published, not applied to
`site/index.html`.** The public file remains byte-identical to its recorded
before hash (`d18ec3535bda68d25d5eac55f195770de7984644a84b4a8c48321ab48f64c564`)
because PF-1–PF-8 in `privacy-facts.md` are unresolved. Writing this file is not
completion of R-6 or R-7 and is not permission to publish.

## 1. Confirmed facts this draft may use

| Fact | Source of confirmation |
| --- | --- |
| Publisher identity: `ChattyTech Solutions - Mateusz Krupa` | Owner-confirmed (privacy-facts.md §Confirmed) |
| Form: Swiss sole proprietorship (Einzelfirma) | Owner-confirmed |
| Public contact: `info@chatty-pal.com` | Owner-approved for app support and privacy |
| Canonical page: `https://pettrainer.chatty-pal.com/` | Owner-supplied |
| App stores training data locally, no account, no first-party analytics/ads/tracking, no automatic history upload | Verified in the shipped implementation |
| Static bilingual HTML page; no scripts, forms, cookies, analytics or remote assets; the visitor opens mail/links themselves | Verified in `site/index.html` |

## 2. Draft page sections (bilingual, only confirmed content)

### Safety scope — separate from privacy (labelled as such)

- PL: **Zakres i granice.** Materiały w aplikacji pettrainer oraz na tej stronie
  mają charakter edukacyjny dla opiekuna. Nie stawiają diagnozy, nie są poradą
  weterynaryjną ani leczeniem i nie zastępują indywidualnej oceny przez lekarza
  weterynarii lub wykwalifikowanego behawiorystę. Nagła zmiana zachowania, ból,
  silny strach, rany lub pogryzienie wymagają profesjonalnej pomocy — koniecznej
  lub pilnej opieki nie należy odkładać na później. Trening w aplikacji nie jest
  sposobem na opóźnienie koniecznego leczenia.
- EN: **Scope and limits.** The materials in pettrainer and on this page are
  educational for owners. They do not diagnose, are not veterinary advice or
  treatment, and do not replace an individual assessment by a veterinarian or a
  qualified behaviour professional. A sudden behaviour change, pain, intense
  fear, wounds or a bite require professional help — necessary or urgent care
  should not be postponed. Training in the app is not a way to delay treatment
  that is needed.
- Deliberately excluded: any wording that could read as a liability waiver, a
  professional endorsement, a veterinary recommendation of this app, or a
  clinical protocol.

### Publisher identity (updates the short name currently on the page)

- PL: Wydawcą pettrainer jest **ChattyTech Solutions - Mateusz Krupa** (jednoosobowa
  działalność zarejestrowana w Szwajcarii). W sprawach aplikacji i prywatności
  napisz na `info@chatty-pal.com`.
- EN: pettrainer is published by **ChattyTech Solutions - Mateusz Krupa** (a
  sole proprietorship registered in Switzerland). For app and privacy questions,
  write to `info@chatty-pal.com`.
- Not asserted here: address, registration identifiers, phone, or any particular
  that PF-1 has not confirmed.

## 3. Blocking inputs — nothing may be invented for these

| ID | Missing input | Effect on this draft |
| --- | --- | --- |
| PF-1 | Controller contact particulars (address etc.) and permission to publish them | Identity block stays incomplete; no address line may be added |
| PF-2 | Hosting provider/contracting entity, processor roles, hosting/backup/support-access countries | No recipient, country or transfer statement may be written |
| PF-3 | Which website request/security/error logs exist, who keeps them, actual retention/rotation/deletion including backups | No log-retention statement may be written |
| PF-4 | Email provider, storage/backup/access countries, recipient/subprocessor categories | No mail-processing disclosure may be written |
| PF-5 | Actual support-mail retention/review/deletion practice and any claims/legal-duty criteria | Retention stays unspecified, not "as needed" |
| PF-6 | Verified cross-border disclosures and adequate-protection/safeguard basis | No transfer safeguard may be asserted |
| PF-7 | Owner/counsel disposition on Swiss/EU applicability, controller particulars, representative duty | FADP/GDPR rights wording stays unwritten |
| PF-8 | Approval of final bilingual text **and** separate deployment permission | Nothing here may go live |

Draft transparency wording will be prepared against the official guidance listed
in `privacy-facts.md` **after** PF-1–PF-7 are answered; a technical review cannot
certify legal compliance, and this draft claims no such thing.

## 4. What is preserved when the facts arrive

Existing `#privacy-pl`, `#privacy-en` and `#support` anchors and the
`info@chatty-pal.com` links; the Delete App versus Offload App distinction and the
Apple backup/diagnostic qualification; the static, no-tracking, no-script,
no-form, no-cookie, no-analytics, no-remote-asset character of the page; the
separation of local app records, voluntary email support, website requests and
Apple-operated services. No log reset, mailbox deletion or app-data change may be
performed to make reality match drafted promises.
