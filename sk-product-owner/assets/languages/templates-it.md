---
title: "Product Owner Language Templates - Italian"
description: "Italian headings, labels and one finished example per Product Owner artifact kind, used only when the output language is Italian."
contextType: general
importance_tier: normal
trigger_phrases:
  - "italian product owner templates"
  - "italian task labels"
  - "italian story example"
version: 1.0.0.0
---

# Product Owner Language Templates - Italian

Italian headings, labels and examples for every Product Owner artifact.

- **Loading Condition:** CONDITIONAL, beside the mode's own template, only when the output language is Italian
- **Purpose:** Gives a new artifact its headings and labels in that language
- **Scope:** Tasks, feedback tickets, briefings, bug reports, Stories, Epics and Docs

---

## 1. OVERVIEW

### Purpose

Gives every Product Owner artifact its Italian headings and labels, with one short finished example per kind in place of the English example.

### Usage

- Use this file only when the Output Language rule in `ROUTER.md` Section 2 settled on Italian. A request without that language never opens it
- The English template of the kind loads first and keeps its rules, section order, dividers, spacers and markers. Take its headings and labels from Section 2 below
- A heading or label the list does not have is translated in the same plain style
- Titles are in Italian and in sentence case, apart from the parts that stay English
- These stay English: the line `_Mark as done, if the criteria are met_`, team codes, app names, audience lines such as `**PARTNER**`, the title leads `Briefing` and `Epic`, `TBD...`, product names, component and layer names, code and identifiers
- A refinement keeps the headings of its source. An interface text the source gives travels word for word
- The Italian Human Voice card holds the voice rules. A Flow board takes its labels from this language too and has no written template here

---

## 2. LABELS

### Every kind

| English | Italian |
| --- | --- |
| About | Informazioni |
| Requirements | Requisiti |
| References | Riferimenti |
| Flows | Flussi |
| Page | Pagina |
| Components | Componenti |
| Design | Design |
| Checklist | Checklist |
| Given | Dato |
| When | Quando |
| Then | Allora |
| And | E |
| Not provided | Non indicato |

### Task and feedback ticket

| English | Italian |
| --- | --- |
| Open questions | Domande aperte |
| Epic | Epic |
| Story | Story |
| Parent task | Attività principale |
| Related tasks | Attività correlate |
| Related tickets | Ticket correlati |
| User Story | User story |
| {State} State | Stato: {stato} |
| Feedback | Feedback |
| What happened? | Che cosa è successo? |
| Code | Codice |
| Recording | Registrazione |
| Feedback from Round #{Round} of product review on {Feature} ({App}). | Feedback del giro #{giro} della revisione di prodotto su {funzione} ({App}). |
| This feedback is release blocking. | Questo feedback blocca il rilascio. |
| This feedback is not release blocking. | Questo feedback non blocca il rilascio. |

### Briefing

| English | Italian |
| --- | --- |
| Problem | Problema |
| Suggested solution | Soluzione proposta |
| Core need | Esigenza principale |
| Briefing | Briefing |
| Open Questions | Domande aperte |
| Deliverables | Materiali da consegnare |
| Dev Handover | Passaggio agli sviluppatori |
| Display | Visualizzazione |
| Validation | Convalida |
| Existing {Records} | {Elementi} esistenti |
| Notification & Email | Notifica ed e-mail |
| Visibility | Visibilità |
| Contrast | Contrasto |
| Cleanup | Pulizia |
| Why | Perché |
| Maintain a changelog in case you change existing components | Tieni un changelog se modifichi componenti esistenti |
| Document UX or product logic the designs don't show | Documenta la logica UX o di prodotto che i design non mostrano |
| Add Figma Dev annotations to relevant components or flows | Aggiungi annotazioni Figma Dev ai componenti o flussi interessati |

### Bug report

