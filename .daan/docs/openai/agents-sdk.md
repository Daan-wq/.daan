# Multi-Agent Workflows met Codex + Agents SDK

> Bron: https://developers.openai.com/codex/guides/agents-sdk/

## Overzicht

Codex CLI kan worden blootgesteld als een MCP server en georkestreerd met de OpenAI Agents SDK. Dit maakt deterministische, auditeerbare workflows mogelijk die schalen van één agent naar een complete software delivery pipeline.

## Codex als MCP Server

```python
from agents.mcp import MCPServerStdio

async with MCPServerStdio(
    name="Codex CLI",
    params={"command": "npx", "args": ["-y", "codex", "mcp-server"]},
    client_session_timeout_seconds=360000,
) as codex_mcp_server:
    # Agents kunnen nu Codex tools gebruiken
    ...
```

## Single-Agent Workflow

Twee agents: een Designer die een brief schrijft en een Developer die implementeert:

```python
developer_agent = Agent(
    name="Game Developer",
    instructions="You are an expert in building simple games...",
    mcp_servers=[codex_mcp_server],
)

designer_agent = Agent(
    name="Game Designer",
    instructions="Come up with an idea for a game...",
    handoffs=[developer_agent],  # Hand-off naar developer
)

await Runner.run(designer_agent, "Implement a fun new game!")
```

**Key pattern:** `handoffs=[]` — agents geven werk door aan andere agents.

## Multi-Agent Workflow

Een volledig team met gated hand-offs:

### Rollen

| Agent | Verantwoordelijkheid | Deliverables |
|---|---|---|
| **Project Manager** | Coördinatie, file tracking, gating checks | REQUIREMENTS.md, TEST.md, AGENT_TASKS.md |
| **Designer** | UI/UX spec, wireframes | /design/design_spec.md |
| **Frontend Developer** | Page structure, game logic | /frontend/index.html, styles.css |
| **Backend Developer** | API endpoints | /backend/server.js |
| **Tester** | Test plan, verificatie scripts | /tests/TEST_PLAN.md |

### Hand-off Protocol

```
PM → Designer (na REQUIREMENTS.md + AGENT_TASKS.md)
  → Wacht op design_spec.md
Designer → PM
PM → Frontend + Backend (parallel, na design_spec.md)
  → Wacht op index.html + server.js
Frontend → PM
Backend → PM
PM → Tester (na alle artifacts)
Tester → PM (project complete)
```

### Gating Checks

De PM verifieert dat vereiste bestanden bestaan vóór elke hand-off:
- Stap 1 → 2: `design_spec.md` moet bestaan
- Stap 2 → 3: `index.html` EN `server.js` moeten bestaan
- Als iets ontbreekt: vraag de verantwoordelijke agent om het te leveren

### Tracing

Elke workflow produceert een trace die je kunt reviewen achteraf. Dit maakt debugging en auditing mogelijk.

## Relevantie voor .daan Architectuur

| OpenAI Pattern | .daan Equivalent |
|---|---|
| `Agent()` met instructions | `.daan/agents/*.md` met frontmatter |
| `handoffs=[]` | DAG edges (hard/soft dependencies) |
| `mcp_servers=[]` | `.daan/skills/mcp-interface/` |
| `Runner.run()` | `task-scheduler` agent |
| AGENTS.md instructies | `.daan/rules/` + GEMINI.md |
| Gated hand-offs | `preflight-checks` skill |
