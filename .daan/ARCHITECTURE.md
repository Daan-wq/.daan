# .daan Architecture

> **Version 2.0** — Modular AI Agent Toolkit

---

## 📋 Overview

.daan is a modular system consisting of:
- **21 Specialist Agents** — Role-based AI personas
- **50 Skills** — Domain-specific knowledge modules
- **17 Workflows** — Slash command procedures
- **6 Rules** — Always-on governance (GEMINI.md, hooks, policies)

---

## 🏗️ Directory Structure

```
.daan/
├── ARCHITECTURE.md          # This file
├── agents/                  # 21 Specialist Agents
├── skills/                  # 50 Skills (each with SKILL.md)
├── workflows/               # 17 Slash Commands
└── rules/                   # 6 Global Rules
```

---

## 🤖 Agents (21)

### Domain Specialists (16)

| Agent | Focus | Key Skills |
|-------|-------|------------|
| `orchestrator` | Multi-agent coordination | parallel-agents, behavioral-modes |
| `project-planner` | Discovery, task planning | brainstorming, plan-writing, architecture |
| `frontend-specialist` | Web UI/UX | frontend-design, react-patterns, tailwind-patterns |
| `backend-specialist` | API, business logic | api-patterns, nodejs-best-practices, database-design |
| `database-architect` | Schema, SQL | database-design, prisma-expert |
| `mobile-developer` | iOS, Android, RN | mobile-design |
| `game-developer` | Game logic, mechanics | game-development |
| `devops-engineer` | CI/CD, Docker | deployment-procedures, docker-expert |
| `security-auditor` | Security compliance | vulnerability-scanner, red-team-tactics |
| `penetration-tester` | Offensive security | red-team-tactics |
| `test-engineer` | Testing strategies | testing-patterns, tdd-workflow, webapp-testing |
| `debugger` | Root cause analysis | systematic-debugging |
| `performance-optimizer` | Speed, Web Vitals | performance-profiling |
| `seo-specialist` | Ranking, visibility | seo-fundamentals, geo-fundamentals |
| `documentation-writer` | Manuals, docs | documentation-templates |
| `explorer-agent` | Codebase analysis | — |

### Runtime Prompt Orchestrator Agents (5)

| Agent | Focus | Role in /prompt |
|-------|-------|-----------------|
| `intent-analyzer` | Parse user prompts → context_object | Fase 1 |
| `decision-scorer` | Score complexity → disclosure level | Fase 3 |
| `prompt-synthesizer` | Generate prompt contracts | Fase 5 |
| `task-scheduler` | DAG execution & binding | Fase 6 |
| `verifier` | Quality gate: lint, test, screenshot | Post-task |

---

## 🧠 Skills (50)

### Frontend & UI (5)
| Skill | Description |
|-------|-------------|
| `react-patterns` | React hooks, state, performance |
| `nextjs-best-practices` | App Router, Server Components |
| `tailwind-patterns` | Tailwind CSS v4 utilities |
| `frontend-design` | UI/UX patterns, design systems |
| `ui-ux-pro-max` | 50 styles, 21 palettes, 50 fonts |

### Backend & API (4)
| Skill | Description |
|-------|-------------|
| `api-patterns` | REST, GraphQL, tRPC |
| `nestjs-expert` | NestJS modules, DI, decorators |
| `nodejs-best-practices` | Node.js async, modules |
| `python-patterns` | Python standards, FastAPI |

### Database (3)
| Skill | Description |
|-------|-------------|
| `database-design` | Schema design, optimization |
| `prisma-expert` | Prisma ORM, migrations |
| `supabase-patterns` | Supabase Auth, RLS, Edge Functions, Realtime |

### Auth & Billing (3) ⭐ NEW
| Skill | Description |
|-------|-------------|
| `auth-patterns` | Clerk, NextAuth, Supabase Auth, RBAC, MFA |
| `billing-integration` | Stripe, Lemon Squeezy, subscriptions, webhooks |
| `saas-patterns` | Multi-tenancy, onboarding, feature flags |

### AI & Data (1) ⭐ NEW
| Skill | Description |
|-------|-------------|
| `ai-integration` | LLM APIs, streaming, RAG, embeddings |

