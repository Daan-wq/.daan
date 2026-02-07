# Gemini / Antigravity Adapter

## Setup

Gemini IDEs lezen `GEMINI.md` als primaire configuratie. Dit bestand staat al in `.daan/rules/GEMINI.md`.

### Configuratie

| Bestand | Doel |
|---------|------|
| `.daan/rules/GEMINI.md` | Hoofdconfiguratie (native formaat) |
| `.daan/ARCHITECTURE.md` | Systeem overzicht |

### Gemini-specifieke features

- **GEMINI.md** — Native configuratieformaat, wordt automatisch geladen
- **Tiered priority** — P0 (GEMINI.md) > P1 (Agent .md) > P2 (SKILL.md)
- **Mode mapping** — plan/ask/edit modes native ondersteund

### Beperkingen

- **Geen hooks** — Geen event-driven trigger systeem. Hook-regels werken alleen als instructies
- **Geen slash commands** — Workflows moeten handmatig geactiveerd worden
- **Geen sub-agents** — Single-agent model (tenzij Agentspace/enterprise)
- **Beperkte MCP** — Alleen beschikbaar in Gemini 2.0+
- **Beperkte browser tools** — Afhankelijk van IDE versie

### Workflows activeren

Zeg tegen Gemini:

```
Lees en volg .daan/workflows/website.md
```

### Hooks simuleren

Gemini heeft geen hook systeem. Voeg deze instructie toe aan je prompt:

```
Na elke code-edit: run npx eslint --fix op het gewijzigde bestand.
Na elke refactoring: run npx tsc --noEmit en npm test.
Na schema wijzigingen: update relevante documentatie.
```
