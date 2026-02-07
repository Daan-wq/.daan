Doel

MCP alleen tijdens uitvoering (live dataset) aanroepen. Geen modellen/technieken hardcoden in prompts. MCP levert actuele aanbevelingen (models, technieken, limits, costs, strengths); de IDE gebruikt die aanbevelingen samen met zijn eigen agent-toolkit-data om de beste toolkit/agents te kiezen. Uitkomst: runtime gegenereerde prompt(s) → per taak voorstel voor agent-workflows, agents, skills en modelsuggesties.

Hoofdflow (fases)

1. Intent & context extractie
    - Parse user prompt + metadata. Bepaal intent, outputvorm, risico/PII, urgency, constraints.
    - Output: context-object (user_intent, domain, constraints, output_shape, pii_level, latency_pref).
2. Live intelligence resolution (MCP)
    - Call MCP met context-object en execution constraints.
    - MCP levert: recommended_models, techniques, costs, latencies, strengths, limits, freshness, confidence, sources.
3. Task classification (vóór decomposition)
    - Classificeer: creatief / analytisch / transformationeel; single-shot / iterative; tool-heavy / reasoning-only.
    - Stuurt decompositionstrategie en disclosure-level.
4. Planning & decomposition (alleen bij mega/ workflow)
    - Bouw dependency graph (DAG). Label edges: hard / soft dependency.
    - Voor elke subtaken: voorstel agents, skills, suggested_model (MCP → suggesties), expected IO, suggested_level.
5. Synthesis (prompt + agent/workflow/model/skills voorstel)
    - Genereer per taak een compact prompt-contract (intent, constraints, output schema, validation checks).
    - Produceer mapping agent → model → skills → retries → timeouts.
6. Execution binding
    - Injecteer runtime values (user input, dataset pointers, credentials, tool endpoints) in agent configs.
    - IDE evalueert en fine-tuned agent-toolkit selectie gebaseerd op het door de prompt geselecteerde AI-model.
    - Policy check (privacy, cost, residency) vóór uitvoering.

Progressive disclosure (intelligentie-niveaus)

- Level 1: baseline prompting + model selection + basic workflow
- Level 2: enhanced prompting (prompt-chains) + model + workflow
- Level 3: parallel agents + decomposition + model + workflow
- Level 4: adaptive retries + self-evaluation + model + workflow
    
    Systeem kiest level obv complexity, MCP confidence en risk.
    

Orchestrator, parallelisme & chronologie

- Gebruik dependency graph i.p.v. vaste volgorde.
- Harde afhankelijkheid = wacht; zachte afhankelijkheid = start & refine later.
- Scheduler beslist welke agents parallel kunnen; bewaakt “stability” (confidence/validation) vóór doorgeven.
- Adaptive fallback: bij lage confidence of fouten verandert orchestrator graph tijdelijk naar sequentieel of voegt verifier-agents toe.

Rol van prompt-chains

- Prompt-chains = lineaire special case van dependency graph.
- Relevante use cases: deterministische, eenvoudige of low-cost workflows.
- Niet verouderd — maar meestal automatisch afgeleid wanneer DAG lineair is.

Fallbacks & policy

- Als MCP faalt of lage confidence: fallback op laatste snapshot of safe baseline (bewezen modellen/technieken).
- Policy-layer kan MCP-advies overrulen (PII, cost ceilings, data residency).

Prompt contract (kort voorbeeld)

{ system_intent, constraints{max_tokens, latency_ms, cost_ceiling}, expected_output_shape, reasoning_depth, allowed_tools, validation_checks }

Observability & explainability

- Log: MCP request/response, decision_trace (why model X), orchestrator-plan, task outputs, validations.
- Decision_trace bevat: reason, confidence, sources, timestamp. Versioneer prompt/decision records.

V1 scope (aanbevolen minimale implementatie)

- Intent-extractor, MCP-call + basic mapper, Task-classifier, DAG-builder (hard/soft deps), Orchestrator (parallel/sequentieel), Prompt-contract generator, Execution binding, Basic logging & fallback baseline.
- Uitsluiten in V1: full adaptive learning loop, volledige level-4 zelfevaluatie.

Korte voorbeeldflow

1. User mega-prompt → intent-extractor.
2. MCP-call → actuele model/technique suggesties.
3. Task-classifier → analytic, iterative, tool-heavy.
4. Decompose → DAG (2 parallel research agents, planner hard-depends on research).
5. Synthesize prompt-contracts + assign agents/models.
6. IDE kiest beste agent-toolkit per model, orchestrator voert uit (parallel waar veilig).
7. Validatie, log/decision_trace, return resultaat.

Acceptatiecriteria (kort)

- Geen modellen hardcoded in prompts; MCP alleen runtime aangeroepen.
- Synthesizer produceert in ≥90% testcases valide prompt-contract + agent mapping.
- Orchestrator kan zowel paralleliseren als sequentiëren volgens unit tests.
- Fallback treedt in bij MCP error of lage confidence.

voeg toe:

1. Decision & scoring

Combineert:

intent-complexity score

MCP confidence

risico/PII

project-scope (single vs multi-task)

Output:

disclosure_level

preferred_mode

allowed_models (shortlist)

parallelization_allowed (true/false)

Dit maakt “het systeem kiest” deterministisch en testbaar.

1. Net vóór Execution binding.

Preflight checks voor validatie

1. Breid één zin uit in het plan:

Mode beïnvloedt:

welke agent-rollen actief zijn

of reasoning-heavy agents toegestaan zijn

of execution direct mag starten of eerst planning vereist is

Zo wordt:

plan-mode = planner-first, no execution

code-mode = strict schema, deterministic output

ask-mode = interactieve, incomplete outputs toegestaan

Dat maakt mode functioneel, niet cosmetisch.