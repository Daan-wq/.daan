---
trigger: always_on
---

# Geen Hardcoded Modellen

> **P0 REGEL** — Geldt voor alle agents, skills en workflows in dit project.

## Kernprincipe

**Geen enkel AI-model, modelnaam, of modelversie mag hardcoded worden in prompts, agent-configuraties of workflow-instructies.**

Alle modelkeuzes worden **runtime** bepaald via de MCP-interface (Live Intelligence Resolution).

## Wat WEL mag

- Verwijzen naar model-categorieën: "een reasoning-model", "een snel model", "een code-model"
- MCP-response data gebruiken: `mcp_response.recommended_models[0].name`
- Fallback naar generieke beschrijvingen: "het model met de laagste latency uit de MCP-suggesties"
- Safe baseline referenties in `.daan/skills/mcp-interface/cache/` (alleen als absolute fallback)

## Wat NIET mag

- Hardcoded modelnamen in prompts (bijv. "gebruik GPT-4", "gebruik Claude Sonnet")
- Statische model-lijsten in agent frontmatter
- Vaste model-versienummers in workflow-stappen
- Technieken koppelen aan specifieke modellen zonder MCP-validatie

## Handhaving

- **Grep-check:** `grep -r` op `.daan/` mag 0 resultaten opleveren voor hardcoded modelnamen
- **Review-gate:** Elke PR/wijziging aan `.daan/` wordt gecontroleerd op dit principe
- **Runtime-only:** MCP wordt alleen aangeroepen tijdens uitvoering, nooit tijdens configuratie
