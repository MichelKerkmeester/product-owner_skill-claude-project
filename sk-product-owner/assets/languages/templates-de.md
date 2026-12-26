---
title: "Product Owner Language Templates - German"
description: "German headings, labels and one finished example per Product Owner artifact kind, used only when the output language is German."
contextType: general
importance_tier: normal
trigger_phrases:
  - "german product owner templates"
  - "german task labels"
  - "german story example"
version: 1.0.0.0
---

# Product Owner Language Templates - German

German headings, labels and examples for every Product Owner artifact.

- **Loading Condition:** CONDITIONAL, beside the mode's own template, only when the output language is German
- **Purpose:** Gives a new artifact its headings and labels in that language
- **Scope:** Tasks, feedback tickets, briefings, bug reports, Stories, Epics and Docs

---

## 1. OVERVIEW

### Purpose

Gives every Product Owner artifact its German headings and labels, with one short finished example per kind in place of the English example.

### Usage

- Use this file only when the Output Language rule in `ROUTER.md` Section 2 settled on German. A request without that language never opens it
- The English template of the kind loads first and keeps its rules, section order, dividers, spacers and markers. Take its headings and labels from Section 2 below
- A heading or label the list does not have is translated in the same plain style
- Titles are in German and in sentence case, apart from the parts that stay English
- These stay English: the line `_Mark as done, if the criteria are met_`, team codes, app names, audience lines such as `**PARTNER**`, the title leads `Briefing` and `Epic`, `TBD...`, product names, component and layer names, code and identifiers
- A refinement keeps the headings of its source. An interface text the source gives travels word for word
- The German Human Voice card holds the voice rules. A Flow board takes its labels from this language too and has no written template here
- Titles and headings keep German noun capitals and are otherwise in sentence case

---

## 2. LABELS

### Every kind

| English | German |
| --- | --- |
| About | Über |
| Requirements | Anforderungen |
| References | Referenzen |
| Flows | Abläufe |
| Page | Seite |
| Components | Komponenten |
| Design | Design |
| Checklist | Checkliste |
| Given | Angenommen |
| When | Wenn |
| Then | Dann |
| And | Und |
| Not provided | Nicht angegeben |

### Task and feedback ticket

| English | German |
| --- | --- |
| Open questions | Offene Fragen |
| Epic | Epic |
| Story | Story |
| Parent task | Übergeordnete Aufgabe |
| Related tasks | Verwandte Aufgaben |
| Related tickets | Verwandte Tickets |
| User Story | User Story |
| {State} State | Zustand: {Zustand} |
| Feedback | Feedback |
| What happened? | Was ist passiert? |
| Code | Code |
| Recording | Aufnahme |
| Feedback from Round #{Round} of product review on {Feature} ({App}). | Feedback aus Runde #{Runde} des Produktreviews zu {Funktion} ({App}). |
| This feedback is release blocking. | Dieses Feedback blockiert das Release. |
| This feedback is not release blocking. | Dieses Feedback blockiert das Release nicht. |

### Briefing

| English | German |
| --- | --- |
| Problem | Problem |
| Suggested solution | Lösungsvorschlag |
| Core need | Kernbedarf |
| Briefing | Briefing |
| Open Questions | Offene Fragen |
| Deliverables | Ergebnisse |
| Dev Handover | Übergabe an Dev |
| Display | Darstellung |
| Validation | Validierung |
| Existing {Records} | Bestehende {Einträge} |
| Notification & Email | Benachrichtigung und E-Mail |
| Visibility | Sichtbarkeit |
| Contrast | Kontrast |
| Cleanup | Aufräumen |
| Why | Warum |
| Maintain a changelog in case you change existing components | Führe ein Changelog, wenn du bestehende Komponenten änderst |
| Document UX or product logic the designs don't show | Halte UX- oder Produktlogik fest, die die Designs nicht zeigen |
| Add Figma Dev annotations to relevant components or flows | Ergänze Figma-Dev-Annotationen an den betroffenen Komponenten oder Abläufen |

### Bug report

| English | German |
| --- | --- |
| Field | Feld |
| Value | Wert |
| Frequency | Häufigkeit |
| Always | Immer |
| Sometimes | Manchmal |
| Rarely | Selten |
| Severity | Schweregrad |
| Critical | Kritisch |
| High | Hoch |
| Medium | Mittel |
| Low | Niedrig |
| Platform | Plattform |
| Device | Gerät |
| OS Version | OS-Version |
| Browser | Browser |
| Browser Version | Browserversion |
| Design review | Designreview |
| link not provided | Link nicht angegeben |
| Bug | Bug |
| Observed Behavior | Beobachtetes Verhalten |
| Steps to Reproduce | Schritte zum Reproduzieren |
| Screen Recording | Bildschirmaufnahme |
| Expected Behavior | Erwartetes Verhalten |
| Root cause identified | Ursache gefunden |
| Fix implemented | Korrektur umgesetzt |
| Bug no longer reproducible | Bug nicht mehr reproduzierbar |
| No regressions introduced | Keine neuen Fehler entstanden |
| BDD Scenarios | BDD-Szenarien |
| Scenario | Szenario |

