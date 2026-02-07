# Custom Instructions with AGENTS.md

> Bron: https://developers.openai.com/codex/guides/agents-md/

## Hoe Codex instructies ontdekt

Codex bouwt een instructie-chain bij het starten (eenmaal per run). Discovery volgt deze precedentie:

1. **Global scope:** In je Codex home directory (`~/.codex`), leest Codex `AGENTS.override.md` als dat bestaat. Anders leest het `AGENTS.md`. Maximaal één bestand op dit niveau.
2. **Project scope:** Vanaf de project root (typisch de Git root) loopt Codex naar je huidige werkdirectory. In elke directory checkt het: `AGENTS.override.md` → `AGENTS.md` → fallback namen. Maximaal één bestand per directory.
3. **Merge order:** Codex concateneert bestanden van root naar beneden. Bestanden dichter bij je huidige directory overschrijven eerdere guidance.

Codex slaat lege bestanden over en stopt wanneer de gecombineerde grootte `project_doc_max_bytes` bereikt (standaard 32 KiB).

## Global Guidance

Maak persistente defaults in je Codex home directory:

```bash
mkdir -p ~/.codex
```

`~/.codex/AGENTS.md`:
```markdown
## Working agreements
- Always run `npm test` after modifying JavaScript files.
- Prefer `pnpm` when installing dependencies.
- Ask for confirmation before adding new production dependencies.
```

Gebruik `~/.codex/AGENTS.override.md` voor tijdelijke globale overrides.

## Project Instructies (Layered)

Repository-level bestanden houden Codex op de hoogte van project-normen:

**Root `AGENTS.md`:**
```markdown
## Repository expectations
- Run `npm run lint` before opening a pull request.
- Document public utilities in `docs/` when you change behavior.
```

**Subdirectory overrides:** `services/payments/AGENTS.override.md`:
```markdown
## Payments service rules
- Use `make test-payments` instead of `npm test`.
- Never rotate API keys without notifying the security channel.
```

Override-bestanden in subdirectories hebben voorrang op root-level instructies.

## Fallback Filenames

Als je repo al een ander bestandsnaam gebruikt (bijv. `TEAM_GUIDE.md`), voeg het toe aan de fallback lijst in je Codex config:

```toml
# ~/.codex/config.toml
[project]
project_doc_fallback_filenames = ["TEAM_GUIDE.md", "CODING_STANDARDS.md"]
```

## Vergelijking met andere systemen

| Systeem | Instructie-bestand | Scope | Overschrijving |
|---|---|---|---|
| **Codex** | `AGENTS.md` / `AGENTS.override.md` | Global + per-directory | Override bestanden per directory |
| **Claude Code** | `CLAUDE.md` | Project root + subdirs | Latere bestanden winnen |
| **Gemini/Antigravity** | `.agent/rules/GEMINI.md` | Workspace | Tiered priorities (P0 > P1 > P2) |
| **Windsurf** | `.windsurf/rules/*.md` | Workspace + global | `trigger: always_on` frontmatter |
