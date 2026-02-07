# .daan Folder — Technische Documentatie Plan

Eén uitgebreid Markdown-document schrijven dat precies uitlegt hoe een `.daan` folder werkt als operationele interface voor AI-agents, gebaseerd op de daadwerkelijke structuur in dit project.

---

## Scope

Het document wordt geschreven als `AGENT_FOLDER_GUIDE.md` in de `.daan` folder zelf, zodat elke agent die de folder leest direct begrijpt hoe het systeem werkt.

## Bronanalyse (afgerond)

Ik heb de volgende bestanden gelezen en geanalyseerd om de documentatie op feiten te baseren:

- `ARCHITECTURE.md` — Overzicht van 16 agents, 40 skills, 11 workflows
- `agents/orchestrator.md` — Multi-agent coördinatie, conflict resolution, boundary enforcement
- `agents/project-planner.md` — 4-fase workflow (Analysis → Planning → Solutioning → Implementation)
- `agents/frontend-specialist.md` — Voorbeeld van een specialist agent met frontmatter, skills-referenties, en domeinregels
- `rules/GEMINI.md` — Globale regels, tiered systeem (Tier 0/1/2), skill loading protocol, request classifier
- `skills/doc.md` — Uitleg over progressive disclosure, SKILL.md structuur
- `skills/tdd-workflow/SKILL.md` — Voorbeeld skill met frontmatter metadata
- `skills/architecture/SKILL.md` — Voorbeeld skill met references en selective reading
- `skills/behavioral-modes/SKILL.md` — Gedragsmodi en multi-agent patronen
- `workflows/orchestrate.md` — 2-fase orchestratie, parallel agent execution
- `workflows/plan.md` — Planning workflow met dynamic naming
- `workflows/create.md` — App creation workflow
- `workflows/debug.md` — Debug workflow

## Documentstructuur (volgt exact de gevraagde output-format)

### 1. OVERVIEW
- Definitie: `.daan` als operationele interface tussen mens/systeem en AI-agents
- Doel: contextoverdracht, rolscheiding, taakcoördinatie, progressive disclosure
- Kernprincipe: agents laden alleen wat ze nodig hebben (geen context-bloat)

### 2. CORE COMPONENTS
- **`ARCHITECTURE.md`** — Systeemkaart (agents, skills, workflows, statistieken)
- **`agents/`** — Rolspecifieke configuratiebestanden (frontmatter: name, description, tools, skills)
- **`skills/`** — Domeinkennis-modules (SKILL.md + optioneel scripts/, references/, assets/)
- **`workflows/`** — Slash-command procedures (frontmatter: description)
- **`rules/`** — Globale gedragsregels met tiered prioriteit (P0 > P1 > P2)
- Uitleg van frontmatter-formaat en hoe metadata werkt per component

### 3. RUNTIME WORKFLOW
- Stap-voor-stap: Request → Classify → Load Agent → Load Skills → Execute → Verify
- Skill Loading Protocol: progressive disclosure (alleen laden wat nodig is)
- Request Classifier tabel (QUESTION / SURVEY / SIMPLE CODE / COMPLEX CODE / DESIGN)
- 4-fase workflow voor complexe taken (Analysis → Planning → Solutioning → Implementation → Verification)
- Read → Understand → Apply principe

### 4. PARALLEL AGENT EXECUTION
- Orchestrator als coördinator
- Boundary enforcement: elke agent heeft eigen domein en file-ownership
- 2-fase orchestratie: Planning (sequentieel) → Implementation (parallel)
- Conflict resolution: same-file edits, agent disagreements
- Context passing: hoe context wordt doorgegeven tussen agents
- Minimum 3 agents bij orchestratie

### 5. BEST PRACTICES
- **Software development**: TDD-workflow, clean code, testing pyramid
- **Web development**: frontend-specialist patterns, design thinking, performance mandates
- **App development**: project type routing (mobile vs web vs backend)
- **Systeemarchitectuur**: architecture decision records, trade-off analysis, constraint-first approach
- Verification Phase (Phase X) met scripts

### 6. AGENT-LEVEL INTERPRETATION
- Samenvatting voor consumptie door een andere AI-agent
- Exacte instructies: wat te lezen bij activatie, hoe skills te laden, hoe boundaries te respecteren
- Deterministische beslisboom voor gedrag

## Constraints

- Nederlands als primaire taal (zoals gevraagd)
- Geen marketingtaal, geen vage termen
- Geen verwijzingen naar ChatGPT/OpenAI
- Gebaseerd op daadwerkelijke bestanden, niet op aannames
- Geen code tenzij strikt noodzakelijk voor illustratie

## Deliverable

| Item | Locatie |
|------|---------|
| Technische documentatie | `.daan/AGENT_FOLDER_GUIDE.md` |

## Geschatte omvang

~300-400 regels Markdown, volledig deterministisch, direct bruikbaar als operationele handleiding.
