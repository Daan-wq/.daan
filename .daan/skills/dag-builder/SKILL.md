---
name: dag-builder
description: >
  Bouwt Directed Acyclic Graphs (DAGs) voor taakdecompositie. Labelt edges
  als hard/soft dependencies. Valideert acycliciteit. Gebruik bij multi-task
  decomposition in Fase 4 van de Runtime Prompt Orchestrator.
---

# DAG Builder

Bouwt dependency graphs voor complexe taken die uit meerdere subtaken bestaan.
De DAG bepaalt executievolgorde, parallellisatie-mogelijkheden en fallback-paden.

## Wanneer gebruiken

- Multi-task decomposition (disclosure_level ≥ 2)
- Taken met meerdere onafhankelijke of afhankelijke stappen
- Wanneer parallellisatie-potentieel moet worden beoordeeld
- Niet nodig bij disclosure_level == 1 (lineaire chain)

## Node Structuur

Elke subtaak wordt een node in de DAG:

```json
{
  "task_id": "string — unieke identifier (bijv. 'task-001')",
  "description": "string — wat deze subtaak moet opleveren",
  "suggested_agent": "string — welke agent dit uitvoert",
  "suggested_skills": ["string — skills die de agent nodig heeft"],
  "suggested_model": "string — model uit mcp_response (niet hardcoded)",
  "expected_input": "string | JSON schema — wat de taak verwacht",
  "expected_output": "string | JSON schema — wat de taak oplevert",
  "suggested_level": "1–4 — disclosure level voor deze specifieke taak",
  "dependency_type": "root | hard | soft"
}
```

## Edge Types

### Hard Dependency
- **Definitie:** Downstream taak MOET wachten tot upstream compleet is
- **Reden:** Output van A is verplichte input voor B
- **Symbool:** `A ──hard──▶ B`
- **Voorbeeld:** "Analyseer codebase" ──hard──▶ "Genereer refactor-plan"

### Soft Dependency
- **Definitie:** Downstream taak KAN starten zonder upstream, maar wordt verbeterd met upstream output
- **Reden:** Output van A is nuttig maar niet essentieel voor B
- **Symbool:** `A ──soft──▶ B`
- **Voorbeeld:** "Research best practices" ──soft──▶ "Schrijf implementatie"

## Constructie Algoritme

```
INPUT: context_object + decision_result + mcp_response

1. DECOMPOSE intent naar subtaken
   - Analyseer user_intent op logische stappen
   - Elk onafhankelijk werkpakket → aparte node

2. LABEL dependencies
   VOOR elke node-paar (A, B):
     ALS B.expected_input VEREIST A.expected_output:
       → Edge: A ──hard──▶ B
     ALS B.expected_input PROFITEERT van A.expected_output:
       → Edge: A ──soft──▶ B
     ANDERS:
       → Geen edge (parallel uitvoerbaar)

3. VALIDEER acycliciteit
   - Voer topologische sort uit
   - ALS cycle gedetecteerd:
     → Rapporteer cycle-pad
     → Stel oplossing voor (splits conflicterende node)

4. BEPAAL execution order
   - Groepeer nodes zonder onderlinge dependencies → parallel batch
   - Hard deps → strikt sequentieel
   - Soft deps → start parallel, merge later

5. OUTPUT: DAG als JSON
```

## DAG Output Schema

```json
{
  "dag_id": "string",
  "nodes": [
    { "task_id": "...", "...": "..." }
  ],
  "edges": [
    {
      "from": "task_id",
      "to": "task_id",
      "type": "hard | soft"
    }
  ],
  "execution_order": [
    ["task-001", "task-002"],
    ["task-003"],
    ["task-004", "task-005"]
  ],
  "parallel_branches": 2,
  "total_nodes": 5
}
```

De `execution_order` is een array van arrays: elke inner array bevat taken die parallel kunnen draaien.

## Level-gebaseerde Degradatie

| Disclosure Level | DAG Gedrag |
|---|---|
| Level 1 | DAG degradeert naar lineaire chain (geen parallellisatie) |
| Level 2 | DAG met zachte parallellisatie (max 2 branches) |
| Level 3 | Volledige DAG met parallel branches |
| Level 4 | Volledige DAG + verifier-nodes na elke branch |

## Validatie Regels

1. **Acycliciteit:** Topologische sort moet slagen
2. **Bereikbaarheid:** Elke node moet bereikbaar zijn vanuit minstens één root-node
3. **Completeness:** Elke node heeft `task_id`, `description`, `suggested_agent`
4. **Dependency consistency:** Hard-dep targets mogen niet voor hun source staan