### Story and Epic

| English | German |
| --- | --- |
| Solution | Lösung |
| Expected outcomes | Erwartete Ergebnisse |
| Main changes | Wichtigste Änderungen |
| Small UI/UX improvements | Kleine UI/UX-Verbesserungen |
| User flow | Nutzerablauf |
| Lifecycle | Lebenszyklus |
| Acceptance criteria | Akzeptanzkriterien |
| All acceptance criteria below must be met, or discuss and rescope any that cannot be met. | Alle Akzeptanzkriterien unten müssen erfüllt sein. Geht das bei einem Kriterium nicht, besprich es und passe den Umfang an. |
| Delivery | Lieferung |
| Estimation | Schätzung |
| Rabbit holes | Stolperfallen |
| No-gos | Nicht im Umfang |
| Goal | Ziel |
| The following issues rise from that: | Daraus entstehen diese Probleme: |
| Direct user/Barter benefits: | Direkter Nutzen für Nutzer und Barter: |
| In order to get there, we will: | So kommen wir dorthin: |
| Scope | Umfang |
| Each child story owns one part of the lifecycle and carries its own detailed requirements and acceptance criteria. | Jede untergeordnete Story deckt einen Teil des Lebenszyklus ab und hat eigene Anforderungen und Akzeptanzkriterien. |
| Added Later | Später ergänzt |
| These are release-level outcomes. | Das sind Ergebnisse auf Release-Ebene. |
| Each child story carries the detailed criteria for its own screens and states. | Jede untergeordnete Story enthält die Detailkriterien für ihre eigenen Bildschirme und Zustände. |

### Doc

| English | German |
| --- | --- |
| Overview | Überblick |
| Before you start | Bevor du anfängst |
| Required context | Was du brauchst |
| Known limitation | Bekannte Einschränkung |
| Process | Ablauf |
| Example | Beispiel |
| Examples | Beispiele |
| Quality checks | Qualitätsprüfung |
| Boundaries | Grenzen |
| Boundaries and exceptions | Grenzen und Ausnahmen |
| Related guidance | Weitere Anleitungen |
| Related references | Weitere Referenzen |
| Shared vocabulary | Gemeinsame Begriffe |
| Index | Index |
| Catalog boundaries | Grenzen des Katalogs |
| Sources | Quellen |
| Glossary | Glossar |
| Terms and states | Begriffe und Zustände |
| Structure or context | Aufbau oder Kontext |
| States and components | Zustände und Komponenten |
| Behavior rules | Verhaltensregeln |
| Combinations and precedence | Kombinationen und Vorrang |
| Current state | Aktueller Stand |
| Desired outcome | Gewünschtes Ergebnis |
| Proposed behavior or design | Vorgeschlagenes Verhalten oder Design |
| Principles and constraints | Grundsätze und Vorgaben |
| Options and trade-offs | Optionen und Abwägungen |
| Recommendation or decision | Empfehlung oder Entscheidung |
| Dependencies and risks | Abhängigkeiten und Risiken |
| Open decisions | Offene Entscheidungen |
| Out of scope | Nicht im Umfang |
| Source basis | Quellenlage |
| Status | Status |
| Current behavior | Aktuelles Verhalten |
| Approved direction | Freigegebene Richtung |
| Proposal | Vorschlag |
| Retired material | Veraltetes Material |
| Unknown | Unbekannt |
| verified for | geprüft für |

---

## 3. EXAMPLES

Roamstay is an invented company with a booking app for stays, `Guest` and `Host`. Take the shape and the tone from these examples, never the facts.

### Task

````markdown
# FE - Guest - Gespeicherte Suchen v1 - Leerer Zustand

## Über

* * *

Gäste ohne gespeicherte Suche sehen heute einen leeren Bildschirm. Künftig stehen dort eine kurze Erklärung und ein Button, damit sie gleich eine erste Suche speichern können.

#### **Epic**

* * *

- `Epic - Guest - Gespeicherte Suchen v1`

##   

## Anforderungen

* * *

**Leerer Zustand**