| English | Italian |
| --- | --- |
| Field | Campo |
| Value | Valore |
| Frequency | Frequenza |
| Always | Sempre |
| Sometimes | A volte |
| Rarely | Raramente |
| Severity | Gravità |
| Critical | Critica |
| High | Alta |
| Medium | Media |
| Low | Bassa |
| Platform | Piattaforma |
| Device | Dispositivo |
| OS Version | Versione OS |
| Browser | Browser |
| Browser Version | Versione del browser |
| Design review | Revisione del design |
| link not provided | link non indicato |
| Bug | Bug |
| Observed Behavior | Comportamento osservato |
| Steps to Reproduce | Passaggi per riprodurre |
| Screen Recording | Registrazione dello schermo |
| Expected Behavior | Comportamento atteso |
| Root cause identified | Causa individuata |
| Fix implemented | Correzione applicata |
| Bug no longer reproducible | Bug non più riproducibile |
| No regressions introduced | Nessuna regressione |
| BDD Scenarios | Scenari BDD |
| Scenario | Scenario |

### Story and Epic

| English | Italian |
| --- | --- |
| Solution | Soluzione |
| Expected outcomes | Risultati attesi |
| Main changes | Modifiche principali |
| Small UI/UX improvements | Piccoli miglioramenti UI/UX |
| User flow | Flusso utente |
| Lifecycle | Ciclo di vita |
| Acceptance criteria | Criteri di accettazione |
| All acceptance criteria below must be met, or discuss and rescope any that cannot be met. | Tutti i criteri di accettazione qui sotto devono essere soddisfatti. Se uno non può esserlo, parlane e rivedi l'ambito. |
| Delivery | Consegna |
| Estimation | Stima |
| Rabbit holes | Punti in cui perdersi |
| No-gos | Esclusioni |
| Goal | Obiettivo |
| The following issues rise from that: | Da qui nascono questi problemi: |
| Direct user/Barter benefits: | Vantaggi diretti per gli utenti e Barter: |
| In order to get there, we will: | Per arrivarci: |
| Scope | Ambito |
| Each child story owns one part of the lifecycle and carries its own detailed requirements and acceptance criteria. | Ogni story figlia copre una parte del ciclo di vita e ha i propri requisiti e criteri di accettazione. |
| Added Later | Aggiunto in seguito |
| These are release-level outcomes. | Sono risultati a livello di rilascio. |
| Each child story carries the detailed criteria for its own screens and states. | Ogni story figlia contiene i criteri di dettaglio per i propri schermi e stati. |

### Doc

| English | Italian |
| --- | --- |
| Overview | Panoramica |
| Before you start | Prima di iniziare |
| Required context | Che cosa serve |
| Known limitation | Limite noto |
| Process | Procedura |
| Example | Esempio |
| Examples | Esempi |
| Quality checks | Controlli di qualità |
| Boundaries | Limiti |
| Boundaries and exceptions | Limiti ed eccezioni |
| Related guidance | Guide correlate |
| Related references | Riferimenti correlati |
| Shared vocabulary | Termini comuni |
| Index | Indice |
| Catalog boundaries | Limiti del catalogo |
| Sources | Fonti |
| Glossary | Glossario |
| Terms and states | Termini e stati |
| Structure or context | Struttura o contesto |
| States and components | Stati e componenti |
| Behavior rules | Regole di comportamento |
| Combinations and precedence | Combinazioni e precedenza |
| Current state | Situazione attuale |
| Desired outcome | Risultato desiderato |
| Proposed behavior or design | Comportamento o design proposto |
| Principles and constraints | Principi e vincoli |
| Options and trade-offs | Opzioni e compromessi |
| Recommendation or decision | Raccomandazione o decisione |
| Dependencies and risks | Dipendenze e rischi |
| Open decisions | Decisioni aperte |
| Out of scope | Fuori ambito |
| Source basis | Base delle fonti |
| Status | Stato |
| Current behavior | Comportamento attuale |
| Approved direction | Direzione approvata |
| Proposal | Proposta |
| Retired material | Materiale ritirato |
| Unknown | Sconosciuto |
| verified for | verificato per |

---

## 3. EXAMPLES

Roamstay is an invented company with a booking app for stays, `Guest` and `Host`. Take the shape and the tone from these examples, never the facts.

### Task

````markdown
# FE - Guest - Ricerche salvate v1 - Stato vuoto

## Informazioni

* * *

Senza ricerche salvate, l'ospite vede oggi una schermata vuota. Questa attività aggiunge una breve spiegazione e un pulsante, così l'ospite può salvare subito la prima ricerca.

