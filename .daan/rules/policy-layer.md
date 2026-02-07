---
trigger: always_on
---

# Policy Layer — Privacy, Kosten & Data Residency

> **P0 REGEL** — Overschrijft MCP-adviezen wanneer policy-grenzen worden overschreden.

## Prioriteitsvolgorde

```
Policy-layer > MCP-advies > Agent-voorkeur > Default
```

De policy-layer kan elk MCP-advies overrulen als dat nodig is voor compliance.

## 1. PII & Privacy

| PII Level | Toegestane acties | Restricties |
|---|---|---|
| `none` | Alle modellen, alle technieken | Geen |
| `low` | Alle modellen, logging beperkt | Geen PII in decision_trace |
| `high` | Alleen goedgekeurde modellen, geen externe calls | Geen PII in logs, geen cloud-only modellen |

### PII Detectie

De `intent-analyzer` agent markeert PII-niveau op basis van:
- Persoonsnamen, emailadressen, telefoonnummers
- API keys, wachtwoorden, tokens
- Financiële gegevens, BSN/ID-nummers
- Medische of juridische informatie

## 2. Kostenplafonds

| Scope | Default ceiling | Overschrijding |
|---|---|---|
| Per agent-call | Geen vast plafond | Waarschuwing bij > 2× gemiddelde |
| Per workflow-run | Gedefinieerd in `context_object.constraints.cost_ceiling` | Blokkeer executie |
| Per sessie | Geen vast plafond (V1) | Logging only |

### Cost Tracking

- De `task-scheduler` houdt een running total bij per run
- Som van geschatte agent-costs wordt vergeleken met `cost_ceiling` in preflight
- Bij overschrijding: blokkeer executie, toon overschrijding, stel goedkoper alternatief voor

## 3. Data Residency

| Constraint | Actie |
|---|---|
| EU-only data | Blokkeer modellen zonder EU-endpoint |
| On-premise vereist | Blokkeer alle cloud-modellen |
| Geen restricties | Alle MCP-gesuggereerde modellen toegestaan |

### Enforcement

- Data residency constraints worden geëxtraheerd door `intent-analyzer`
- De `preflight-checks` skill valideert compliance vóór executie
- Bij schending: executie geblokkeerd, faalreden gelogd

## 4. Fallback bij Policy-schending

```
Policy-schending gedetecteerd
  │
  ├── PII-schending     → Degradeer naar PII-safe model subset
  ├── Cost-overschrijding → Stel goedkoper model/technique voor
  ├── Residency-schending → Gebruik alleen lokale/EU-modellen
  │
  └── Geen oplossing mogelijk → Blokkeer executie + meld aan gebruiker
```
