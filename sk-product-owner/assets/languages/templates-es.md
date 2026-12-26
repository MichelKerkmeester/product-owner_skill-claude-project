---
title: "Product Owner Language Templates - Spanish"
description: "Spanish headings, labels and one finished example per Product Owner artifact kind, used only when the output language is Spanish."
contextType: general
importance_tier: normal
trigger_phrases:
  - "spanish product owner templates"
  - "spanish task labels"
  - "spanish story example"
version: 1.0.0.0
---

# Product Owner Language Templates - Spanish

Spanish headings, labels and examples for every Product Owner artifact.

- **Loading Condition:** CONDITIONAL, beside the mode's own template, only when the output language is Spanish
- **Purpose:** Gives a new artifact its headings and labels in that language
- **Scope:** Tasks, feedback tickets, briefings, bug reports, Stories, Epics and Docs

---

## 1. OVERVIEW

### Purpose

Gives every Product Owner artifact its Spanish headings and labels, with one short finished example per kind in place of the English example.

### Usage

- Use this file only when the Output Language rule in `ROUTER.md` Section 2 settled on Spanish. A request without that language never opens it
- The English template of the kind loads first and keeps its rules, section order, dividers, spacers and markers. Take its headings and labels from Section 2 below
- A heading or label the list does not have is translated in the same plain style
- Titles are in Spanish and in sentence case, apart from the parts that stay English
- These stay English: the line `_Mark as done, if the criteria are met_`, team codes, app names, audience lines such as `**PARTNER**`, the title leads `Briefing` and `Epic`, `TBD...`, product names, component and layer names, code and identifiers
- A refinement keeps the headings of its source. An interface text the source gives travels word for word
- The Spanish Human Voice card holds the voice rules. A Flow board takes its labels from this language too and has no written template here
- Spanish uses the words of Spain, such as `móvil` and `correo`

---

## 2. LABELS

### Every kind

| English | Spanish |
| --- | --- |
| About | Acerca de |
| Requirements | Requisitos |
| References | Referencias |
| Flows | Flujos |
| Page | Página |
| Components | Componentes |
| Design | Diseño |
| Checklist | Lista de comprobación |
| Given | Dado |
| When | Cuando |
| Then | Entonces |
| And | Y |
| Not provided | No indicado |

### Task and feedback ticket

| English | Spanish |
| --- | --- |
| Open questions | Preguntas abiertas |
| Epic | Epic |
| Story | Story |
| Parent task | Tarea principal |
| Related tasks | Tareas relacionadas |
| Related tickets | Tickets relacionados |
| User Story | Historia de usuario |
| {State} State | Estado: {estado} |
| Feedback | Comentarios |
| What happened? | ¿Qué ha pasado? |
| Code | Código |
| Recording | Grabación |
| Feedback from Round #{Round} of product review on {Feature} ({App}). | Comentarios de la ronda #{ronda} de la revisión de producto de {función} ({App}). |
| This feedback is release blocking. | Estos comentarios bloquean el lanzamiento. |
| This feedback is not release blocking. | Estos comentarios no bloquean el lanzamiento. |

### Briefing

| English | Spanish |
| --- | --- |
| Problem | Problema |
| Suggested solution | Solución propuesta |
| Core need | Necesidad principal |
| Briefing | Briefing |
| Open Questions | Preguntas abiertas |
| Deliverables | Entregables |
| Dev Handover | Entrega a desarrollo |
| Display | Presentación |
| Validation | Validación |
| Existing {Records} | {Registros} existentes |
| Notification & Email | Notificación y correo |
| Visibility | Visibilidad |
| Contrast | Contraste |
| Cleanup | Limpieza |
| Why | Por qué |
| Maintain a changelog in case you change existing components | Mantén un registro de cambios si modificas componentes existentes |
| Document UX or product logic the designs don't show | Documenta la lógica de UX o de producto que los diseños no muestran |
| Add Figma Dev annotations to relevant components or flows | Añade anotaciones de Figma Dev a los componentes o flujos afectados |

### Bug report

