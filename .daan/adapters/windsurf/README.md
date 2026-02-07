# Windsurf Adapter

## Setup

Windsurf leest configuratie uit `.windsurf/` in de project root.

### Automatische sync

Run het sync script om `.daan/` te synchroniseren naar `.windsurf/`:

```powershell
.\.daan\adapters\windsurf\sync.ps1
```

### Wat wordt gesynchroniseerd

| Bron | Doel | Type |
|------|------|------|
| `.daan/rules/*.md` | `.windsurf/rules/*.md` | Kopie (1:1) |
| `.daan/workflows/*.md` | `.windsurf/workflows/*.md` | Kopie (1:1) |

### Windsurf-specifieke features

- **`trigger: always_on`** — Frontmatter in rules, zorgt dat regels altijd actief zijn
- **`auto_execution_mode: 0`** — Frontmatter in workflows, voorkomt auto-executie
- **`/slash-commands`** — Workflows verschijnen automatisch als slash commands
- **`browser_preview`** — Natieve browser preview tool
- **`chrome-devtools` MCP** — Snapshots, screenshots, performance traces

### Beperkingen

- Geen echte sub-agents (single-agent: Cascade)
- Hooks zijn "soft" — instructies in system prompt, geen event-driven triggers
- Orchestratie is gesimuleerd (sequentieel agent .md lezen)
