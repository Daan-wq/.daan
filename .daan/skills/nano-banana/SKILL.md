---
name: nano-banana
description: Nano Banana image generator integratie voor design previews. Genereer snel website mockups, UI previews en design concepten vóór de bouwfase. Gebruik in /website, /webshop en /saas workflows.
allowed-tools: Read, Write, Bash
---

# Nano Banana — Design Preview Generator

> Genereer visuele design previews vóór de bouwfase zodat de gebruiker
> het ontwerp kan goedkeuren voordat er code wordt geschreven.

---

## Wanneer gebruiken

| Workflow | Fase | Doel |
|----------|------|------|
| `/website` | Phase 2.5 | Website design preview → user approval |
| `/webshop` | Phase 2.5 | Shop design preview (incl. product/cart pagina's) |
| `/saas` | Phase 2.5 | Dashboard + pricing + onboarding previews |
| Standalone | Op verzoek | Quick design concept voor feedback |

---

## Preview Protocol

### Stap 1: Design Brief Verzamelen

Voordat je een preview genereert, heb je nodig:
- **Sector/industrie** van het project
- **Kleurenpalet** (uit STYLE_LOCK of frontend-specialist beslissingen)
- **Layout type** (hero, grid, split, etc.)
- **Key content** (headlines, CTA tekst, sectie beschrijvingen)
- **Sfeer/emotie** (professioneel, speels, minimalistisch, luxe, etc.)

### Stap 2: Prompt Constructie

Bouw een gedetailleerde image prompt die bevat:
```
[layout type] website design for [sector/industrie],
[kleurenpalet beschrijving],
[sfeer/emotie],
showing [specifieke secties: hero, features, pricing, etc.],
[typografie stijl],
modern UI, clean design, high fidelity mockup
```

### Stap 3: Generatie & Review

1. Genereer de preview via Nano Banana
2. Presenteer aan de gebruiker
3. **WACHT** op feedback
4. Bij goedkeuring → leg design beslissingen vast in `STYLE_LOCK`
5. Bij afwijzing → pas prompt aan op basis van feedback, genereer opnieuw

---

## Pagina Types voor Preview

| Pagina | Wanneer | Prioriteit |
|--------|---------|------------|
| Homepage / Landing | Altijd | Must have |
| Product/dienst pagina | Bij /website, /webshop | Must have |
| Pricing pagina | Bij /saas | Must have |
| Dashboard | Bij /saas | Must have |
| Shop / product grid | Bij /webshop | Must have |
| Cart / checkout | Bij /webshop | Nice to have |
| Contact / over ons | Bij /website | Nice to have |

---

## Fallback

Als Nano Banana niet beschikbaar is:
1. Beschrijf het design in detail (tekst-based wireframe)
2. Gebruik ASCII/Markdown wireframe als alternatief
3. Verwijs naar vergelijkbare bestaande websites als referentie
4. Ga door naar build met gebruiker's goedkeuring op basis van beschrijving

---

## 🔗 Gerelateerde Skills

| Skill | Relatie |
|-------|---------|
| `@[skills/frontend-design]` | Design systeem, STYLE_LOCK |
| `@[skills/ui-ux-pro-max]` | 50 stijlen, paletten, fonts |
