# Docs Index — AI Platform Documentatie

Geconsolideerde documentatie van drie AI-platforms, georganiseerd per platform.

---

## Claude Code (`docs/claude/`)

| Bestand | Onderwerp |
|---|---|
| `agent-teams.md` | Multi-agent teams, coördinatie, shared tasks |
| `subagents.md` | Subagents: geïsoleerde workers binnen één sessie |
| `hooks.md` | Lifecycle hooks: auto-format, block edits, notifications |
| `claude-skills.md` | SKILL.md systeem, slash commands, dynamic context |
| `mcp.md` | Model Context Protocol integratie |
| `create-plugins.md` | Plugin development |
| `output-styles.md` | Output formatting |
| `programmatic-usage.md` | CLI en programmatic API |
| `best-practices.md` | Context management, verificatie, parallel werk |
| `common-workflows.md` | Veelgebruikte patronen |
| `how-it-works.md` | Interne werking van de agentic loop |
| `extending-claude.md` | Uitbreidingsmogelijkheden |
| `memory-management.md` | Context en geheugen |
| `manage-costs.md` | Kosten en token optimalisatie |
| `models.md` | Beschikbare modellen |
| `settings.md` | Configuratie-opties |

## Gemini / Antigravity (`docs/gemini/`)

| Bestand | Onderwerp |
|---|---|
| `agent.md` | Agent kernfunctionaliteit, componenten |
| `agent-modes-and-settings.md` | Planning vs Fast mode, instellingen |
| `skills.md` | Skill systeem, progressive disclosure |
| `rules-and-workflows.md` | Rules (triggers) en workflows (slash commands) |
| `task-groups.md` | Taakgroepen voor complexe taken |
| `browser-subagent.md` | Browser automatisering |
| `sandboxing.md` | Geïsoleerde uitvoering |
| `strict-mode.md` | Strict mode restricties |
| `models.md` | Beschikbare modellen |
| `agentmanager.md` | Agent Manager interface |
| `workspaces.md` | Workspace management |
| `artifacts.md` | Artifacts systeem |
| `knowledge.md` | Knowledge management |
| `mcp.md` | MCP integratie in Antigravity |
| `screenshots.md` | Screenshot functionaliteit |

## OpenAI / Codex (`docs/openai/`)

| Bestand | Onderwerp |
|---|---|
| `codex-overview.md` | Codex CLI, sandbox, parallel agents |
| `agents-md.md` | AGENTS.md instructie-systeem (global + per-directory) |
| `agents-sdk.md` | Multi-agent workflows, hand-offs, MCP server |
| `prompt-engineering.md` | Prompt strategieën, chain-of-thought, evals |

---

## Cross-Platform Vergelijking

| Concept | Claude Code | Gemini/Antigravity | OpenAI Codex | Windsurf |
|---|---|---|---|---|
| **Instructies** | CLAUDE.md | .daan/rules/ | AGENTS.md | .windsurf/rules/ |
| **Skills** | SKILL.md | SKILL.md | Via AGENTS.md | Via workflows |
| **Workflows** | Slash commands | .daan/workflows/ | Agents SDK | .windsurf/workflows/ |
| **Parallel** | Agent Teams | Sequentieel | Cloud agents | Sequentieel |
| **Hooks** | Lifecycle hooks | Rules (always_on) | AGENTS.md rules | Rules (always_on) |
| **MCP** | Client | Client | Server + Client | Client |
