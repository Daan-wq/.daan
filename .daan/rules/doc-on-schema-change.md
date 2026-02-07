---
trigger: always_on
---

# Doc on Schema Change — Automatische Documentatie Update

> **Hook-like rule** — Update documentatie wanneer database schemas of API contracts wijzigen.

## Wanneer

Na wijzigingen aan:
- Prisma schema bestanden (`schema.prisma`)
- Database migratie bestanden (`migrations/`)
- API route definities (`app/api/`, `pages/api/`)
- TypeScript type definities die API contracts beschrijven (`types/`)
- GraphQL schema bestanden (`.graphql`, `.gql`)

## Protocol

1. **Detecteer type wijziging:**

   | Gewijzigd bestand | Documentatie actie |
   |---|---|
   | `schema.prisma` | Update database schema docs, check of README klopt |
   | `migrations/*` | Log migratie in changelog als die bestaat |
   | `app/api/*` route handlers | Update API documentatie (endpoints, parameters) |
   | `types/*.ts` API contracts | Update type documentatie |

2. **Controleer of documentatie bestaat:**
   - Als `README.md` een API/schema sectie heeft → update die
   - Als `docs/` folder bestaat met relevante docs → update die
   - Als geen docs bestaan → meld aan gebruiker: "Schema gewijzigd maar geen docs gevonden. Wil je dat ik docs genereer?"

3. **Bij update:**
   - Houd bestaande documentatie-stijl aan
   - Voeg alleen gewijzigde onderdelen toe/bij
   - Markeer breaking changes duidelijk

## Uitzonderingen

- Niet triggeren bij commentaar-only wijzigingen in schema's
- Niet triggeren als de wijziging onderdeel is van een grotere task waar docs later worden geschreven