| English | Spanish |
| --- | --- |
| Field | Campo |
| Value | Valor |
| Frequency | Frecuencia |
| Always | Siempre |
| Sometimes | A veces |
| Rarely | Rara vez |
| Severity | Gravedad |
| Critical | Crítica |
| High | Alta |
| Medium | Media |
| Low | Baja |
| Platform | Plataforma |
| Device | Dispositivo |
| OS Version | Versión del SO |
| Browser | Navegador |
| Browser Version | Versión del navegador |
| Design review | Revisión de diseño |
| link not provided | enlace no indicado |
| Bug | Bug |
| Observed Behavior | Comportamiento observado |
| Steps to Reproduce | Pasos para reproducir |
| Screen Recording | Grabación de pantalla |
| Expected Behavior | Comportamiento esperado |
| Root cause identified | Causa encontrada |
| Fix implemented | Corrección aplicada |
| Bug no longer reproducible | El bug ya no se reproduce |
| No regressions introduced | Sin regresiones |
| BDD Scenarios | Escenarios BDD |
| Scenario | Escenario |

### Story and Epic

| English | Spanish |
| --- | --- |
| Solution | Solución |
| Expected outcomes | Resultados esperados |
| Main changes | Cambios principales |
| Small UI/UX improvements | Pequeñas mejoras de UI/UX |
| User flow | Flujo de usuario |
| Lifecycle | Ciclo de vida |
| Acceptance criteria | Criterios de aceptación |
| All acceptance criteria below must be met, or discuss and rescope any that cannot be met. | Todos los criterios de aceptación de abajo deben cumplirse. Si alguno no se puede cumplir, coméntalo y ajusta el alcance. |
| Delivery | Entrega |
| Estimation | Estimación |
| Rabbit holes | Riesgos de desvío |
| No-gos | Fuera de alcance |
| Goal | Objetivo |
| The following issues rise from that: | De ahí surgen estos problemas: |
| Direct user/Barter benefits: | Beneficios directos para los usuarios y Barter: |
| In order to get there, we will: | Para llegar ahí, vamos a: |
| Scope | Alcance |
| Each child story owns one part of the lifecycle and carries its own detailed requirements and acceptance criteria. | Cada story hija cubre una parte del ciclo de vida y tiene sus propios requisitos y criterios de aceptación. |
| Added Later | Se añade después |
| These are release-level outcomes. | Son resultados a nivel de lanzamiento. |
| Each child story carries the detailed criteria for its own screens and states. | Cada story hija incluye los criterios detallados de sus propias pantallas y estados. |

### Doc

| English | Spanish |
| --- | --- |
| Overview | Resumen |
| Before you start | Antes de empezar |
| Required context | Lo que necesitas |
| Known limitation | Limitación conocida |
| Process | Procedimiento |
| Example | Ejemplo |
| Examples | Ejemplos |
| Quality checks | Controles de calidad |
| Boundaries | Límites |
| Boundaries and exceptions | Límites y excepciones |
| Related guidance | Guías relacionadas |
| Related references | Referencias relacionadas |
| Shared vocabulary | Vocabulario común |
| Index | Índice |
| Catalog boundaries | Límites del catálogo |
| Sources | Fuentes |
| Glossary | Glosario |
| Terms and states | Términos y estados |
| Structure or context | Estructura o contexto |
| States and components | Estados y componentes |
| Behavior rules | Reglas de comportamiento |
| Combinations and precedence | Combinaciones y prioridad |
| Current state | Situación actual |
| Desired outcome | Resultado deseado |
| Proposed behavior or design | Comportamiento o diseño propuesto |
| Principles and constraints | Principios y restricciones |
| Options and trade-offs | Opciones y ventajas |
| Recommendation or decision | Recomendación o decisión |
| Dependencies and risks | Dependencias y riesgos |
| Open decisions | Decisiones pendientes |
| Out of scope | Fuera de alcance |
| Source basis | Base de fuentes |
| Status | Estado |
| Current behavior | Comportamiento actual |
| Approved direction | Dirección aprobada |
| Proposal | Propuesta |
| Retired material | Material retirado |
| Unknown | Desconocido |
| verified for | verificado para |

---

## 3. EXAMPLES

Roamstay is an invented company with a booking app for stays, `Guest` and `Host`. Take the shape and the tone from these examples, never the facts.

### Task

````markdown
# FE - Guest - Búsquedas guardadas v1 - Estado vacío

## Acerca de

* * *

