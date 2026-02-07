# OpenAI Codex — Overzicht

> Bron: https://openai.com/index/introducing-codex/

## Wat is Codex?

Codex is een cloud-based software engineering agent die meerdere taken parallel kan afhandelen, aangedreven door het codex-1 model. Ontwikkelaars kunnen gelijktijdig meerdere agents deployen om onafhankelijk coderingstaken af te handelen.

## Kernfuncties

- **Parallel task execution:** Meerdere agents werken gelijktijdig aan verschillende taken
- **Sandbox environment:** Elke taak draait in een geïsoleerde omgeving
- **Code reading & writing:** Agents kunnen je volledige codebase lezen en wijzigingen voorstellen
- **Test execution:** Agents kunnen tests runnen en resultaten verifiëren
- **Mid-turn steering:** Stuur berichten terwijl Codex werkt om gedrag bij te sturen

## CLI Features

- `npx codex` — Start Codex in de terminal
- `codex mcp-server` — Draai als MCP server voor integratie met Agents SDK
- `--ask-for-approval never` — Volledig autonoom draaien
- `--sandbox workspace-write` — Sandbox met schrijftoegang

## AGENTS.md Systeem

Codex gebruikt `AGENTS.md` bestanden voor project-instructies:
- **Global:** `~/.codex/AGENTS.md`
- **Per directory:** `AGENTS.md` of `AGENTS.override.md`
- **Cascade:** Bestanden worden geconcateneerd van root naar werkdirectory

Zie `agents-md.md` voor gedetailleerde documentatie.

## Agents SDK Integratie

Codex kan als MCP server draaien en georkestreerd worden via de OpenAI Agents SDK:
- Multi-agent workflows met hand-offs
- Gated checkpoints tussen agents
- Volledige tracing voor auditing

Zie `agents-sdk.md` voor gedetailleerde documentatie.

## Vergelijking met andere agent-systemen

| Feature | Codex | Claude Code | Gemini Agent | Windsurf Cascade |
|---|---|---|---|---|
| **Parallel agents** | ✅ Cloud-based | ✅ Agent Teams | ❌ Sequentieel | ❌ Sequentieel |
| **Sandbox** | ✅ Per-task | ✅ Permissions | ✅ Sandboxing | ❌ |
| **Instructies** | AGENTS.md | CLAUDE.md | .agent/rules/ | .windsurf/rules/ |
| **MCP** | ✅ Server mode | ✅ Client | ✅ Client | ✅ Client |
| **Hand-offs** | ✅ SDK | ✅ Subagents | ❌ | ❌ |
| **Skills** | Via AGENTS.md | SKILL.md | SKILL.md | Via workflows |