### Email (1) ⭐ NEW
| Skill | Description |
|-------|-------------|
| `email-patterns` | Resend, React Email, transactional, sequences |

### TypeScript/JavaScript (1)
| Skill | Description |
|-------|-------------|
| `typescript-expert` | Type-level programming, performance |

### Cloud & Infrastructure (3)
| Skill | Description |
|-------|-------------|
| `docker-expert` | Containerization, Compose |
| `deployment-procedures` | CI/CD, deploy workflows |
| `server-management` | Infrastructure management |

### Testing & Quality (5)
| Skill | Description |
|-------|-------------|
| `testing-patterns` | Jest, Vitest, strategies |
| `webapp-testing` | E2E, Playwright |
| `tdd-workflow` | Test-driven development |
| `code-review-checklist` | Code review standards |
| `lint-and-validate` | Linting, validation |

### Security (2)
| Skill | Description |
|-------|-------------|
| `vulnerability-scanner` | Security auditing, OWASP |
| `red-team-tactics` | Offensive security |

### Architecture & Planning (4)
| Skill | Description |
|-------|-------------|
| `app-builder` | Full-stack app scaffolding (13 templates) |
| `architecture` | System design patterns |
| `plan-writing` | Task planning, breakdown |
| `brainstorming` | Socratic questioning |

### Mobile (1)
| Skill | Description |
|-------|-------------|
| `mobile-design` | Mobile UI/UX patterns |

### Game Development (1 + 10 sub-skills)
| Skill | Description |
|-------|-------------|
| `game-development` | Game logic, mechanics (2d, 3d, mobile, web, multiplayer, vr-ar, art, audio, design, pc) |

### SEO & Growth (2)
| Skill | Description |
|-------|-------------|
| `seo-fundamentals` | SEO, E-E-A-T, Core Web Vitals |
| `geo-fundamentals` | GenAI optimization |

### Shell/CLI (2)
| Skill | Description |
|-------|-------------|
| `bash-linux` | Linux commands, scripting |
| `powershell-windows` | Windows PowerShell |

### Orchestration & Runtime (6)
| Skill | Description |
|-------|-------------|
| `clean-code` | Coding standards (Global) |
| `behavioral-modes` | Agent personas |
| `parallel-agents` | Multi-agent patterns |
| `mcp-builder` | Model Context Protocol |
| `mcp-interface` | MCP abstractielaag, caching, fallback |
| `dag-builder` | DAG constructie, dependencies |

### Other (4)
| Skill | Description |
|-------|-------------|
| `documentation-templates` | Doc formats |
| `i18n-localization` | Internationalization |
| `performance-profiling` | Web Vitals, optimization |
| `systematic-debugging` | Troubleshooting |

### Internal (2)
| Skill | Description |
|-------|-------------|
| `dynamic-prompting` | MCP output → agent context vertaling |
| `prompt-contract` | Contract generatie & validatie |
| `preflight-checks` | 7-gate pre-executie validatie |

---

## 🔄 Workflows (17)

Slash command procedures. All available as `/command` in Windsurf.

### Build Workflows
| Command | Description |
|---------|-------------|
| `/website` | Design-first webdesign + Nano Banana preview + screenshot verificatie |
| `/webshop` | Alles van /website + Shopify API, cart, checkout |
| `/saas` | Alles van /website + auth, billing, dashboard, onboarding |
| `/api` | Schema-first API development + testing + docs |
| `/create` | Create new features |
| `/enhance` | Improve existing code |

### Design & Planning
| Command | Description |
|---------|-------------|
| `/brainstorm` | Socratic discovery |
| `/plan` | Task breakdown |
| `/creative-prod` | Full webdesign workflow (basis voor /website) |
| `/ui-ux-pro-max` | Design with 50 styles |

### Quality & Ops
| Command | Description |
|---------|-------------|
| `/test` | Generate and run tests |
| `/debug` | Debug issues |
| `/deploy` | Deploy application |
| `/review` | Code review |
| `/preview` | Preview changes |
| `/status` | Check project status |

### Orchestration
| Command | Description |
|---------|-------------|
| `/orchestrate` | Multi-agent coordination |
| `/prompt` | Runtime Prompt Orchestrator (6-fase pipeline) |

