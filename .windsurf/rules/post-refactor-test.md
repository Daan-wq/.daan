---
trigger: always_on
---

# Post-Refactor Test — Automatische Test Verificatie

> **Hook-like rule** — Runt tests automatisch na refactoring operaties.

## Wanneer

Na ELKE refactoring actie, waaronder:
- Bestandsnaam wijzigingen (rename)
- Functie/klasse verplaatsingen
- Import pad wijzigingen
- Structurele code reorganisatie
- Meerdere bestanden tegelijk gewijzigd in dezelfde commit

## Protocol

1. **Identificeer test framework:**

   | Project Type | Test Command | Fallback |
   |---|---|---|
   | Next.js / React | `npm run test` of `npx jest` | `npx vitest run` |
   | Node.js | `npm test` | `npx jest` |
   | Python | `pytest` | `python -m unittest` |

2. **Run relevante tests:**
   - Als er specifieke testbestanden zijn voor de gewijzigde code → run alleen die
   - Als geen specifieke tests → run de volledige test suite
   - Bij TypeScript: run ook `npx tsc --noEmit` voor type checking

3. **Bij falen:**
   - Rapporteer welke tests falen en waarom
   - Toon de relevante error output
   - Suggereer fix als de oorzaak duidelijk is (bijv. ontbrekende import)

4. **Bij succes:** Bevestig kort: "Tests passed na refactor"

## Uitzonderingen

- Niet triggeren bij pure documentatie-wijzigingen (alleen `.md` bestanden)
- Niet triggeren bij configuratie-wijzigingen (tenzij test-config)
