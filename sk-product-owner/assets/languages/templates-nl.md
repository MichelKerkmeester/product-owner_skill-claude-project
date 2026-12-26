---
title: "Product Owner Language Templates - Dutch"
description: "Dutch headings, labels and one finished example per Product Owner artifact kind, used only when the output language is Dutch."
contextType: general
importance_tier: normal
trigger_phrases:
  - "dutch product owner templates"
  - "dutch task labels"
  - "dutch story example"
version: 1.0.0.0
---

# Product Owner Language Templates - Dutch

Dutch headings, labels and examples for every Product Owner artifact.

- **Loading Condition:** CONDITIONAL, beside the mode's own template, only when the output language is Dutch
- **Purpose:** Gives a new artifact its headings and labels in that language
- **Scope:** Tasks, feedback tickets, briefings, bug reports, Stories, Epics and Docs

---

## 1. OVERVIEW

### Purpose

Gives every Product Owner artifact its Dutch headings and labels, with one short finished example per kind in place of the English example.

### Usage

- Use this file only when the Output Language rule in `ROUTER.md` Section 2 settled on Dutch. A request without that language never opens it
- The English template of the kind loads first and keeps its rules, section order, dividers, spacers and markers. Take its headings and labels from Section 2 below
- A heading or label the list does not have is translated in the same plain style
- Titles are in Dutch and in sentence case, apart from the parts that stay English
- These stay English: the line `_Mark as done, if the criteria are met_`, team codes, app names, audience lines such as `**PARTNER**`, the title leads `Briefing` and `Epic`, `TBD...`, product names, component and layer names, code and identifiers
- A refinement keeps the headings of its source. An interface text the source gives travels word for word
- The Dutch Human Voice card holds the voice rules. A Flow board takes its labels from this language too and has no written template here

---

## 2. LABELS

### Every kind

| English | Dutch |
| --- | --- |
| About | Over |
| Requirements | Eisen |
| References | Referenties |
| Flows | Flows |
| Page | Pagina |
| Components | Componenten |
| Design | Ontwerp |
| Checklist | Checklist |
| Given | Gegeven |
| When | Als |
| Then | Dan |
| And | En |
| Not provided | Niet opgegeven |

### Task and feedback ticket

| English | Dutch |
| --- | --- |
| Open questions | Open vragen |
| Epic | Epic |
| Story | Story |
| Parent task | Hoofdtaak |
| Related tasks | Gerelateerde taken |
| Related tickets | Gerelateerde tickets |
| User Story | User story |
| {State} State | Staat: {staat} |
| Feedback | Feedback |
| What happened? | Wat gebeurde er? |
| Code | Code |
| Recording | Opname |
| Feedback from Round #{Round} of product review on {Feature} ({App}). | Feedback uit ronde #{ronde} van de productreview van {functie} ({App}). |
| This feedback is release blocking. | Deze feedback blokkeert de release. |
| This feedback is not release blocking. | Deze feedback blokkeert de release niet. |

### Briefing

| English | Dutch |
| --- | --- |
| Problem | Probleem |
| Suggested solution | Voorgestelde oplossing |
| Core need | Kernbehoefte |
| Briefing | Briefing |
| Open Questions | Open vragen |
| Deliverables | Op te leveren |
| Dev Handover | Overdracht aan dev |
| Display | Weergave |
| Validation | Validatie |
| Existing {Records} | Bestaande {records} |
| Notification & Email | Melding en e-mail |
| Visibility | Zichtbaarheid |
| Contrast | Contrast |
| Cleanup | Opschonen |
| Why | Waarom |
| Maintain a changelog in case you change existing components | Houd een changelog bij als je bestaande componenten wijzigt |
| Document UX or product logic the designs don't show | Leg UX- of productlogica vast die de ontwerpen niet laten zien |
| Add Figma Dev annotations to relevant components or flows | Voeg Figma Dev-annotaties toe aan de betrokken componenten of flows |

### Bug report

