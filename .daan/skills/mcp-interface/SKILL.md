---
name: mcp-interface
description: >
  Abstractielaag voor MCP (NotebookLM) calls. Handelt queries, response
  parsing, caching en fallback af. Gebruik wanneer actuele model-adviezen,
  technieken of kosteninformatie nodig zijn. Kerninfrastructuur van de
  Runtime Prompt Orchestrator.
---

# MCP Interface

Abstractielaag tussen de orchestrator en externe MCP-servers (primair: NotebookLM).
Alle live intelligence resolution loopt via deze skill.

## Wanneer gebruiken

- Actuele model-adviezen ophalen (namen, kosten, limieten, sterke punten)
- Prompting-technieken opvragen met confidence scores
- Kosten- en latency-informatie voor model-selectie
- Elke situatie waar **runtime** data nodig is over AI-modellen of technieken

## Query Constructie

Vertaal het `context_object` naar een MCP-compatibele query:

1. **Zoekterm samenstellen:**
   - Combineer `context_object.domain` + `context_object.user_intent`
   - Voorbeeld: domain="frontend", intent="build dashboard" → query="best AI models and prompting techniques for frontend dashboard development 2026"

2. **Constraints meegeven als filter:**
   - `cost_ceiling` → filter dure modellen
   - `latency_pref` → prioriteer snelle vs grondige modellen
   - `pii_level` → filter modellen zonder privacy-compliance

3. **Query uitvoeren:**
   - Primair: `notebook_query` tool met het actieve NotebookLM notebook
   - Parameters: `notebook_id` uit configuratie, `query` uit stap 1

## Response Schema (intern)

Normaliseer elke MCP-response naar dit interne schema:

```json
{
  "recommended_models": [
    {
      "name": "string — modelnaam zoals door MCP geretourneerd",
      "strengths": ["string — waar het model goed in is"],
      "limits": ["string — bekende beperkingen"],
      "cost_per_1k": "number — geschatte kosten per 1000 tokens"
    }
  ],
  "techniques": [
    {
      "name": "string — techniek naam (bijv. chain-of-thought)",
      "use_case": "string — wanneer toepassen",
      "confidence": "number 0.0–1.0 — MCP confidence in deze aanbeveling"
    }
  ],
  "freshness": "ISO 8601 timestamp — wanneer data laatst bijgewerkt",
  "confidence": "number 0.0–1.0 — overall confidence van de response",
  "sources": ["string — bronvermelding/citatie uit NotebookLM"]
}
```

## Caching Strategie

1. **Na elke succesvolle MCP-call:** sla response op als snapshot
   - Locatie: `.daan/skills/mcp-interface/cache/last_snapshot.json`
   - Metadata: timestamp, query, confidence
2. **TTL:** 24 uur — snapshot ouder dan 24 uur wordt als stale beschouwd
3. **Cache-hit:** Als dezelfde domain+intent combinatie binnen TTL opnieuw wordt gevraagd, gebruik cache

## Fallback Cascade

```
Stap 1: MCP live call
  │
  ├── SUCCES + confidence ≥ 0.3 → Gebruik response, update cache
  │
  ├── SUCCES + confidence < 0.3 → Log "low_confidence"
  │   └── Probeer cache (stap 2)
  │
  └── FOUT (timeout, auth, network) → Log "mcp_call_failed"
      └── Probeer cache (stap 2)

Stap 2: Cache lookup
  │
  ├── Cache < 24h → Gebruik cache, log "cache_fallback"
  │
  └── Cache > 24h of niet aanwezig → Stap 3

Stap 3: Safe baseline
  │
  ├── Gebruik generieke defaults:
  │   - Models: "gebruik het model met de beste prijs/kwaliteit-verhouding
  │     voor de gegeven taak, zoals gesuggereerd door de IDE"
  │   - Techniques: "pas de standaard prompting-strategie toe
  │     die past bij het taaktype (single-shot voor simpel, chain voor complex)"
  │   - Confidence: 0.1 (lage confidence markering)
  │
  └── Log: "safe_baseline_fallback", timestamp, original_error

Stap 4: Halt
  └── Als zelfs baseline niet toepasbaar → blokkeer executie, meld aan gebruiker
```

## Logging

Elke MCP-interactie wordt gelogd in de `decision_trace`:

```json
{
  "phase": "mcp_resolution",
  "query": "string",
  "response_confidence": 0.0,
  "fallback_used": "none | cache | baseline | halt",
  "duration_ms": 0,
  "timestamp": "ISO 8601"
}
```
