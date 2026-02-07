---
name: prompt-contract
description: >
  Genereert en valideert prompt-contracts. Een contract is een gestandaardiseerd
  JSON-object dat alle instructies, constraints en validatiecriteria voor één
  agent-taak bevat. Gebruik in Fase 5 van de Runtime Prompt Orchestrator.
---

# Prompt Contract

Een prompt-contract is het centrale interface-object tussen planning en executie.
Het bevat alles wat een agent nodig heeft om een taak uit te voeren, zonder
hardcoded model- of techniekverwijzingen.

## Wanneer gebruiken

- Na DAG-constructie: elk DAG-node krijgt een eigen contract
- Bij single-task executie: één contract voor de hele taak
- Als validatie-referentie: preflight-checks valideert contracten vóór executie

## Contract Schema

```json
{
  "contract_id": "string — unieke identifier",
  "system_intent": "string — wat de agent moet bereiken",
  "constraints": {
    "max_tokens": "number — maximale output tokens",
    "latency_ms": "number — maximale verwachte latency",
    "cost_ceiling": "number — maximale kosten voor deze taak"
  },
  "expected_output_shape": "string | JSON schema — verwacht output formaat",
  "reasoning_depth": "shallow | standard | deep",
  "allowed_tools": ["string — tools die de agent mag gebruiken"],
  "validation_checks": [
    "string — post-hoc checks die op de output worden uitgevoerd"
  ],
  "mode": "plan | code | ask",
  "retry_policy": {
    "max_retries": "number — maximaal aantal pogingen",
    "backoff_ms": "number — wachttijd tussen pogingen"
  },
  "agent_mapping": {
    "agent": "string — welke agent dit contract uitvoert",
    "model": "string — runtime geselecteerd model (van MCP)",
    "skills": ["string — skills die worden geladen"],
    "timeout_ms": "number — maximale executietijd"
  }
}
```

## Generatie Regels

### Per Mode

| Mode | Contract-aanpassingen |
|---|---|
| `plan` | `reasoning_depth` = "deep", geen executie-tools in `allowed_tools`, output_shape = "markdown plan" |
| `code` | `expected_output_shape` = strict JSON/code schema, `validation_checks` bevat syntax-check |
| `ask` | `expected_output_shape` = "vrije tekst", interactie-markers toegestaan, `max_retries` = 0 |

### Per Disclosure Level

| Level | Contract-aanpassingen |
|---|---|
| 1 | `reasoning_depth` = "shallow", `retry_policy.max_retries` = 1 |
| 2 | `reasoning_depth` = "standard", `retry_policy.max_retries` = 2 |
| 3 | `reasoning_depth` = "standard", `retry_policy.max_retries` = 3, meerdere tools |
| 4 | `reasoning_depth` = "deep", `retry_policy.max_retries` = 3, self-eval in validation_checks |

## Validatie

### Structurele Validatie
- Contract MOET parseable zijn als valide JSON
- Alle verplichte velden aanwezig: `contract_id`, `system_intent`, `constraints`, `mode`
- **Acceptatiecriterium:** ≥90% van gegenereerde contracts is structureel valide

### Semantische Validatie
- `system_intent` is niet leeg en beschrijft een concrete actie
- `mode` matcht de `decision_result.preferred_mode`
- `agent_mapping.model` komt voor in `decision_result.allowed_models`
- `allowed_tools` bevat alleen tools die de agent daadwerkelijk heeft

### Cross-referentie Validatie
- `agent_mapping.agent` verwijst naar een bestaand agent-bestand
- `agent_mapping.skills` verwijzen naar bestaande skill-folders
- `validation_checks` zijn uitvoerbare checks (niet alleen beschrijvingen)

## Voorbeeld Contract

```json
{
  "contract_id": "task-001-contract",
  "system_intent": "Analyseer de bestaande codebase structuur en identificeer refactor-kandidaten",
  "constraints": {
    "max_tokens": 4000,
    "latency_ms": 30000,
    "cost_ceiling": 0.05
  },
  "expected_output_shape": "JSON array van refactor-kandidaten met bestandspad, reden en prioriteit",
  "reasoning_depth": "standard",
  "allowed_tools": ["Read", "Grep", "Glob"],
  "validation_checks": [
    "output is valide JSON array",
    "elk item heeft 'path', 'reason', 'priority' velden",
    "minstens 1 kandidaat geïdentificeerd"
  ],
  "mode": "code",
  "retry_policy": {
    "max_retries": 2,
    "backoff_ms": 1000
  },
  "agent_mapping": {
    "agent": "intent-analyzer",
    "model": "runtime — via MCP geselecteerd",
    "skills": ["clean-code", "architecture"],
    "timeout_ms": 60000
  }
}
```