Sin búsquedas guardadas, el huésped ve ahora una pantalla en blanco. Esta tarea añade una explicación breve y un botón para que guarde su primera búsqueda enseguida.

#### **Epic**

* * *

- `Epic - Guest - Búsquedas guardadas v1`

##   

## Requisitos

* * *

**Estado vacío**

* * *

La pantalla muestra este estado mientras no haya ninguna búsqueda guardada.

**Lista de comprobación**

- [] El texto explica que una búsqueda conserva el lugar, las fechas y los filtros
- [] El botón abre la pantalla de búsqueda
- [] La explicación desaparece al guardar la primera búsqueda

**Historia de usuario**

- **Dado:** un huésped que todavía no ha guardado ninguna búsqueda
- **Cuando:** abre `Búsquedas guardadas`
- **Entonces:** ve la explicación y el botón
````

### Feedback ticket

````markdown
# FE - Búsquedas guardadas - Comentarios #2 - Guest: UI/UX

## Acerca de

---

Comentarios de la ronda #2 de la revisión de producto de Búsquedas guardadas (Guest).
Estos comentarios no bloquean el lanzamiento.

## Comentarios

---

### **Búsquedas guardadas: lista**

---

1\. **Espacio entre las tarjetas**

---

Las tarjetas están a `4 px` una de otra. En Figma son `12 px`.

**Lista de comprobación**

- [] Poner el espacio entre las tarjetas en `12 px`
- [] Comprobar el mismo espacio en tableta

