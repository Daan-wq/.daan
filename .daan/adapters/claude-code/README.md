# Claude Code Adapter

## Setup

Claude Code leest configuratie uit `CLAUDE.md` in de project root en `.claude/settings.json`.

### Bestanden

| Bestand | Doel | Gegenereerd uit |
|---------|------|-----------------|
| `CLAUDE.md` | Hoofdconfiguratie (equivalent van GEMINI.md) | `.daan/rules/GEMINI.md` |
| `.claude/settings.json` | Hooks + permissions | `.daan/rules/lint-on-edit.md`, `post-refactor-test.md` |

### Claude Code-specifieke features

- **Natieve Agent Tool** — Echte sub-agents (Explore, Plan, General-purpose)
- **Echte hooks** — `post_tool_call` hooks in `.claude/settings.json` (event-driven, niet instructie-gebaseerd)
- **MCP support** — Configureerbaar in settings
- **Custom slash commands** — Via `CLAUDE.md` sectie "WORKFLOW COMMANDS"

### Workflows activeren

Claude Code heeft geen natief slash command systeem zoals Windsurf. Activeer workflows door te zeggen:

```
Volg de /website workflow uit .daan/workflows/website.md
```

Of korter:
```
/website
```
(Claude Code herkent dit als het in CLAUDE.md staat)

### Hooks

De volgende hooks zijn actief via `.claude/settings.json`:

1. **lint-on-edit** — `npx eslint --fix` na elke code-edit
2. **post-refactor-test** — `npx tsc --noEmit` na elke edit (type checking)
3. **doc-on-schema-change** — Via CLAUDE.md instructie (geen native hook equivalent)

### Beperkingen

- Geen natieve browser tools (gebruik MCP of Playwright)
- Geen visuele design preview (Nano Banana moet via extern tool)
- CLI-based interface (geen GUI zoals Windsurf)
