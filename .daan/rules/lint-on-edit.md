---
trigger: always_on
---

# Lint on Edit — Automatische Code Quality Check

> **Hook-like rule** — Simuleert een post-edit hook in Windsurf via always_on trigger.

## Wanneer

Na ELKE code-wijziging in source directories (`src/`, `app/`, `components/`, `lib/`, `pages/`, `utils/`).

## Protocol

1. **Detecteer taal** van het gewijzigde bestand:

   | Extensie | Linter | Fix Command |
   |---|---|---|
   | `.ts`, `.tsx`, `.js`, `.jsx` | ESLint | `npx eslint --fix <file>` |
   | `.py` | Ruff | `ruff check --fix <file>` |
   | `.css`, `.scss` | Stylelint | `npx stylelint --fix <file>` |
   | `.json` | Prettier | `npx prettier --write <file>` |
   | `.md` | — | Geen linting |

2. **Run de linter** op het gewijzigde bestand met `--fix` flag
3. **Bij fouten die niet auto-fixbaar zijn:**
   - Rapporteer de issues aan de gebruiker
   - Toon: bestandsnaam, regelnummer, foutbeschrijving
   - Suggereer fix als mogelijk
4. **Bij succes:** Geen output nodig (stille pass)

## Uitzonderingen

- Geen linting op bestanden in `node_modules/`, `.next/`, `dist/`, `build/`
- Geen linting op configuratiebestanden (`*.config.js`, `*.config.ts`) tenzij expliciet gevraagd
- Geen linting tijdens planningsfase (alleen bij daadwerkelijke code-edits)

## Afhankelijkheden

Bouwt voort op de `lint-and-validate` skill in `.daan/skills/lint-and-validate/`.