---

## 📏 Rules (6)

Always-on governance rules.

| Rule | Purpose |
|------|---------|
| `GEMINI.md` | Master config: skill loading, request classifier, tiers, scripts |
| `no-hardcoded-models.md` | Geen hardcoded AI modellen — runtime via MCP |
| `policy-layer.md` | PII, kosten, data residency constraints |
| `lint-on-edit.md` | Hook: auto-lint na code wijzigingen |
| `post-refactor-test.md` | Hook: auto-test na refactoring |
| `doc-on-schema-change.md` | Hook: auto-doc update na schema wijzigingen |

---

## 🎯 Skill Loading Protocol

```
User Request → Skill Description Match → Load SKILL.md
                                            ↓
                                    Read references/
                                            ↓
                                    Read scripts/
```

### Skill Structure

```
skill-name/
├── SKILL.md           # (Required) Metadata & instructions
├── scripts/           # (Optional) Python/Bash scripts
├── references/        # (Optional) Templates, docs
└── assets/            # (Optional) Images, logos
```

---

## 🌐 Cross-Platform Compatibility

.daan is designed to work across multiple agentic IDEs.

### Platform Adapters

```
.daan/adapters/
├── windsurf/       # .windsurf/ sync script + README
├── claude-code/    # CLAUDE.md + .claude/settings.json docs
└── gemini/         # GEMINI.md native usage docs
```

### Feature Compatibility Matrix

| Feature | Windsurf | Claude Code | Gemini |
|---------|----------|-------------|--------|
| Agent/Skill content | ✅ 100% | ✅ 100% | ✅ 100% |
| Rules (always-on) | ✅ `trigger: always_on` | ✅ Via `CLAUDE.md` | ✅ Via `GEMINI.md` |
| Workflows (slash commands) | ✅ Native `/command` | ⚠️ Manual activation | ⚠️ Manual activation |
| Hooks (lint, test, doc) | ⚠️ Soft (instruction) | ✅ Native hooks | ❌ Manual only |
| Sub-agent orchestration | ⚠️ Simulated (sequential) | ✅ Native Agent Tool | ⚠️ Simulated |
| Browser/screenshots | ✅ Native | ⚠️ MCP required | ⚠️ Limited |
| MCP integration | ✅ Native | ✅ Native | ⚠️ Gemini 2.0+ |

### Platform Config Files

| Platform | Main Config | Hooks Config | Location |
|----------|------------|--------------|----------|
| **Windsurf** | `.windsurf/rules/GEMINI.md` | `.windsurf/rules/lint-on-edit.md` etc. | `.windsurf/` |
| **Claude Code** | `CLAUDE.md` (project root) | `.claude/settings.json` | Project root |
| **Gemini** | `.daan/rules/GEMINI.md` | N/A (manual) | `.daan/rules/` |

---

## 📊 Statistics

| Metric | Value |
|--------|-------|
| **Total Agents** | 21 |
| **Total Skills** | 50 |
| **Total Workflows** | 17 |
| **Total Rules** | 6 |
| **App Templates** | 13 (in app-builder) |
| **Coverage** | Web, Mobile, SaaS, API, Games, AI |

---

## 🔗 Quick Reference

| Need | Agent | Key Skills |
|------|-------|------------|
| Website | `frontend-specialist` | react-patterns, nextjs-best-practices, tailwind-patterns |
| Webshop | `frontend-specialist` + `backend-specialist` | + billing-integration |
| SaaS | `orchestrator` → multiple agents | auth-patterns, billing-integration, saas-patterns |
| API | `backend-specialist` | api-patterns, nodejs-best-practices, auth-patterns |
| Mobile | `mobile-developer` | mobile-design |
| Database | `database-architect` | database-design, prisma-expert, supabase-patterns |
| Security | `security-auditor` | vulnerability-scanner |
| Testing | `test-engineer` | testing-patterns, webapp-testing |
| Debug | `debugger` | systematic-debugging |
| Plan | `project-planner` | brainstorming, plan-writing |
| AI Features | `backend-specialist` | ai-integration |
| Email | `backend-specialist` | email-patterns |