#### **Epic**

* * *

- `Epic - Guest - Ricerche salvate v1`

##   

## Requisiti

* * *

**Stato vuoto**

* * *

La schermata mostra questo stato finché non c'è una ricerca salvata.

**Checklist**

- [] Il testo spiega che una ricerca conserva il luogo, le date e i filtri
- [] Il pulsante apre la schermata di ricerca
- [] La spiegazione sparisce appena l'ospite salva la prima ricerca

**User story**

- **Dato:** un ospite che non ha ancora salvato ricerche
- **Quando:** apre `Ricerche salvate`
- **Allora:** vede la spiegazione e il pulsante
````

### Feedback ticket

````markdown
# FE - Ricerche salvate - Feedback #2 - Guest: UI/UX

## Informazioni

---

Feedback del giro #2 della revisione di prodotto su Ricerche salvate (Guest).
Questo feedback non blocca il rilascio.

## Feedback

---

### **Ricerche salvate: elenco**

---

1\. **Spazio tra le schede**

---

Le schede sono a `4 px` l'una dall'altra. In Figma sono `12 px`.

**Checklist**

- [] Impostare lo spazio tra le schede a `12 px`
- [] Controllare lo stesso spazio su tablet

Codice
![](https://cdn.example.com/review/saved-searches-built.png)

[Figma](figma-url)
![](https://cdn.example.com/review/saved-searches-figma.png)
````

### Briefing

````markdown
# Briefing - Guest - Ricerche salvate - Avvisi per nuovi alloggi

## Informazioni
* * *
#### **Problema**
* * *
Gli ospiti ripetono la stessa ricerca perché nessuno li avvisa dei nuovi alloggi. A ottobre 2026, 1240 ospiti hanno fatto la stessa ricerca in cinque o più giorni.

#### **Soluzione proposta**
* * *
Ogni ricerca salvata avrà un interruttore per gli avvisi. L'ospite riceve al massimo un messaggio al giorno per ricerca.
##   

## Briefing
* * *
*   Si parte dalla scheda attuale `Saved search | Card`
*   L'interruttore si aggiunge alla scheda e il resto non cambia
*   L'e-mail resta fuori e passa a una versione successiva

#### Requisiti
* * *
**Visualizzazione**
- [] La scheda mostra se gli avvisi sono attivi o no
- [] L'interruttore ha l'etichetta `Nuovi alloggi`

**Notifica ed e-mail**
- [] Al massimo un messaggio al giorno per ricerca

**Visibilità**
- [] L'interruttore appare solo se l'ospite consente le notifiche dell'app
- [] Senza permesso c'è un link alle impostazioni del telefono

#### Materiali da consegnare
* * *
- [] La scheda con avvisi attivi, avvisi spenti e avvisi non consentiti
##   

## Passaggio agli sviluppatori
* * *
*   Tieni un changelog se modifichi componenti esistenti
*   Documenta la logica UX o di prodotto che i design non mostrano
*   Aggiungi annotazioni Figma Dev ai componenti o flussi interessati
````

### Bug report

````markdown
# FE - Guest - Ricerche salvate - Date perse

## Informazioni

---

Una ricerca salvata perde le date quando l'app si riavvia. L'ospite deve sceglierle di nuovo.

| Campo       | Valore    |
| ----------- | --------- |
| Frequenza   | Sempre    |
| Gravità     | Alta      |
| Piattaforma | iOS       |
| Dispositivo | iPhone 17 |
| Versione OS | 26.1      |

---

### Bug

---

**1. Comportamento osservato**

---

Il campo delle date è vuoto. Il luogo e i filtri ci sono ancora.

Passaggi per riprodurre:
1. Salvare una ricerca dal 12 al 15 marzo
2. Chiudere l'app e riaprirla
3. Aprire la ricerca salvata
4. Guardare il campo delle date

---

**2. Comportamento atteso**

---

Il campo mostra di nuovo dal 12 al 15 marzo, come al momento del salvataggio.

Checklist
- [] Causa individuata
- [] Correzione applicata
- [] Bug non più riproducibile
- [] Nessuna regressione
````

### Story

````markdown
# Guest - Ricerca - Salvare una ricerca

* * *
## Problema
* * *
Gli ospiti cercano spesso lo stesso alloggio per più giorni. L'app non ricorda la ricerca, quindi ogni volta inseriscono di nuovo il luogo, le date e i filtri. Una parte di loro si ferma prima di prenotare. Roamstay perde quelle prenotazioni.
* * *
##   

## Soluzione
* * *
L'ospite salva una ricerca con un tocco dai risultati. Il luogo, le date e i filtri restano insieme, e più tardi l'ospite riprende da dove si era fermato.

**Risultati attesi**
* * *
*   Gli ospiti ritrovano una ricerca precedente senza scrivere nulla
*   Più ospiti tornano su una ricerca già iniziata
* * *
##   

## Criteri di accettazione
* * *
Tutti i criteri di accettazione qui sotto devono essere soddisfatti. Se uno non può esserlo, parlane e rivedi l'ambito.

1 ) **Una ricerca salvata torna completa**
* * *
*   **Dato** un ospite che ha salvato una ricerca per Porto con due filtri
*   **Quando** apre quella ricerca il giorno dopo
*   **Allora** l'app mostra i risultati per Porto con le stesse date
*   **E** i due filtri sono ancora attivi
* * *
- [] _Mark as done, if the criteria are met_
````

### Epic

````markdown
# Epic - Guest - Ricerche salvate v1

* * *
## Informazioni
* * *
Con questa epic l'ospite può salvare una ricerca e ritrovarla. Il lavoro è diviso in tre story.

#### Problema
* * *
Chi cerca un alloggio per più giorni ricomincia ogni volta da capo.

**Da qui nascono questi problemi:**
*   Gli ospiti inseriscono sempre le stesse date e gli stessi filtri
*   Gli ospiti perdono nuovi alloggi adatti alla loro ricerca
####   

#### Obiettivo
* * *
Un ospite prepara ogni ricerca una volta sola.

**Vantaggi diretti per gli utenti e Roamstay:**
*   Gli ospiti trovano prima un alloggio adatto
*   Più ospiti tornano su Roamstay per prenotare
####   

#### Soluzione
* * *
Per arrivarci:
*   Permettiamo di salvare e gestire le ricerche
*   Avvisiamo l'ospite quando arriva un nuovo alloggio
* * *
##   

## Ambito
* * *
Ogni story figlia copre una parte del ciclo di vita e ha i propri requisiti e criteri di accettazione.

#### Salvare e ritrovare
* * *
*   Guest - Ricerca - Salvare una ricerca
*   Guest - Ricerche salvate - Gestire le ricerche salvate

#### Avvisi
* * *
*   Guest - Ricerche salvate - Avviso per nuovi alloggi
* * *
##   

## Criteri di accettazione
* * *
Sono risultati a livello di rilascio.
Ogni story figlia contiene i criteri di dettaglio per i propri schermi e stati.

1 ) **Un ospite non prepara mai due volte la stessa ricerca**
* * *
*   **Dato** un ospite che ha salvato una ricerca sul telefono
*   **Quando** accede da un altro dispositivo
*   **Allora** trova lì la stessa ricerca
*   **E** non deve inserire di nuovo date o filtri
* * *
- [] _Mark as done, if the criteria are met_
````

### Doc

````markdown
# Guida rapida: cambiare il prezzo di una notte

* * *
> **Stato: comportamento attuale, verificato per l'app `Host`**
* * *

## Panoramica
* * *

Con questa guida cambi il prezzo di una sola notte senza toccare il tuo prezzo abituale. È utile per un giorno festivo o per un evento in zona.
* * *

##   

## Procedura
* * *

### 1. Apri il calendario
* * *

Apri il tuo alloggio nell'app `Host` e tocca **Calendario**. Scegli la notte che vuoi cambiare.
* * *

### 2. Inserisci il prezzo
* * *

Inserisci il nuovo prezzo e tocca **Salva**. Il calendario mostra il nuovo prezzo su quella notte.
* * *

###   

### Limiti
* * *

*   **Prenotazioni confermate:** Una prenotazione già confermata mantiene il vecchio prezzo
*   **Sconto settimanale:** Lo sconto per una settimana vale anche sul nuovo prezzo
````