Código
![](https://cdn.example.com/review/saved-searches-built.png)

[Figma](figma-url)
![](https://cdn.example.com/review/saved-searches-figma.png)
````

### Briefing

````markdown
# Briefing - Guest - Búsquedas guardadas - Avisos de alojamientos nuevos

## Acerca de
* * *
#### **Problema**
* * *
Los huéspedes repiten la misma búsqueda porque nadie les avisa de los alojamientos nuevos. En octubre de 2026, 1240 huéspedes hicieron la misma búsqueda en cinco días o más.

#### **Solución propuesta**
* * *
Cada búsqueda guardada tendrá un interruptor para los avisos. El huésped recibe como mucho un mensaje al día por búsqueda.
##   

## Briefing
* * *
*   El punto de partida es la tarjeta actual `Saved search | Card`
*   El interruptor se añade a la tarjeta y el resto no cambia
*   El correo queda fuera y pasa a una versión posterior

#### Requisitos
* * *
**Presentación**
- [] La tarjeta muestra si los avisos están activados o no
- [] El interruptor lleva la etiqueta `Alojamientos nuevos`

**Notificación y correo**
- [] Como mucho un mensaje al día por búsqueda

**Visibilidad**
- [] El interruptor solo aparece si el huésped permite las notificaciones de la app
- [] Sin permiso, aparece un enlace a los ajustes del teléfono

#### Entregables
* * *
- [] La tarjeta con avisos activados, desactivados y sin permiso
##   

## Entrega a desarrollo
* * *
*   Mantén un registro de cambios si modificas componentes existentes
*   Documenta la lógica de UX o de producto que los diseños no muestran
*   Añade anotaciones de Figma Dev a los componentes o flujos afectados
````

### Bug report

````markdown
# FE - Guest - Búsquedas guardadas - Fechas perdidas

## Acerca de

---

Una búsqueda guardada pierde las fechas al reiniciar la app. El huésped tiene que elegirlas otra vez.

| Campo          | Valor     |
| -------------- | --------- |
| Frecuencia     | Siempre   |
| Gravedad       | Alta      |
| Plataforma     | iOS       |
| Dispositivo    | iPhone 17 |
| Versión del SO | 26.1      |

---

### Bug

---

**1. Comportamiento observado**

---

El campo de fechas está vacío. El lugar y los filtros siguen ahí.

Pasos para reproducir:
1. Guardar una búsqueda del 12 al 15 de marzo
2. Cerrar la app y volver a abrirla
3. Abrir la búsqueda guardada
4. Mirar el campo de fechas

---

**2. Comportamiento esperado**

---

El campo vuelve a mostrar del 12 al 15 de marzo, igual que al guardarla.

Lista de comprobación
- [] Causa encontrada
- [] Corrección aplicada
- [] El bug ya no se reproduce
- [] Sin regresiones
````

### Story

````markdown
# Guest - Búsqueda - Guardar una búsqueda

* * *
## Problema
* * *
Los huéspedes suelen buscar el mismo alojamiento durante varios días. La app no recuerda la búsqueda, así que escriben cada vez el lugar, las fechas y los filtros. Algunos lo dejan antes de reservar. Roamstay pierde esas reservas.
* * *
##   

## Solución
* * *
El huésped guarda una búsqueda con un toque desde los resultados. El lugar, las fechas y los filtros quedan juntos, y más tarde sigue donde lo dejó.

**Resultados esperados**
* * *
*   Los huéspedes recuperan una búsqueda anterior sin escribir nada
*   Más huéspedes vuelven a una búsqueda que ya habían empezado
* * *
##   

## Criterios de aceptación
* * *
Todos los criterios de aceptación de abajo deben cumplirse. Si alguno no se puede cumplir, coméntalo y ajusta el alcance.

1 ) **Una búsqueda guardada vuelve completa**
* * *
*   **Dado** un huésped que ha guardado una búsqueda de Oporto con dos filtros
*   **Cuando** abre esa búsqueda al día siguiente
*   **Entonces** la app muestra los resultados de Oporto con las mismas fechas
*   **Y** los dos filtros siguen activados
* * *
- [] _Mark as done, if the criteria are met_
````

### Epic

````markdown
# Epic - Guest - Búsquedas guardadas v1

* * *
## Acerca de
* * *
Con esta epic, el huésped puede guardar una búsqueda y volver a encontrarla. El trabajo se reparte en tres stories.

#### Problema
* * *
Quien busca alojamiento durante varios días empieza de cero cada vez.

**De ahí surgen estos problemas:**
*   Los huéspedes escriben una y otra vez las mismas fechas y los mismos filtros
*   Los huéspedes se pierden alojamientos nuevos que encajan con su búsqueda
####   

#### Objetivo
* * *
Un huésped prepara cada búsqueda una sola vez.

**Beneficios directos para los usuarios y Roamstay:**
*   Los huéspedes encuentran antes un alojamiento que les encaja
*   Más huéspedes vuelven a Roamstay para reservar
####   

#### Solución
* * *
Para llegar ahí, vamos a:
*   Permitir guardar y gestionar las búsquedas
*   Avisar al huésped cuando haya un alojamiento nuevo
* * *
##   

## Alcance
* * *
Cada story hija cubre una parte del ciclo de vida y tiene sus propios requisitos y criterios de aceptación.

#### Guardar y recuperar
* * *
*   Guest - Búsqueda - Guardar una búsqueda
*   Guest - Búsquedas guardadas - Gestionar las búsquedas guardadas

#### Avisos
* * *
*   Guest - Búsquedas guardadas - Aviso de alojamientos nuevos
* * *
##   

## Criterios de aceptación
* * *
Son resultados a nivel de lanzamiento.
Cada story hija incluye los criterios detallados de sus propias pantallas y estados.

1 ) **Un huésped nunca prepara dos veces la misma búsqueda**
* * *
*   **Dado** un huésped que ha guardado una búsqueda en el teléfono
*   **Cuando** inicia sesión en otro dispositivo
*   **Entonces** encuentra allí la misma búsqueda
*   **Y** no tiene que volver a poner fechas ni filtros
* * *
- [] _Mark as done, if the criteria are met_
````

### Doc

````markdown
# Guía rápida: cambiar el precio de una noche

* * *
> **Estado: comportamiento actual, verificado para la app `Host`**
* * *

## Resumen
* * *

Con esta guía cambias el precio de una sola noche sin tocar tu precio habitual. Viene bien en un festivo o cuando hay un evento cerca.
* * *

##   

## Procedimiento
* * *

### 1. Abre el calendario
* * *

Abre tu alojamiento en la app `Host` y toca **Calendario**. Elige la noche que quieres cambiar.
* * *

### 2. Pon el precio
* * *

Escribe el precio nuevo y toca **Guardar**. El calendario muestra el precio nuevo en esa noche.
* * *

###   

### Límites
* * *

*   **Reservas confirmadas:** Una reserva ya confirmada mantiene el precio anterior
*   **Descuento semanal:** El descuento por semana también se aplica al precio nuevo
````
