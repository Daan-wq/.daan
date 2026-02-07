---
name: dynamic-prompting
description: >
  Vertaalt MCP-output naar bruikbare context voor agents. Combineert live
  model-adviezen met taakclassificatie om optimale prompting-strategieën te
  bepalen. Kernvaardigheid van de Runtime Prompt Orchestrator. Gebruik wanneer
  MCP-data moet worden omgezet naar agent-instructies.
---

# Dynamic Prompting

Kernvaardigheid die de brug slaat tussen ruwe MCP-intelligence en
actionable agent-context. Geen enkele agent ontvangt rechtstreeks MCP-data;
alles loopt via deze vertaallaag.

## Wanneer gebruiken

- Na een succesvolle MCP-call (of fallback) in Fase 2
- Als input voor de `decision-scorer` agent (Fase 3)
- Als input voor de `prompt-synthesizer` agent (Fase 5)
- Wanneer model- of techniek-selectie nodig is voor een specifieke taak

## Vertaalproces (3 stappen)

### Stap 1: Model Filtering

Filter `mcp_response.recommended_models` op basis van constraints:

```
INPUT: mcp_response.recommended_models + context_object.constraints

VOOR elk model in recommended_models:
  ALS model.cost_per_1k > constraints.cost_ceiling:
    → VERWIJDER (te duur)
  ALS latency_pref == "fast" EN model bekend als traag:
    → VERLAAG ranking
  ALS pii_level == "high" EN model geen privacy-compliance:
    → VERWIJDER (policy-schending)

SORTEER op: relevance_to_task × (1 / cost_per_1k)
OUTPUT: ranked_models[]
```

### Stap 2: Technique Matching

Match `mcp_response.techniques` op het taaktype:

```
INPUT: mcp_response.techniques + decision_result.task_modus

MATCHING TABEL:
  single-shot  → zero-shot, few-shot, direct prompting
  iteratief    → chain-of-thought, tree-of-thought, step-by-step
  tool-heavy   → ReAct, tool-use prompting, function calling

VOOR elke technique in techniques:
  ALS technique.use_case MATCHT task_modus:
    ALS technique.confidence ≥ level_threshold:
      → TOEVOEGEN aan matched_techniques[]

LEVEL THRESHOLDS:
  Level 1 → confidence ≥ 0.7 (alleen hoge zekerheid)
  Level 2 → confidence ≥ 0.5
  Level 3 → confidence ≥ 0.3
  Level 4 → confidence ≥ 0.1 (experimenteel toegestaan)

OUTPUT: matched_techniques[]
```

### Stap 3: Context Assembly

Combineer gefilterde modellen en technieken tot een bruikbaar `agent_context`:

```
INPUT: ranked_models[] + matched_techniques[] + decision_result.disclosure_level

REASONING DEPTH MAPPING:
  Level 1 → "shallow"       (directe antwoorden, geen uitleg)
  Level 2 → "standard"      (beknopte redenering)
  Level 3 → "standard"      (+ chain-of-thought indien beschikbaar)
  Level 4 → "deep"          (+ self-evaluation stap)

OUTPUT → agent_context:
{
  "primary_model": "ranked_models[0].name",
  "fallback_model": "ranked_models[1].name of 'IDE default'",
  "technique": "matched_techniques[0].name",
  "reasoning_depth": "shallow | standard | deep",
  "confidence": "laagste confidence van model + technique",
  "source_citations": ["MCP bronvermeldingen"]
}
```

## Output Schema

```json
{
  "primary_model": "string — eerste keuze model (runtime bepaald)",
  "fallback_model": "string — backup model bij falen primary",
  "technique": "string — prompting-techniek voor deze taak",
  "reasoning_depth": "shallow | standard | deep",
  "confidence": "number 0.0–1.0 — gecombineerde confidence",
  "source_citations": ["string — bronnen uit NotebookLM"]
}
```

## Edge Cases

| Situatie | Gedrag |
|---|---|
| Geen modellen na filtering | Gebruik fallback_model = "IDE default", log waarschuwing |
| Geen matching techniques | Gebruik "direct prompting" als safe default |
| Confidence = 0 | Markeer als "unverified", voeg extra validation_check toe |
| Meerdere gelijke top-modellen | Kies goedkoopste, log alternatieven |

## Relatie met andere skills

- **Leest van:** `mcp-interface` (MCP response data)
- **Levert aan:** `decision-scorer` (agent_context voor scoring)
- **Levert aan:** `prompt-synthesizer` (agent_context voor contract generatie)
- **Respecteert:** `policy-layer` (PII en cost constraints)
