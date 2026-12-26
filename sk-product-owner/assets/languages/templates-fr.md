---
title: "Product Owner Language Templates - French"
description: "French headings, labels and one finished example per Product Owner artifact kind, used only when the output language is French."
contextType: general
importance_tier: normal
trigger_phrases:
  - "french product owner templates"
  - "french task labels"
  - "french story example"
version: 1.0.0.0
---

# Product Owner Language Templates - French

French headings, labels and examples for every Product Owner artifact.

- **Loading Condition:** CONDITIONAL, beside the mode's own template, only when the output language is French
- **Purpose:** Gives a new artifact its headings and labels in that language
- **Scope:** Tasks, feedback tickets, briefings, bug reports, Stories, Epics and Docs

---

## 1. OVERVIEW

### Purpose

Gives every Product Owner artifact its French headings and labels, with one short finished example per kind in place of the English example.

### Usage

- Use this file only when the Output Language rule in `ROUTER.md` Section 2 settled on French. A request without that language never opens it
- The English template of the kind loads first and keeps its rules, section order, dividers, spacers and markers. Take its headings and labels from Section 2 below
- A heading or label the list does not have is translated in the same plain style
- Titles are in French and in sentence case, apart from the parts that stay English
- These stay English: the line `_Mark as done, if the criteria are met_`, team codes, app names, audience lines such as `**PARTNER**`, the title leads `Briefing` and `Epic`, `TBD...`, product names, component and layer names, code and identifiers
- A refinement keeps the headings of its source. An interface text the source gives travels word for word
- The French Human Voice card holds the voice rules. A Flow board takes its labels from this language too and has no written template here
- French labels take no space before the colon. In prose, a narrow no-break space (U+202F) stands before `!` and `?`

---

## 2. LABELS

### Every kind

| English | French |
| --- | --- |
| About | À propos |
| Requirements | Exigences |
| References | Références |
| Flows | Parcours |
| Page | Page |
| Components | Composants |
| Design | Maquette |
| Checklist | Checklist |
| Given | Étant donné |
| When | Quand |
| Then | Alors |
| And | Et |
| Not provided | Non précisé |

### Task and feedback ticket

| English | French |
| --- | --- |
| Open questions | Questions ouvertes |
| Epic | Epic |
| Story | Story |
| Parent task | Tâche parente |
| Related tasks | Tâches liées |
| Related tickets | Tickets liés |
| User Story | User story |
| {State} State | État: {état} |
| Feedback | Retours |
| What happened? | Que s'est-il passé ? |
| Code | Code |
| Recording | Enregistrement |
| Feedback from Round #{Round} of product review on {Feature} ({App}). | Retours du tour #{tour} de la revue produit sur {fonctionnalité} ({App}). |
| This feedback is release blocking. | Ces retours bloquent la mise en production. |
| This feedback is not release blocking. | Ces retours ne bloquent pas la mise en production. |

### Briefing

| English | French |
| --- | --- |
| Problem | Problème |
| Suggested solution | Solution proposée |
| Core need | Besoin principal |
| Briefing | Briefing |
| Open Questions | Questions ouvertes |
| Deliverables | Livrables |
| Dev Handover | Passation aux devs |
| Display | Affichage |
| Validation | Validation |
| Existing {Records} | {Éléments} existants |
| Notification & Email | Notification et e-mail |
| Visibility | Visibilité |
| Contrast | Contraste |
| Cleanup | Nettoyage |
| Why | Pourquoi |
| Maintain a changelog in case you change existing components | Tiens un changelog si tu modifies des composants existants |
| Document UX or product logic the designs don't show | Note la logique UX ou produit que les maquettes ne montrent pas |
| Add Figma Dev annotations to relevant components or flows | Ajoute des annotations Figma Dev aux composants ou parcours concernés |

### Bug report

