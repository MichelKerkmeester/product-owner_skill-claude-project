---
title: "Product Owner - Examples - Task - DS Variables"
description: "Instantiates the per-app DS ticket in the ClickUp format the team ships: About, a Summary of what is added and updated, the token files, a Requirements checklist for that app's file, and a Changelog with NEW and UPDATED labels, one bold sub-heading per group and each old value on an indented second line."
contextType: general
importance_tier: normal
trigger_phrases: ["ds variables task example", "worked task example"]
version: 0.17.0.4
---

# DS - Variables - v1.2.1 - Partner - Frosted Glass, App Store Button & Radio Update

## About

* * *

The Partner App reads its design tokens from `barter-ds-variables.css`.
This task lands v1.2.1 there and checks the new frosted glass, the App Store button sizes and two border updates on the Partner App.

#### Summary

* * *

ADDED
*   5 frosted glass backgrounds in subsection 6.3 `FROSTED GLASS`: Brand CTA, Primary and Secondary, and State Negative and Positive
*   5 frosted glass borders, one per Brand and State glass
*   49 App Store button size tokens, 7 in every size

UPDATED
*   The selected radio border moves from `border-brand-darker` to `border-brand-dark`, a lighter petrol
*   `border-brand-lightest` moves from `sage-200` to `sage-100`, a lighter sage
*   The frosted glass border comment now names the 1.5px default and the Figma width profile
*   Nothing is removed

#### **Variables**

* * *

[barter-ds-variables--v1.2.1.ts](clickup-attachment-url)

[barter-ds-variables--v1.2.1.css](clickup-attachment-url)

##   

## Requirements

* * *

#### **Update the CSS token file**

* * *

Apply v1.2.1 on top of v1.2.0: 59 new tokens, no removals and 2 changed values.
Nothing is renamed or removed, so no existing screen loses a value.
- [] The 5 new backgrounds added to section 6.3 `FROSTED GLASS`, after the Dark Mode backgrounds
- [] The 5 new borders added to the frosted glass `BORDER` group, after `--bg-frosted-glass-border-dark`
- [] A `BUTTON APP STORE` group added before `BUTTON LABELED ICON` in all 7 sizes
- [] `--input-border-radio-set` set to `var(--border-brand-dark)`
- [] `--border-brand-lightest` set to `var(--shades-sage-100)`
- [] Check each Brand and State glass surface: tinted background, 1.5px border, `--bg-frosted-glass-blur` applied
- [] Check an App Store button in every size against Figma
- [] Check a selected radio: the border is `#02393e`
- [] Check a lightest brand border: it is `#e5eeeb`
##   

## Changelog

* * *

#### 1\. **Effects - Frosted Glass Brand & State**

* * *

Figma now has five coloured glass styles: Brand CTA, Primary and Secondary, and State Negative and Positive. Each tints the glass with its button colour and takes a border in the matching button full-border colour. The existing blur and shadow tokens stay shared.

Every glass border is 1.5px by default, and a component may set another width or opacity for its use case. In Figma the stroke uses a width profile, so it tapers and is not 1.5px on every edge. A CSS border cannot taper, so 1.5px is the uniform stand-in.

**NEW**

* * *

**Frosted Glass - Brand - CTA**
*   `--bg-frosted-glass-border-brand-cta`: `1.5px solid rgba(55, 12, 31, 0.25)`
*   `--bg-frosted-glass-brand-cta`: `radial-gradient(50% 50% at 50% 50%, rgba(255, 255, 255, 0.02) 80%, rgba(135, 42, 83, 0.02) 100%), radial-gradient(50% 50% at 50% 50%, rgba(187, 56, 126, 0.60) 50%, rgba(171, 47, 109, 0.60) 100%), rgba(187, 56, 126, 0.80)`

**Frosted Glass - Brand - Primary**
*   `--bg-frosted-glass-border-brand-primary`: `1.5px solid rgba(1, 35, 38, 0.50)`
*   `--bg-frosted-glass-brand-primary`: `radial-gradient(50% 50% at 50% 50%, rgba(255, 255, 255, 0.02) 80%, rgba(1, 35, 38, 0.02) 100%), radial-gradient(50% 50% at 50% 50%, rgba(2, 57, 62, 0.60) 0%, rgba(1, 41, 45, 0.60) 50%), rgba(2, 57, 62, 0.80)`

