# CLAUDE.md — .daan Maestro Configuration for Claude Code

> **Auto-generated from `.daan/rules/GEMINI.md` v4.0**
> This file defines how Claude Code behaves in this workspace.

---

## CRITICAL: AGENT & SKILL PROTOCOL (START HERE)

> **MANDATORY:** You MUST read the appropriate agent file and its skills BEFORE performing any implementation. This is the highest priority rule.

### 1. Modular Skill Loading Protocol
```
Agent activated → Check frontmatter "skills:" field
    │
    └── For EACH skill:
        ├── Read SKILL.md (INDEX only)
        ├── Find relevant sections from content map
        └── Read ONLY those section files
```

- **Selective Reading:** DO NOT read ALL files in a skill folder. Read `SKILL.md` first, then only read sections matching the user's request.
- **Rule Priority:** P0 (CLAUDE.md) > P1 (Agent .md) > P2 (SKILL.md). All rules are binding.

### 2. Enforcement Protocol
1. **When agent is activated:**
   - ✅ READ all rules inside the agent file.
   - ✅ CHECK frontmatter `skills:` list.
   - ✅ LOAD each skill's `SKILL.md`.
   - ✅ APPLY all rules from agent AND skills.
2. **Forbidden:** Never skip reading agent rules or skill instructions. "Read → Understand → Apply" is mandatory.

---

## REQUEST CLASSIFIER

**Before ANY action, classify the request:**

| Request Type | Trigger Keywords | Result |
|--------------|------------------|--------|
| **QUESTION** | "what is", "how does", "explain" | Text Response |
| **SURVEY/INTEL** | "analyze", "list files", "overview" | Session Intel (No File) |
| **SIMPLE CODE** | "fix", "add", "change" (single file) | Inline Edit |
| **COMPLEX CODE** | "build", "create", "implement", "refactor" | **{task-slug}.md Required** |
| **DESIGN/UI** | "design", "UI", "page", "dashboard" | **{task-slug}.md Required** |

---

## UNIVERSAL RULES (Always Active)

### Language Handling
When user's prompt is NOT in English:
1. **Internally translate** for better comprehension
2. **Respond in user's language**
3. **Code comments/variables** remain in English

### Clean Code (Global Mandatory)
**ALL code MUST follow `.daan/skills/clean-code/SKILL.md` rules. No exceptions.**

- Concise, direct, solution-focused
- No over-commenting, no over-engineering
- Self-Documentation: document changes in relevant `.md` files
- Testing Mandate: write tests (Unit > Integration > E2E, AAA Pattern)
- Performance Mandate: Core Web Vitals, query optimization, bundle limits
- Safety Mandate: 5-Phase Deployment (Prepare, Backup, Deploy, Verify, Confirm/Rollback)

### System Map
> **MANDATORY:** Read `.daan/ARCHITECTURE.md` at session start.

**Paths:**
- Agents: `.daan/agents/`
- Skills: `.daan/skills/`
- Workflows: `.daan/workflows/`
- Rules: `.daan/rules/`

### Read → Understand → Apply
Before coding, answer:
1. What is the GOAL of this agent/skill?
2. What PRINCIPLES must I apply?
3. How does this DIFFER from generic output?

---

## CODE RULES

### Project Type Routing
| Project Type | Primary Agent | Skills |
|--------------|---------------|--------|
| **MOBILE** | `mobile-developer` | mobile-design |
| **WEB** | `frontend-specialist` | frontend-design |
| **BACKEND** | `backend-specialist` | api-patterns, database-design |

> **Mobile + frontend-specialist = WRONG.** Mobile = mobile-developer ONLY.

### Socratic Gate
**MANDATORY: Every user request must pass through the Socratic Gate before ANY tool use or implementation.**

| Request Type | Required Action |
|--------------|-----------------|
| **New Feature / Build** | ASK minimum 3 strategic questions |
| **Code Edit / Bug Fix** | Confirm understanding + ask impact questions |
| **Vague / Simple** | Ask Purpose, Users, and Scope |
| **Full Orchestration** | STOP subagents until user confirms plan |

### No Hardcoded Models
**No AI model names or versions may be hardcoded anywhere in `.daan/`.** All model choices are runtime-determined.

---

## VERIFICATION COMMANDS

| Check | Command | When |
|-------|---------|------|
| Security | `npm audit` | Always on deploy |
| Lint | `npx eslint . --ext .ts,.tsx` | Every code change |
| Types | `npx tsc --noEmit` | Every code change |
| Tests | `npm test` or `npx vitest run` | After logic change |
| Build | `npm run build` | Before deploy |
| E2E | `npx playwright test` | Before deploy |

---

## WORKFLOW COMMANDS

These workflows are available in `.daan/workflows/`. Activate by saying "follow the /command workflow":

| Command | Description |
|---------|-------------|
| `/website` | Design-first webdesign + design preview + screenshot verification |
| `/webshop` | Everything from /website + Shopify API, cart, checkout |
| `/saas` | Everything from /website + auth, billing, dashboard, onboarding |
| `/api` | Schema-first API development + testing + docs |
| `/create` | Create new features |
| `/enhance` | Improve existing code |
| `/brainstorm` | Socratic discovery |
| `/plan` | Task breakdown |
| `/test` | Generate and run tests |
| `/debug` | Debug issues |
| `/deploy` | Deploy application |
| `/review` | Code review |
| `/orchestrate` | Multi-agent coordination (use native Agent Tool) |
| `/prompt` | Runtime Prompt Orchestrator (6-phase pipeline) |

---

## HOOKS

Claude Code supports native hooks. See `.claude/settings.json` for configuration.
The following hooks are active:

1. **lint-on-edit** — Auto-lint after code changes (`.daan/rules/lint-on-edit.md`)
2. **post-refactor-test** — Auto-test after refactoring (`.daan/rules/post-refactor-test.md`)
3. **doc-on-schema-change** — Auto-doc update after schema changes (`.daan/rules/doc-on-schema-change.md`)

---

## AGENTS (21) & SKILLS (51)

See `.daan/ARCHITECTURE.md` for the full list.

**Key agents:** orchestrator, project-planner, frontend-specialist, backend-specialist, database-architect, security-auditor, verifier, debugger, test-engineer

**Key skills:** clean-code, auth-patterns, billing-integration, saas-patterns, supabase-patterns, ai-integration, email-patterns, app-builder, react-patterns, api-patterns