| English | French |
| --- | --- |
| Field | Champ |
| Value | Valeur |
| Frequency | Fréquence |
| Always | Toujours |
| Sometimes | Parfois |
| Rarely | Rarement |
| Severity | Gravité |
| Critical | Critique |
| High | Élevée |
| Medium | Moyenne |
| Low | Faible |
| Platform | Plateforme |
| Device | Appareil |
| OS Version | Version de l'OS |
| Browser | Navigateur |
| Browser Version | Version du navigateur |
| Design review | Revue de design |
| link not provided | lien non précisé |
| Bug | Bug |
| Observed Behavior | Comportement observé |
| Steps to Reproduce | Étapes pour reproduire |
| Screen Recording | Enregistrement d'écran |
| Expected Behavior | Comportement attendu |
| Root cause identified | Cause trouvée |
| Fix implemented | Correction en place |
| Bug no longer reproducible | Bug impossible à reproduire |
| No regressions introduced | Aucune régression |
| BDD Scenarios | Scénarios BDD |
| Scenario | Scénario |

### Story and Epic

| English | French |
| --- | --- |
| Solution | Solution |
| Expected outcomes | Résultats attendus |
| Main changes | Changements principaux |
| Small UI/UX improvements | Petites améliorations UI/UX |
| User flow | Parcours utilisateur |
| Lifecycle | Cycle de vie |
| Acceptance criteria | Critères d'acceptation |
| All acceptance criteria below must be met, or discuss and rescope any that cannot be met. | Tous les critères d'acceptation ci-dessous doivent être remplis. Si l'un d'eux ne peut pas l'être, parles-en et ajuste le périmètre. |
| Delivery | Livraison |
| Estimation | Estimation |
| Rabbit holes | Pièges à éviter |
| No-gos | Exclusions |
| Goal | Objectif |
| The following issues rise from that: | Cela crée ces problèmes: |
| Direct user/Barter benefits: | Bénéfices directs pour les utilisateurs et Barter: |
| In order to get there, we will: | Pour y arriver, nous allons: |
| Scope | Périmètre |
| Each child story owns one part of the lifecycle and carries its own detailed requirements and acceptance criteria. | Chaque story enfant couvre une partie du cycle de vie, avec ses propres exigences et critères d'acceptation. |
| Added Later | Ajouté plus tard |
| These are release-level outcomes. | Ce sont des résultats au niveau de la version. |
| Each child story carries the detailed criteria for its own screens and states. | Chaque story enfant porte les critères détaillés de ses propres écrans et états. |

### Doc

| English | French |
| --- | --- |
| Overview | Vue d'ensemble |
| Before you start | Avant de commencer |
| Required context | Contexte requis |
| Known limitation | Limite connue |
| Process | Marche à suivre |
| Example | Exemple |
| Examples | Exemples |
| Quality checks | Contrôles qualité |
| Boundaries | Limites |
| Boundaries and exceptions | Limites et exceptions |
| Related guidance | Guides associés |
| Related references | Références associées |
| Shared vocabulary | Vocabulaire commun |
| Index | Index |
| Catalog boundaries | Limites du catalogue |
| Sources | Sources |
| Glossary | Glossaire |
| Terms and states | Termes et états |
| Structure or context | Structure ou contexte |
| States and components | États et composants |
| Behavior rules | Règles de comportement |
| Combinations and precedence | Combinaisons et priorité |
| Current state | Situation actuelle |
| Desired outcome | Résultat souhaité |
| Proposed behavior or design | Comportement ou design proposé |
| Principles and constraints | Principes et contraintes |
| Options and trade-offs | Options et compromis |
| Recommendation or decision | Recommandation ou décision |
| Dependencies and risks | Dépendances et risques |
| Open decisions | Décisions en attente |
| Out of scope | Hors périmètre |
| Source basis | Base des sources |
| Status | Statut |
| Current behavior | Comportement actuel |
| Approved direction | Direction validée |
| Proposal | Proposition |
| Retired material | Contenu retiré |
| Unknown | Inconnu |
| verified for | vérifié pour |

---

## 3. EXAMPLES

Roamstay is an invented company with a booking app for stays, `Guest` and `Host`. Take the shape and the tone from these examples, never the facts.

### Task

````markdown
# FE - Guest - Recherches enregistrées v1 - État vide

## À propos

* * *

Sans recherche enregistrée, le voyageur voit aujourd'hui un écran vide. Cette tâche y ajoute une courte explication et un bouton, pour enregistrer une première recherche tout de suite.