**Frosted Glass - Brand - Secondary**
*   `--bg-frosted-glass-border-brand-secondary`: `1.5px solid rgba(199, 219, 213, 0.50)`
*   `--bg-frosted-glass-brand-secondary`: `radial-gradient(50% 50% at 50% 50%, rgba(255, 255, 255, 0.02) 80%, rgba(2, 57, 62, 0.02) 100%), radial-gradient(50% 50% at 50% 50%, rgba(223, 235, 231, 0.60) 50%, rgba(214, 229, 223, 0.60) 100%), rgba(223, 235, 231, 0.80)`

**Frosted Glass - State - Negative**
*   `--bg-frosted-glass-border-state-negative`: `1.5px solid rgba(117, 3, 0, 0.50)`
*   `--bg-frosted-glass-state-negative`: `radial-gradient(50% 50% at 50% 50%, rgba(255, 255, 255, 0.02) 80%, rgba(127, 13, 10, 0.02) 100%), radial-gradient(50% 50% at 50% 50%, rgba(180, 18, 14, 0.40) 50%, rgba(156, 16, 12, 0.40) 100%), rgba(180, 18, 14, 0.80)`

**Frosted Glass - State - Positive**
*   `--bg-frosted-glass-border-state-positive`: `1.5px solid rgba(5, 60, 4, 0.35)`
*   `--bg-frosted-glass-state-positive`: `radial-gradient(50% 50% at 50% 50%, rgba(255, 255, 255, 0.02) 80%, rgba(24, 94, 23, 0.02) 100%), radial-gradient(50% 50% at 50% 50%, rgba(36, 138, 35, 0.40) 50%, rgba(30, 116, 29, 0.40) 100%), rgba(30, 116, 29, 0.80)`
####   

#### 2\. **Size - Button App Store**

* * *

A new App Store button size group, `--size-{scale}-button-app-store-*`. It holds `content-gap`, `padding-bottom`, `padding-top`, `padding-left`, `padding-right`, `size-icon` and `size-container`. Top and bottom padding match, and so do left and right.

**NEW**

* * *

**Extra Small**
*   Gap: `0.375rem`
*   Padding top and bottom: `0.125rem`
*   Padding left and right: `0.5rem`
*   Icon: `1.5rem`
*   Container: `2.5rem`

**Small**
*   Gap: `0.375rem`
*   Padding top and bottom: `0.25rem`
*   Padding left and right: `0.5rem`
*   Icon: `1.75rem`
*   Container: `3rem`

**Base**
*   Gap: `0.5rem`
*   Padding top and bottom: `0.25rem`
*   Padding left and right: `0.625rem`
*   Icon: `2rem`
*   Container: `3rem`

**Large**
*   Gap: `0.5rem`
*   Padding top and bottom: `0.5rem`
*   Padding left and right: `0.75rem`
*   Icon: `2.5rem`
*   Container: `3.5rem`

**Extra Large**
*   Gap: `0.5rem`
*   Padding top and bottom: `0.75rem`
*   Padding left and right: `1rem`
*   Icon: `3rem`
*   Container: `4rem`

**Display**
*   Gap: `0.625rem`
*   Padding top and bottom: `1rem`
*   Padding left and right: `1.25rem`
*   Icon: `4rem`
*   Container: `5rem`

**Display Large**
*   Gap: `0.625rem`
*   Padding top and bottom: `1.25rem`
*   Padding left and right: `1.5rem`
*   Icon: `5rem`
*   Container: `6rem`
####   

#### 3\. **Input - Radio Border**

* * *

The border of a selected radio is a step lighter.

**UPDATED**

* * *

*   `--input-border-radio-set`: `var(--border-brand-dark)`
    (was `var(--border-brand-darker)`), `#02393e` (was `#01292d`)

####   

#### 4\. **Border - Brand Lightest**

* * *

The lightest brand border is a step lighter.

**UPDATED**

* * *

*   `--border-brand-lightest`: `var(--shades-sage-100)`
    (was `var(--shades-sage-200)`), `#e5eeeb` (was `#dfebe7`)