* * *

Der Bildschirm zeigt diesen Zustand, solange keine Suche gespeichert ist.

**Checkliste**

- [] Der Text erklärt, dass eine Suche Ort, Daten und Filter behält
- [] Der Button öffnet die Suche
- [] Die Erklärung verschwindet, sobald die erste Suche gespeichert ist

**User Story**

- **Angenommen:** ein Gast hat noch keine Suche gespeichert
- **Wenn:** der Gast `Gespeicherte Suchen` öffnet
- **Dann:** sieht der Gast die Erklärung und den Button
````

### Feedback ticket

````markdown
# FE - Gespeicherte Suchen - Feedback #2 - Guest: UI/UX

## Über

---

Feedback aus Runde #2 des Produktreviews zu Gespeicherte Suchen (Guest).
Dieses Feedback blockiert das Release nicht.

## Feedback

---

### **Gespeicherte Suchen: Liste**

---

1\. **Abstand zwischen den Karten**

---

Die Karten stehen `4 px` auseinander. In Figma sind es `12 px`.

**Checkliste**

- [] Den Abstand zwischen den Karten auf `12 px` setzen
- [] Denselben Abstand auf dem Tablet prüfen

Code
![](https://cdn.example.com/review/saved-searches-built.png)

[Figma](figma-url)
![](https://cdn.example.com/review/saved-searches-figma.png)
````

### Briefing

````markdown
# Briefing - Guest - Gespeicherte Suchen - Hinweise auf neue Unterkünfte

## Über
* * *
#### **Problem**
* * *
Gäste wiederholen dieselbe Suche, weil sie von neuen Unterkünften nichts erfahren. Im Oktober 2026 haben 1.240 Gäste an fünf oder mehr Tagen dieselbe Suche gestartet.

#### **Lösungsvorschlag**
* * *
Jede gespeicherte Suche bekommt einen Schalter für Hinweise. Pro Suche kommt höchstens eine Nachricht am Tag.
##   

## Briefing
* * *
*   Ausgangspunkt ist die bestehende Karte `Saved search | Card`
*   Der Schalter kommt auf die Karte, der Rest der Karte bleibt gleich
*   E-Mail gehört nicht dazu und folgt in einer späteren Version

#### Anforderungen
* * *
**Darstellung**
- [] Die Karte zeigt, ob Hinweise an oder aus sind
- [] Der Schalter trägt das Label `Neue Unterkünfte`

**Benachrichtigung und E-Mail**
- [] Höchstens eine Nachricht am Tag pro Suche

**Sichtbarkeit**
- [] Der Schalter erscheint nur, wenn der Gast Mitteilungen der App erlaubt
- [] Ohne Erlaubnis steht dort ein Link zu den Einstellungen des Telefons

#### Ergebnisse
* * *
- [] Die Karte mit Hinweisen an, Hinweisen aus und nicht erlaubten Hinweisen
##   

## Übergabe an Dev
* * *
*   Führe ein Changelog, wenn du bestehende Komponenten änderst
*   Halte UX- oder Produktlogik fest, die die Designs nicht zeigen
*   Ergänze Figma-Dev-Annotationen an den betroffenen Komponenten oder Abläufen
````

### Bug report

````markdown
# FE - Guest - Gespeicherte Suchen - Daten fehlen

## Über

---

Eine gespeicherte Suche verliert ihre Daten, sobald die App neu startet. Der Gast muss sie noch einmal auswählen.

| Feld        | Wert      |
| ----------- | --------- |
| Häufigkeit  | Immer     |
| Schweregrad | Hoch      |
| Plattform   | iOS       |
| Gerät       | iPhone 17 |
| OS-Version  | 26.1      |

---

### Bug

---

**1. Beobachtetes Verhalten**

---

Das Datumsfeld ist leer. Ort und Filter sind noch da.

Schritte zum Reproduzieren:
1. Eine Suche vom 12. bis 15. März speichern
2. Die App schließen und wieder öffnen
3. Die gespeicherte Suche öffnen
4. Das Datumsfeld ansehen

---

**2. Erwartetes Verhalten**

---

Das Datumsfeld zeigt wieder den 12. bis 15. März, so wie beim Speichern.

Checkliste
- [] Ursache gefunden
- [] Korrektur umgesetzt
- [] Bug nicht mehr reproduzierbar
- [] Keine neuen Fehler entstanden
````

### Story

````markdown
# Guest - Suche - Suche speichern

* * *
## Problem
* * *
Gäste suchen oft an mehreren Tagen nach derselben Unterkunft. Die App merkt sich die Suche nicht, also geben sie Ort, Daten und Filter jedes Mal neu ein. Ein Teil der Gäste hört vor der Buchung auf. Diese Buchungen fehlen Roamstay.
* * *
##   

## Lösung
* * *
Der Gast speichert eine Suche mit einem Tippen direkt aus den Ergebnissen. Ort, Daten und Filter bleiben zusammen, und der Gast macht später dort weiter, wo die Suche aufgehört hat.

**Erwartete Ergebnisse**
* * *
*   Gäste finden eine frühere Suche wieder, ohne etwas einzutippen
*   Mehr Gäste kehren zu einer Suche zurück, die sie schon begonnen hatten
* * *
##   

## Akzeptanzkriterien
* * *
Alle Akzeptanzkriterien unten müssen erfüllt sein. Geht das bei einem Kriterium nicht, besprich es und passe den Umfang an.

1 ) **Eine gespeicherte Suche kommt vollständig zurück**
* * *
*   **Angenommen** ein Gast hat eine Suche für Porto mit zwei Filtern gespeichert
*   **Wenn** der Gast diese Suche am nächsten Tag öffnet
*   **Dann** zeigt die App Ergebnisse für Porto mit denselben Daten
*   **Und** sind beide Filter noch aktiv
* * *
- [] _Mark as done, if the criteria are met_
````

### Epic

````markdown
# Epic - Guest - Gespeicherte Suchen v1

* * *
## Über
* * *
Mit diesem Epic können Gäste eine Suche speichern und wiederfinden. Die Arbeit verteilt sich auf drei Storys.

#### Problem
* * *
Wer an mehreren Tagen nach einer Unterkunft sucht, fängt jedes Mal von vorn an.

**Daraus entstehen diese Probleme:**
*   Gäste geben immer wieder dieselben Daten und Filter ein
*   Gäste verpassen neue Unterkünfte, die zu ihrer Suche passen
####   

#### Ziel
* * *
Ein Gast stellt eine Suche nur einmal zusammen.

**Direkter Nutzen für Nutzer und Roamstay:**
*   Gäste finden schneller eine passende Unterkunft
*   Mehr Gäste kommen für eine Buchung zu Roamstay zurück
####   

#### Lösung
* * *
So kommen wir dorthin:
*   Suchen speicherbar machen und verwalten lassen
*   Gästen Bescheid geben, wenn es eine neue Unterkunft gibt
* * *
##   

## Umfang
* * *
Jede untergeordnete Story deckt einen Teil des Lebenszyklus ab und hat eigene Anforderungen und Akzeptanzkriterien.

#### Speichern und wiederfinden
* * *
*   Guest - Suche - Suche speichern
*   Guest - Gespeicherte Suchen - Gespeicherte Suchen verwalten

#### Hinweise
* * *
*   Guest - Gespeicherte Suchen - Hinweis auf neue Unterkünfte
* * *
##   

## Akzeptanzkriterien
* * *
Das sind Ergebnisse auf Release-Ebene.
Jede untergeordnete Story enthält die Detailkriterien für ihre eigenen Bildschirme und Zustände.

1 ) **Ein Gast stellt keine Suche zweimal zusammen**
* * *
*   **Angenommen** ein Gast hat auf dem Telefon eine Suche gespeichert
*   **Wenn** sich der Gast auf einem anderen Gerät anmeldet
*   **Dann** steht dieselbe Suche dort bereit
*   **Und** muss der Gast Daten und Filter nicht noch einmal eingeben
* * *
- [] _Mark as done, if the criteria are met_
````

### Doc

````markdown
# Kurzanleitung: Preis für eine Nacht ändern

* * *
> **Status: aktuelles Verhalten, geprüft für die App `Host`**
* * *

## Überblick
* * *

Mit dieser Anleitung änderst du den Preis einer einzelnen Nacht, ohne deinen Standardpreis anzufassen. Das hilft bei einem Feiertag oder einer Veranstaltung in der Nähe.
* * *

##   

## Ablauf
* * *

### 1. Kalender öffnen
* * *

Öffne deine Unterkunft in der App `Host` und tippe auf **Kalender**. Wähle die Nacht aus, die du ändern willst.
* * *

### 2. Preis eintragen
* * *

Trag den neuen Preis ein und tippe auf **Speichern**. Der Kalender zeigt den neuen Preis bei dieser Nacht.
* * *

###   

### Grenzen
* * *

*   **Bestätigte Buchungen:** Eine schon bestätigte Buchung behält den alten Preis
*   **Wochenrabatt:** Der Rabatt für eine Woche gilt auch auf den neuen Preis
````