#### **Epic**

* * *

- `Epic - Guest - Recherches enregistrées v1`

##   

## Exigences

* * *

**État vide**

* * *

L'écran garde cet état tant qu'aucune recherche n'est enregistrée.

**Checklist**

- [] Le texte explique qu'une recherche garde le lieu, les dates et les filtres
- [] Le bouton ouvre l'écran de recherche
- [] L'explication disparaît dès la première recherche enregistrée

**User story**

- **Étant donné:** un voyageur qui n'a encore enregistré aucune recherche
- **Quand:** il ouvre `Recherches enregistrées`
- **Alors:** il voit l'explication et le bouton
````

### Feedback ticket

````markdown
# FE - Recherches enregistrées - Retours #2 - Guest: UI/UX

## À propos

---

Retours du tour #2 de la revue produit sur Recherches enregistrées (Guest).
Ces retours ne bloquent pas la mise en production.

## Retours

---

### **Recherches enregistrées: liste**

---

1\. **Espace entre les cartes**

---

Les cartes sont à `4 px` l'une de l'autre. Dans Figma, l'espace est de `12 px`.

**Checklist**

- [] Régler l'espace entre les cartes sur `12 px`
- [] Vérifier le même espace sur tablette

Code
![](https://cdn.example.com/review/saved-searches-built.png)

[Figma](figma-url)
![](https://cdn.example.com/review/saved-searches-figma.png)
````

### Briefing

````markdown
# Briefing - Guest - Recherches enregistrées - Alertes nouveaux logements

## À propos
* * *
#### **Problème**
* * *
Les voyageurs refont la même recherche parce que rien ne leur signale les nouveaux logements. En octobre 2026, 1 240 voyageurs ont lancé la même recherche sur cinq jours ou plus.

#### **Solution proposée**
* * *
Chaque recherche enregistrée reçoit un bouton pour activer les alertes. Le voyageur reçoit au plus un message par jour et par recherche.
##   

## Briefing
* * *
*   Le point de départ est la carte existante `Saved search | Card`
*   Le bouton s'ajoute à la carte, le reste ne change pas
*   L'e-mail est hors périmètre et passe dans une version suivante

#### Exigences
* * *
**Affichage**
- [] La carte montre si les alertes sont activées ou non
- [] Le bouton porte le libellé `Nouveaux logements`

**Notification et e-mail**
- [] Au plus un message par jour et par recherche

**Visibilité**
- [] Le bouton n'apparaît que si le voyageur autorise les notifications de l'app
- [] Sans autorisation, un lien mène aux réglages du téléphone

#### Livrables
* * *
- [] La carte avec alertes activées, désactivées et non autorisées
##   

## Passation aux devs
* * *
*   Tiens un changelog si tu modifies des composants existants
*   Note la logique UX ou produit que les maquettes ne montrent pas
*   Ajoute des annotations Figma Dev aux composants ou parcours concernés
````

### Bug report

````markdown
# FE - Guest - Recherches enregistrées - Dates perdues

## À propos

---

Une recherche enregistrée perd ses dates quand l'app redémarre. Le voyageur doit les choisir à nouveau.

| Champ           | Valeur    |
| --------------- | --------- |
| Fréquence       | Toujours  |
| Gravité         | Élevée    |
| Plateforme      | iOS       |
| Appareil        | iPhone 17 |
| Version de l'OS | 26.1      |

---

### Bug

---

**1. Comportement observé**

---

Le champ des dates est vide. Le lieu et les filtres sont toujours là.

Étapes pour reproduire:
1. Enregistrer une recherche du 12 au 15 mars
2. Fermer l'app et la rouvrir
3. Ouvrir la recherche enregistrée
4. Regarder le champ des dates

---

**2. Comportement attendu**

---

Le champ affiche de nouveau du 12 au 15 mars, comme à l'enregistrement.

Checklist
- [] Cause trouvée
- [] Correction en place
- [] Bug impossible à reproduire
- [] Aucune régression
````

### Story

````markdown
# Guest - Recherche - Enregistrer une recherche

* * *
## Problème
* * *
Les voyageurs cherchent souvent le même logement sur plusieurs jours. L'app ne garde pas la recherche, donc ils saisissent chaque fois le lieu, les dates et les filtres. Une partie d'entre eux s'arrête avant de réserver. Roamstay perd ces réservations.
* * *
##   

## Solution
* * *
Le voyageur enregistre une recherche en un geste depuis les résultats. Le lieu, les dates et les filtres restent ensemble, et il reprend plus tard là où il s'était arrêté.

**Résultats attendus**
* * *
*   Les voyageurs retrouvent une ancienne recherche sans rien saisir
*   Plus de voyageurs reviennent à une recherche déjà commencée
* * *
##   

## Critères d'acceptation
* * *
Tous les critères d'acceptation ci-dessous doivent être remplis. Si l'un d'eux ne peut pas l'être, parles-en et ajuste le périmètre.

1 ) **Une recherche enregistrée revient complète**
* * *
*   **Étant donné** un voyageur qui a enregistré une recherche pour Porto avec deux filtres
*   **Quand** il ouvre cette recherche le lendemain
*   **Alors** l'app affiche les résultats pour Porto avec les mêmes dates
*   **Et** les deux filtres sont toujours actifs
* * *
- [] _Mark as done, if the criteria are met_
````

### Epic

````markdown
# Epic - Guest - Recherches enregistrées v1

* * *
## À propos
* * *
Cette epic permet au voyageur d'enregistrer une recherche et de la retrouver. Le travail se répartit sur trois stories.

#### Problème
* * *
Chercher un logement sur plusieurs jours oblige à tout recommencer à chaque fois.

**Cela crée ces problèmes:**
*   Les voyageurs saisissent sans cesse les mêmes dates et les mêmes filtres
*   Les voyageurs ratent de nouveaux logements qui correspondent à leur recherche
####   

#### Objectif
* * *
Un voyageur ne prépare une recherche qu'une seule fois.

**Bénéfices directs pour les utilisateurs et Roamstay:**
*   Les voyageurs trouvent plus vite un logement qui convient
*   Plus de voyageurs reviennent réserver chez Roamstay
####   

#### Solution
* * *
Pour y arriver, nous allons:
*   Permettre d'enregistrer et de gérer une recherche
*   Prévenir le voyageur quand un nouveau logement arrive
* * *
##   

## Périmètre
* * *
Chaque story enfant couvre une partie du cycle de vie, avec ses propres exigences et critères d'acceptation.

#### Enregistrer et retrouver
* * *
*   Guest - Recherche - Enregistrer une recherche
*   Guest - Recherches enregistrées - Gérer les recherches enregistrées

#### Alertes
* * *
*   Guest - Recherches enregistrées - Alerte nouveaux logements
* * *
##   

## Critères d'acceptation
* * *
Ce sont des résultats au niveau de la version.
Chaque story enfant porte les critères détaillés de ses propres écrans et états.

1 ) **Un voyageur ne refait jamais une recherche**
* * *
*   **Étant donné** un voyageur qui a enregistré une recherche sur son téléphone
*   **Quand** il se connecte sur un autre appareil
*   **Alors** la même recherche l'attend
*   **Et** il n'a ni date ni filtre à saisir de nouveau
* * *
- [] _Mark as done, if the criteria are met_
````

### Doc

````markdown
# Guide rapide: changer le prix d'une nuit

* * *
> **Statut: comportement actuel, vérifié pour l'app `Host`**
* * *

## Vue d'ensemble
* * *

Avec ce guide, tu changes le prix d'une seule nuit sans toucher à ton prix habituel. C'est pratique pour un jour férié ou un événement près de chez toi.
* * *

##   

## Marche à suivre
* * *

### 1. Ouvrir le calendrier
* * *

Ouvre ton logement dans l'app `Host` et touche **Calendrier**. Choisis la nuit à modifier.
* * *

### 2. Saisir le prix
* * *

Saisis le nouveau prix et touche **Enregistrer**. Le calendrier affiche le nouveau prix pour cette nuit.
* * *

###   

### Limites
* * *

*   **Réservations confirmées:** Une réservation déjà confirmée garde l'ancien prix
*   **Réduction à la semaine:** La réduction s'applique aussi au nouveau prix
````
