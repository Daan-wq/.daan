---
description: Runtime Prompt Orchestrator — Neemt de user prompt, en output altijd 3 dingen: een gerefactorde prompt, model selectie, en agent+toolkit selectie. Voert de prompt NIET uit.
---

# /prompt — Runtime Prompt Orchestrator

**DOEL:** Neem de ruwe user prompt en produceer ALTIJD deze 3 outputs. Voer de prompt NIET uit.

**KRITIEK:** Je mag de user prompt NOOIT direct uitvoeren. Je ENIGE taak is de 3 outputs hieronder genereren en aan de gebruiker tonen. STOP daarna.

---

## Stap 1: Lees de agent-catalogus

// turbo
Lees het bestand `.daan/agents/` directory listing om te weten welke agents beschikbaar zijn.

Onthoud deze beschikbare agents voor stap 4:

| Agent | Domein |
|-------|--------|
| `backend-specialist` | Backend, API, server |
| `database-architect` | Database, schema, queries |
| `debugger` | Bug fixing, root cause |
| `devops-engineer` | CI/CD, deployment, infra |
| `documentation-writer` | Docs (alleen als gevraagd) |
| `explorer-agent` | Codebase discovery |
| `frontend-specialist` | React, Next.js, UI, Tailwind |
| `game-developer` | Unity, Godot, game logic |
| `mobile-developer` | React Native, Flutter, Expo |
| `orchestrator` | Multi-agent coördinatie |
| `penetration-tester` | Security testing |
| `performance-optimizer` | Profiling, optimalisatie |
| `project-planner` | Planning, roadmap |
| `security-auditor` | Auth, vulnerabilities |
| `seo-specialist` | SEO, meta tags |
| `test-engineer` | Tests, TDD, coverage |
| `verifier` | Output verificatie |

---

## Stap 2: Analyseer de user prompt

Analyseer de ruwe user prompt op deze dimensies (doe dit intern, niet outputten):

- **Intent:** Wat wil de gebruiker bereiken?
- **Domein:** frontend / backend / fullstack / data / devops / design / general
- **Complexiteit:** laag (single file fix) / midden (feature) / hoog (systeem/architectuur)
- **Output type:** code / markdown / json / mixed
- **Scope:** single-task / multi-task

---

## Stap 3: Genereer de 3 verplichte outputs

Toon de gebruiker het volgende blok in EXACT dit formaat. Vervang alle placeholders met echte waarden gebaseerd op de analyse uit stap 2.

### OUTPUT — Toon dit aan de gebruiker:

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🎯 /prompt — Orchestrator Output
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📝 GEREFACTORDE PROMPT
──────────────────────
[Herschrijf de user prompt als een duidelijke, gestructureerde instructie.
 Voeg toe wat impliciet was. Verwijder ambiguïteit.
 Structureer in: Doel, Context, Vereisten, Acceptatiecriteria.
 Dit is de prompt die je zou gebruiken om de taak uit te voeren.]

🤖 MODEL SELECTIE
──────────────────
Aanbevolen model: [modelnaam]
Reden: [1 zin waarom dit model past bij deze taak]
Alternatieven: [1-2 alternatieven met korte reden]

Selectiecriteria:
- Complexiteit: [laag/midden/hoog]
- Reasoning nodig: [ja/nee]
- Code-generatie: [ja/nee]
- Context window: [klein/groot vereist]

🛠️ AGENT & TOOLKIT SELECTIE
─────────────────────────────
Primary agent: [agent-naam] — [waarom]
Support agents: [agent-naam] — [waarom] (of "geen" als single-task)

Skills te laden:
- [skill-naam] — [waarom relevant]
- [skill-naam] — [waarom relevant]

Tools nodig: [Read, Write, Edit, Grep, Bash, etc.]

Execution mode: [single-shot / iteratief / plan-first]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Stap 4: STOP — Voer NIET uit

Na het tonen van de 3 outputs, STOP. Voer de prompt NIET uit.

Vraag de gebruiker:
> "Wil je dat ik deze prompt nu uitvoer met de geselecteerde configuratie? Of wil je iets aanpassen?"

Wacht op bevestiging voordat je verdergaat.

---

## Model Selectie Richtlijnen

Gebruik deze richtlijnen om het model te kiezen (pas aan op basis van wat beschikbaar is):

| Taaktype | Aanbevolen model | Reden |
|----------|-----------------|-------|
| Simpele code fix | Claude Sonnet / GPT-4o | Snel, goedkoop, voldoende |
| Complex systeem ontwerp | Claude Opus / o1-pro | Diep redeneren nodig |
| Frontend UI bouwen | Claude Sonnet / GPT-4o | Goede code-gen, snel |
| Debugging | Claude Sonnet | Sterk in code-analyse |
| Creatief schrijven | Claude Opus / GPT-4o | Creatieve capaciteit |
| Data analyse | GPT-4o / Claude Sonnet | Breed, analytisch |
| Security audit | Claude Opus | Grondig, veiligheid-gericht |
| Snelle vraag | Claude Haiku / GPT-4o-mini | Snel, goedkoop |

---

## Agent Selectie Richtlijnen

| Domein van de prompt | Primary agent | Typische support agents |
|---------------------|---------------|------------------------|
| Frontend/UI bouwen | `frontend-specialist` | `test-engineer`, `performance-optimizer` |
| Backend/API | `backend-specialist` | `database-architect`, `test-engineer` |
| Full-stack feature | `orchestrator` | `frontend-specialist`, `backend-specialist`, `test-engineer` |
| Bug fixen | `debugger` | `test-engineer` |
| Database werk | `database-architect` | `backend-specialist` |
| Deployment/infra | `devops-engineer` | `security-auditor` |
| Mobile app | `mobile-developer` | `test-engineer` |
| Security review | `security-auditor` | `penetration-tester` |
| Nieuw project plannen | `project-planner` | `orchestrator` |
| Performance issue | `performance-optimizer` | `debugger` |
| Game development | `game-developer` | `test-engineer` |
| Codebase verkennen | `explorer-agent` | geen |
| SEO optimalisatie | `seo-specialist` | `frontend-specialist` |