| English | Dutch |
| --- | --- |
| Field | Veld |
| Value | Waarde |
| Frequency | Frequentie |
| Always | Altijd |
| Sometimes | Soms |
| Rarely | Zelden |
| Severity | Ernst |
| Critical | Kritiek |
| High | Hoog |
| Medium | Gemiddeld |
| Low | Laag |
| Platform | Platform |
| Device | Apparaat |
| OS Version | OS-versie |
| Browser | Browser |
| Browser Version | Browserversie |
| Design review | Designreview |
| link not provided | link niet opgegeven |
| Bug | Bug |
| Observed Behavior | Wat er nu gebeurt |
| Steps to Reproduce | Stappen om te reproduceren |
| Screen Recording | Schermopname |
| Expected Behavior | Wat er moet gebeuren |
| Root cause identified | Oorzaak gevonden |
| Fix implemented | Oplossing doorgevoerd |
| Bug no longer reproducible | Bug niet meer te reproduceren |
| No regressions introduced | Geen nieuwe fouten ontstaan |
| BDD Scenarios | BDD-scenario's |
| Scenario | Scenario |

### Story and Epic

| English | Dutch |
| --- | --- |
| Solution | Oplossing |
| Expected outcomes | Verwachte resultaten |
| Main changes | Belangrijkste wijzigingen |
| Small UI/UX improvements | Kleine UI/UX-verbeteringen |
| User flow | Userflow |
| Lifecycle | Levenscyclus |
| Acceptance criteria | Acceptatiecriteria |
| All acceptance criteria below must be met, or discuss and rescope any that cannot be met. | Aan alle acceptatiecriteria hieronder moet zijn voldaan. Lukt dat bij een criterium niet, bespreek het dan en pas de scope aan. |
| Delivery | Oplevering |
| Estimation | Inschatting |
| Rabbit holes | Valkuilen |
| No-gos | Doen we niet |
| Goal | Doel |
| The following issues rise from that: | Daar komen deze problemen uit voort: |
| Direct user/Barter benefits: | Direct voordeel voor gebruikers en Barter: |
| In order to get there, we will: | Zo komen we daar: |
| Scope | Scope |
| Each child story owns one part of the lifecycle and carries its own detailed requirements and acceptance criteria. | Elke onderliggende story dekt één deel van de levenscyclus en heeft eigen eisen en acceptatiecriteria. |
| Added Later | Later toegevoegd |
| These are release-level outcomes. | Dit zijn resultaten op releaseniveau. |
| Each child story carries the detailed criteria for its own screens and states. | Elke onderliggende story bevat de detailcriteria voor de eigen schermen en staten. |

### Doc

| English | Dutch |
| --- | --- |
| Overview | Overzicht |
| Before you start | Voordat je begint |
| Required context | Wat je nodig hebt |
| Known limitation | Bekende beperking |
| Process | Werkwijze |
| Example | Voorbeeld |
| Examples | Voorbeelden |
| Quality checks | Kwaliteitscontrole |
| Boundaries | Grenzen |
| Boundaries and exceptions | Grenzen en uitzonderingen |
| Related guidance | Verwante uitleg |
| Related references | Verwante referenties |
| Shared vocabulary | Gedeelde termen |
| Index | Index |
| Catalog boundaries | Grenzen van de catalogus |
| Sources | Bronnen |
| Glossary | Begrippenlijst |
| Terms and states | Termen en staten |
| Structure or context | Opbouw of context |
| States and components | Staten en componenten |
| Behavior rules | Gedragsregels |
| Combinations and precedence | Combinaties en voorrang |
| Current state | Huidige situatie |
| Desired outcome | Gewenst resultaat |
| Proposed behavior or design | Voorgesteld gedrag of ontwerp |
| Principles and constraints | Uitgangspunten en randvoorwaarden |
| Options and trade-offs | Opties en afwegingen |
| Recommendation or decision | Advies of besluit |
| Dependencies and risks | Afhankelijkheden en risico's |
| Open decisions | Open besluiten |
| Out of scope | Buiten scope |
| Source basis | Bronnen per status |
| Status | Status |
| Current behavior | Huidig gedrag |
| Approved direction | Goedgekeurde richting |
| Proposal | Voorstel |
| Retired material | Vervallen materiaal |
| Unknown | Onbekend |
| verified for | gecontroleerd voor |

---

## 3. EXAMPLES

Roamstay is an invented company with a booking app for stays, `Guest` and `Host`. Take the shape and the tone from these examples, never the facts.

### Task

````markdown
# FE - Guest - Bewaarde zoekopdrachten v1 - Leeg scherm

## Over

* * *

Een gast zonder bewaarde zoekopdrachten ziet nu een leeg scherm. Dit scherm krijgt een korte uitleg en een knop, zodat de gast meteen een eerste zoekopdracht kan bewaren.

#### **Epic**

* * *

- `Epic - Guest - Bewaarde zoekopdrachten v1`

