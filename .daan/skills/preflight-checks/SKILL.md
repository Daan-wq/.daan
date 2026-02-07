---
name: preflight-checks
description: >
  Pre-executie validatie. Controleert MCP data freshness, contract integriteit,
  cost compliance, PII policy, DAG acycliciteit en mode-specifieke vereisten.
  Blokkeert executie bij falen. Quality gate tussen Fase 5 (Synthesis) en
  Fase 6 (Execution Binding).
---

# Preflight Checks

Quality gate die ALTIJD wordt uitgevoerd vóór execution binding.
Geen enkele taak mag starten zonder alle gates te passeren.

## Wanneer gebruiken

- Altijd na Fase 5 (Synthesis), vóór Fase 6 (Execution Binding)
- Bij elke re-run of retry van een workflow
- Na handmatige aanpassingen aan contracts of DAG

## 7 Gates

### Gate 1: MCP Data Freshness

```
CHECK: mcp_response.freshness < 24 uur geleden
PASS:  Doorgaan
FAIL:  Forceer MCP re-fetch via mcp-interface skill
       ALS re-fetch faalt → gebruik cache (log waarschuwing)
       ALS cache ook stale → gebruik baseline (log critical)
```

### Gate 2: Contract Integriteit

```
CHECK: Elk prompt_contract bevat alle verplichte velden:
       - contract_id
       - system_intent (niet leeg)
       - constraints (met max_tokens, latency_ms, cost_ceiling)
       - mode (plan | code | ask)
       - agent_mapping (met agent, model, skills)
PASS:  Alle contracts compleet
FAIL:  Blokkeer executie
       Toon: welke contracts, welke velden ontbreken
       Suggestie: "Regenereer contracts via prompt-synthesizer"
```

### Gate 3: Cost Compliance

```
CHECK: SOM(alle contract.constraints.cost_ceiling) ≤ workflow cost_ceiling
PASS:  Totale geschatte kosten binnen budget
FAIL:  Blokkeer executie
       Toon: totale kosten vs budget, welke contracts het duurst zijn
       Suggestie: "Vervang duurste model door goedkoper alternatief uit allowed_models"
```

### Gate 4: PII Policy

```
CHECK: context_object.pii_level ≤ policy-layer maximum
       ALS pii_level == "high":
         - Geen cloud-only modellen in agent_mapping
         - Geen PII in system_intent tekst
         - Logging-niveau = restricted
PASS:  PII constraints gerespecteerd
FAIL:  Blokkeer executie
       Toon: welke policy-schending, welk contract
       Suggestie: "Verwijder PII uit intent of gebruik PII-safe model subset"
```

### Gate 5: Model Validatie

```
CHECK: VOOR elk contract:
         contract.agent_mapping.model ∈ decision_result.allowed_models
PASS:  Alle modellen zijn goedgekeurd
FAIL:  Automatisch vervangen door dichtstbijzijnde allowed alternatief
       Log: "model_replaced", original, replacement
       ALS geen alternatief beschikbaar → blokkeer + meld
```

### Gate 6: DAG Acycliciteit

```
CHECK: Topologische sort op de DAG slaagt (geen cycles)
PASS:  DAG is valide acyclische graph
FAIL:  Blokkeer executie
       Toon: cycle-pad (welke nodes vormen de loop)
       Suggestie: "Splits node X in twee onafhankelijke taken"
```

### Gate 7: Mode-specifieke Validatie

```
CHECK per mode:

  plan-mode:
    ✓ Eerste node in execution_order is een planner/analyzer agent
    ✓ Geen executie-tools (Write, Edit, Bash) in eerste node
    ✓ Output verwacht een plan-document, geen code

  code-mode:
    ✓ expected_output_shape is strict (JSON schema of code-formaat)
    ✓ validation_checks bevat minstens één syntax/type check
    ✓ Deterministische output verwacht

  ask-mode:
    ✓ Interactie-punten gemarkeerd in contracts
    ✓ max_retries = 0 (geen automatische retry bij ask)
    ✓ Incomplete outputs zijn toegestaan

PASS:  Mode-vereisten voldaan
FAIL:  Blokkeer executie
       Toon: welke mode-vereiste geschonden, in welk contract
```

## Resultaat

```json
{
  "preflight_passed": true,
  "gates": {
    "freshness": { "passed": true },
    "contracts": { "passed": true },
    "cost": { "passed": true, "estimated_total": 0.15, "ceiling": 0.50 },
    "pii": { "passed": true },
    "models": { "passed": true, "replacements": 0 },
    "dag": { "passed": true },
    "mode": { "passed": true }
  },
  "blocked": false,
  "block_reasons": []
}
```

## Bij Falen

1. **Blokkeer executie** — geen enkele taak start
2. **Return faalreden** — gestructureerd per gate
3. **Suggestie voor correctie** — actionable fix per gate
4. **Log in decision_trace:**
   ```json
   {
     "phase": "preflight",
     "passed": false,
     "failed_gates": ["cost", "pii"],
     "block_reasons": ["Cost overschrijding: €0.72 > €0.50", "PII in contract-003 system_intent"],
     "timestamp": "ISO 8601"
   }
   ```
