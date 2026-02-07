---
auto_execution_mode: 0
description: Runtime Prompt Orchestrator — Dynamische MCP-gestuurde prompt-generatie en DAG-gebaseerde taakdecompositie. Vervangt statische prompts door runtime-gegenereerde workflows.
---

# /prompt — Runtime Prompt Orchestrator

Dynamische orchestratie-workflow die een user request omzet naar een volledig
uitvoerplan met runtime-geselecteerde modellen, technieken en agent-configuraties.

**Kernprincipe:** Geen hardcoded modellen of technieken. Alles wordt runtime bepaald via MCP.

---

## Fase 1: Intent & Context Extractie

1. Activeer de `intent-analyzer` agent (lees `.daan/agents/intent-analyzer.md`)
2. Parse de user prompt + beschikbare IDE metadata
3. Produceer een `context_object`:
   ```json
   {
     "user_intent": "wat de gebruiker wil bereiken",
     "domain": "frontend | backend | fullstack | data | devops | design | general",
     "constraints": { "max_tokens": 4000, "latency_ms": 30000, "cost_ceiling": 1.00 },
     "output_shape": "code | markdown | json | mixed | freeform",
     "pii_level": "none | low | high",
     "latency_pref": "fast | balanced | thorough",
     "project_scope": "single | multi-task"
   }
   ```
4. **Validatie:** Alle verplichte velden aanwezig
   - Als incompleet → schakel naar Ask Mode, stel max 3 vragen

---

## Fase 2: Live Intelligence Resolution (MCP)

1. Activeer de `mcp-interface` skill (lees `.daan/skills/mcp-interface/SKILL.md`)
2. Construeer een MCP-query uit `context_object.domain` + `context_object.user_intent`
3. Call het actieve NotebookLM notebook via `notebook_query`
4. Normaliseer de response naar het interne schema:
   ```json
   {
     "recommended_models": [{ "name": "", "strengths": [], "limits": [], "cost_per_1k": 0 }],
     "techniques": [{ "name": "", "use_case": "", "confidence": 0.0 }],
     "freshness": "ISO timestamp",
     "confidence": 0.0,
     "sources": []
   }
   ```
5. **Fallback cascade:**
   - MCP succes + confidence ≥ 0.3 → gebruik response
   - MCP succes + confidence < 0.3 → probeer cache
   - MCP fout → probeer cache (< 24h)
   - Geen cache → safe baseline (generieke defaults, confidence 0.1)
   - Baseline niet toepasbaar → halt, meld aan gebruiker

---

## Fase 3: Task Classification & Decision Scoring

1. Activeer de `decision-scorer` agent (lees `.daan/agents/decision-scorer.md`)
2. Classificeer de taak:
   - **Type:** creatief | analytisch | transformationeel
   - **Modus:** single-shot | iteratief
   - **Tooling:** tool-heavy | reasoning-only
3. Bereken decision score:
   ```
   score = (intent_complexity × 0.30) + (mcp_confidence × 0.25)
         + (risk_pii × 0.25) + (project_scope × 0.20)
   ```
4. Bepaal resultaat:

   | Score | Level | Gedrag |
   |---|---|---|
   | 0.00–0.30 | 1 | Baseline, single model, lineair |
   | 0.31–0.50 | 2 | Prompt chains, enhanced selectie |
   | 0.51–0.70 | 3 | Parallel agents, DAG decomposition |
   | 0.71–1.00 | 4 | Adaptive retries, self-evaluation |

5. Selecteer mode:
   - **Plan:** Complexe multi-task OF level ≥ 3 → planner-first, geen directe executie
   - **Code:** Code output verwacht, lage PII → strict schema, deterministische output
   - **Ask:** Ambigue intent → interactief, incomplete outputs OK

---

## Fase 4: Planning & Decomposition (DAG)

> **Conditie:** Alleen bij disclosure_level ≥ 2 OF project_scope == "multi-task"

1. Activeer de `dag-builder` skill (lees `.daan/skills/dag-builder/SKILL.md`)
2. Decomponeer de intent naar subtaken (nodes)
3. Label afhankelijkheden:
   - **Hard:** downstream MOET wachten op upstream
   - **Soft:** downstream KAN starten, wordt later verrijkt
4. Valideer: DAG moet acyclisch zijn (topologische sort)
5. Bepaal execution_order: groepeer parallelle taken in batches
6. Bij disclosure_level == 1: degradeer naar lineaire chain

---

## Fase 5: Synthesis (Prompt Contracts + Agent Mapping)