##   

## Eisen

* * *

**Leeg scherm**

* * *

De gast ziet dit scherm zolang er nog geen zoekopdracht is bewaard.

**Checklist**

- [] De tekst legt uit dat een zoekopdracht de plaats, de datums en de filters onthoudt
- [] De knop opent het zoekscherm
- [] De uitleg verdwijnt zodra de gast een eerste zoekopdracht bewaart

**User story**

- **Gegeven:** een gast die nog geen zoekopdracht heeft bewaard
- **Als:** de gast `Bewaarde zoekopdrachten` opent
- **Dan:** ziet de gast de uitleg en de knop
````

### Feedback ticket

````markdown
# FE - Bewaarde zoekopdrachten - Feedback #2 - Guest: UI/UX

## Over

---

Feedback uit ronde #2 van de productreview van Bewaarde zoekopdrachten (Guest).
Deze feedback blokkeert de release niet.

## Feedback

---

### **Bewaarde zoekopdrachten: lijst**

---

1\. **Ruimte tussen de kaarten**

---

De kaarten staan `4 px` uit elkaar. In Figma is dat `12 px`.

**Checklist**

- [] Zet de ruimte tussen de kaarten op `12 px`
- [] Controleer dezelfde ruimte op tablet

Code
![](https://cdn.example.com/review/saved-searches-built.png)

[Figma](figma-url)
![](https://cdn.example.com/review/saved-searches-figma.png)
````

### Briefing

````markdown
# Briefing - Guest - Bewaarde zoekopdrachten - Meldingen voor nieuwe verblijven

## Over
* * *
#### **Probleem**
* * *
Gasten herhalen dezelfde zoekopdracht omdat ze niet horen dat er nieuwe verblijven zijn. In oktober 2026 deden 1.240 gasten op vijf of meer dagen dezelfde zoekopdracht.

#### **Voorgestelde oplossing**
* * *
Elke bewaarde zoekopdracht krijgt een schakelaar voor meldingen. De gast krijgt per zoekopdracht hooguit één melding per dag.
##   

## Briefing
* * *
*   Begin bij de bestaande kaart `Saved search | Card`
*   De schakelaar komt op de kaart erbij, de rest van de kaart blijft gelijk
*   E-mail valt buiten deze briefing en schuift door naar een latere versie

#### Eisen
* * *
**Weergave**
- [] De kaart laat zien of meldingen aan of uit staan
- [] De schakelaar heeft het label `Nieuwe verblijven`

**Melding en e-mail**
- [] Hooguit één melding per dag per zoekopdracht

**Zichtbaarheid**
- [] De schakelaar is alleen zichtbaar als de gast meldingen van de app toestaat
- [] Zonder toestemming staat er een link naar de instellingen van de telefoon

#### Op te leveren
* * *
- [] De kaart met meldingen aan, meldingen uit en meldingen niet toegestaan
##   

## Overdracht aan dev
* * *
*   Houd een changelog bij als je bestaande componenten wijzigt
*   Leg UX- of productlogica vast die de ontwerpen niet laten zien
*   Voeg Figma Dev-annotaties toe aan de betrokken componenten of flows
````

### Bug report

````markdown
# FE - Guest - Bewaarde zoekopdrachten - Datums verdwijnen

## Over

---

Een bewaarde zoekopdracht verliest de datums na een herstart van de app. De gast moet ze opnieuw kiezen.

| Veld       | Waarde    |
| ---------- | --------- |
| Frequentie | Altijd    |
| Ernst      | Hoog      |
| Platform   | iOS       |
| Apparaat   | iPhone 17 |
| OS-versie  | 26.1      |

---

### Bug

---

**1. Wat er nu gebeurt**

---

Het datumveld is leeg. De plaats en de filters staan er nog wel.

Stappen om te reproduceren:
1. Bewaar een zoekopdracht van 12 tot 15 maart
2. Sluit de app en open die opnieuw
3. Open de bewaarde zoekopdracht
4. Kijk naar het datumveld

---

**2. Wat er moet gebeuren**

---

Het datumveld toont weer 12 tot 15 maart, net als bij het bewaren.

Checklist
- [] Oorzaak gevonden
- [] Oplossing doorgevoerd
- [] Bug niet meer te reproduceren
- [] Geen nieuwe fouten ontstaan
````

### Story

````markdown
# Guest - Zoeken - Een zoekopdracht bewaren

* * *
## Probleem
* * *
Gasten zoeken vaak op meerdere dagen naar hetzelfde verblijf. De app onthoudt die zoekopdracht niet, dus vullen ze de plaats, de datums en de filters steeds opnieuw in. Een deel van de gasten stopt voordat er een boeking is. Roamstay loopt die boekingen mis.
* * *
##   

## Oplossing
* * *
De gast bewaart een zoekopdracht met één tik vanuit de resultaten. De plaats, de datums en de filters blijven bij elkaar, zodat de gast later verdergaat waar het zoeken stopte.

**Verwachte resultaten**
* * *
*   Gasten vinden een eerdere zoekopdracht terug zonder te typen
*   Meer gasten komen terug op een zoekopdracht die ze al begonnen waren
* * *
##   

## Acceptatiecriteria
* * *
Aan alle acceptatiecriteria hieronder moet zijn voldaan. Lukt dat bij een criterium niet, bespreek het dan en pas de scope aan.

1 ) **Een bewaarde zoekopdracht komt compleet terug**
* * *
*   **Gegeven** een gast die een zoekopdracht voor Porto met twee filters heeft bewaard
*   **Als** de gast die zoekopdracht een dag later opent
*   **Dan** toont de app de resultaten voor Porto met dezelfde datums
*   **En** staan beide filters nog aan
* * *
- [] _Mark as done, if the criteria are met_
````

### Epic

````markdown
# Epic - Guest - Bewaarde zoekopdrachten v1

* * *
## Over
* * *
Deze epic maakt van een zoekopdracht iets wat de gast kan bewaren en terugvinden. Het werk is verdeeld over drie story's.

#### Probleem
* * *
Wie op meerdere dagen naar een verblijf zoekt, begint elke keer opnieuw.

**Daar komen deze problemen uit voort:**
*   Gasten vullen steeds dezelfde datums en filters in
*   Gasten missen nieuwe verblijven die bij hun zoekopdracht passen
####   

#### Doel
* * *
Een gast hoeft een zoekopdracht maar één keer te maken.

**Direct voordeel voor gebruikers en Roamstay:**
*   Gasten vinden sneller een verblijf dat past
*   Roamstay ziet meer gasten terugkomen voor een boeking
####   

#### Oplossing
* * *
Zo komen we daar:
*   Gasten hun zoekopdracht laten bewaren en beheren
*   Gasten laten weten wanneer er een nieuw verblijf is
* * *
##   

## Scope
* * *
Elke onderliggende story dekt één deel van de levenscyclus en heeft eigen eisen en acceptatiecriteria.

#### Bewaren en terugvinden
* * *
*   Guest - Zoeken - Een zoekopdracht bewaren
*   Guest - Bewaarde zoekopdrachten - Bewaarde zoekopdrachten beheren

#### Meldingen
* * *
*   Guest - Bewaarde zoekopdrachten - Melding bij nieuwe verblijven
* * *
##   

## Acceptatiecriteria
* * *
Dit zijn resultaten op releaseniveau.
Elke onderliggende story bevat de detailcriteria voor de eigen schermen en staten.

1 ) **Een gast bouwt een zoekopdracht nooit twee keer op**
* * *
*   **Gegeven** een gast die op de telefoon een zoekopdracht heeft bewaard
*   **Als** de gast op een ander apparaat inlogt
*   **Dan** staat dezelfde zoekopdracht daar klaar
*   **En** hoeft de gast geen datums of filters opnieuw in te vullen
* * *
- [] _Mark as done, if the criteria are met_
````

### Doc

````markdown
# Korte gids: de prijs van één nacht wijzigen

* * *
> **Status: huidig gedrag, gecontroleerd voor de app `Host`**
* * *

## Overzicht
* * *

Met deze gids wijzig je de prijs van één nacht zonder je standaardprijs aan te passen. Dat is handig bij een feestdag of een evenement in de buurt.
* * *

##   

## Werkwijze
* * *

### 1. Open de kalender
* * *

Open je verblijf in de app `Host` en tik op **Kalender**. Kies de nacht die je wilt wijzigen.
* * *

### 2. Vul de prijs in
* * *

Vul de nieuwe prijs in en tik op **Opslaan**. De kalender toont de nieuwe prijs bij die nacht.
* * *

###   

### Grenzen
* * *

*   **Bevestigde boekingen:** Een boeking die al bevestigd is, houdt de oude prijs
*   **Weekkorting:** De korting voor een week geldt ook over de nieuwe prijs
````