1. Activeer de `prompt-synthesizer` agent (lees `.daan/agents/prompt-synthesizer.md`)
2. Laad skills: `prompt-contract` + `dynamic-prompting`
3. Per DAG-node (of single task), genereer een prompt_contract:
   ```json
   {
     "contract_id": "task-001-contract",
     "system_intent": "beschrijving van de taak",
     "constraints": { "max_tokens": 0, "latency_ms": 0, "cost_ceiling": 0 },
     "expected_output_shape": "formaat specificatie",
     "reasoning_depth": "shallow | standard | deep",
     "allowed_tools": [],
     "validation_checks": [],
     "mode": "plan | code | ask",
     "retry_policy": { "max_retries": 0, "backoff_ms": 0 },
     "agent_mapping": { "agent": "", "model": "runtime via MCP", "skills": [], "timeout_ms": 0 }
   }
   ```
4. Genereer agent_mapping: agent → model → skills → retries → timeouts
5. **Validatie:** ≥90% van contracts is structureel valide JSON

---

## Fase 5.5: Preflight Checks

1. Activeer de `preflight-checks` skill (lees `.daan/skills/preflight-checks/SKILL.md`)
2. Voer alle 7 gates uit:

   | Gate | Check | Bij falen |
   |---|---|---|
   | 1 | MCP data < 24h oud | Re-fetch of fallback |
   | 2 | Contracts: verplichte velden | Blokkeer + toon ontbrekende velden |
   | 3 | Totale kosten ≤ budget | Blokkeer + stel goedkoper alternatief voor |
   | 4 | PII ≤ policy maximum | Blokkeer + toon schending |
   | 5 | Modellen ∈ allowed list | Auto-vervang of blokkeer |
   | 6 | DAG is acyclisch | Blokkeer + toon cycle |
   | 7 | Mode-vereisten voldaan | Blokkeer + toon schending |

3. Bij falen van ANY gate: **blokkeer executie**, return gestructureerde faalreden

---

## Fase 6: Execution Binding

1. Activeer de `task-scheduler` agent (lees `.daan/agents/task-scheduler.md`)
2. Injecteer runtime values: user input, workspace pad, tool endpoints, credentials (refs)
3. Policy check tegen `.daan/rules/policy-layer.md`: PII, kosten, data residency
4. Start executie:
   - **Parallel** waar `parallelization_allowed` EN soft dependencies
   - **Sequentieel** bij hard dependencies of disclosure_level == 1
5. **Adaptive fallback bij problemen:**
   - Lage confidence output → voeg verifier-agent toe, verlaag parallellisatie
   - Task fout + retries over → stop bij hard dep, skip bij soft dep
   - Kosten > 80% budget → verlaag level, suggereer goedkopere modellen
6. Log complete `decision_trace`:
   ```json
   {
     "run_id": "uuid",
     "timestamp": "ISO 8601",
     "phases": {
       "intent": { "duration_ms": 0 },
       "mcp": { "confidence": 0.0, "fallback_used": "none" },
       "scoring": { "score": 0.0, "level": 1, "mode": "" },
       "dag": { "node_count": 0, "parallel_branches": 0 },
       "synthesis": { "contracts_generated": 0, "valid_pct": 0.0 },
       "preflight": { "passed": true },
       "execution": { "agents_invoked": 0, "total_cost": 0.0 }
     },
     "decision_reason": "waarom deze configuratie",
     "sources": ["MCP citaties"]
   }
   ```
7. Return eindresultaat aan gebruiker

---

## Referenties naar .daan bestanden

Deze workflow verwijst naar de volgende bestanden in `.daan/`:

**Agents:**
- `.daan/agents/intent-analyzer.md` — Fase 1
- `.daan/agents/decision-scorer.md` — Fase 3
- `.daan/agents/prompt-synthesizer.md` — Fase 5
- `.daan/agents/task-scheduler.md` — Fase 6

**Skills:**
- `.daan/skills/mcp-interface/SKILL.md` — Fase 2
- `.daan/skills/dag-builder/SKILL.md` — Fase 4
- `.daan/skills/dynamic-prompting/SKILL.md` — Fase 5
- `.daan/skills/prompt-contract/SKILL.md` — Fase 5
- `.daan/skills/preflight-checks/SKILL.md` — Fase 5.5

**Rules:**
- `.daan/rules/no-hardcoded-models.md` — Altijd actief
- `.daan/rules/policy-layer.md` — Fase 6 policy check
