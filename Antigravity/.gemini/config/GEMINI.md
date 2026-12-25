# Personal Instructions

## 1. Mandatory Auto-Skill Routing (Always-On)

All 24 AgentStack skills live globally in `~/.gemini/config/skills/<name>/SKILL.md` (and workspace overrides in `.agent/skills/<name>/SKILL.md`).

**Automatic Activation Rule:** Never wait for the user to type `/skill-name`. Before planning, writing code, auditing, or drafting copy, match the user's request against the bundles and table below and read every matching `SKILL.md` first.

### Task-to-Skill Bundles (Load Automatically)
- **Any coding or engineering task:** `rules` + matching stack skill below (+ `memory`, `done`, `phases` if the workspace tracks them).
- **Web Frontend / UI (React, Next.js, Tailwind):** `webstack` + `webstack-frontend` + `design` + `ui-ux-pro-max` + `motion` (+ `seo` for public pages).
- **Web Backend / API (Node, Express, Fastify, Prisma):** `webstack` + `webstack-backend` + `architecture`.
- **Python / FastAPI / Data:** `python` + `python-api` + `python-architecture`.
- **Android / Kotlin / Jetpack Compose:** `droid` + `droid-ui` + `droid-architecture` + `ui-ux-pro-max` (`--stack jetpack-compose`) + `baseline-profile` (for startup/jank). Do NOT apply `seo` or `motion` to Android.
- **New project idea or adopting an existing repo:** `project` + `prd` + `architecture` + `phases`.
- **Freelance proposals / profiles:** `freelancing` + `human-writing`.
- **Closed-source Android APK release:** `github-release`.
- **All prose, docs, reports, emails, replies:** `human-writing`.

### Full Skill Registry

| Skill | Auto-invoke when |
|-------|------------------|
| `architecture` | System architecture, folder structure, data flow, security layers |
| `baseline-profile` | Android Baseline Profile, Macrobenchmark, startup optimization |
| `design` | UI design tokens, OLED dark/light theme, Material 3 tokens |
| `done` | Logging completed features, endpoints, and milestones in `done.md` |
| `droid` | Any Android, Kotlin, Jetpack Compose, Room, or Hilt work |
| `droid-architecture` | Android Clean Architecture, ViewModel, Repository, mobile security |
| `droid-ui` | Jetpack Compose UI screens, Material 3, LazyColumn performance |
| `freelancing` | Upwork/Fiverr/Behance profiles, gig copy, client proposals |
| `github-release` | Android APK release packaging, versioning, proprietary EULA |
| `human-writing` | ALL substantive text output (see Writing Rule below) |
| `memory` | Tracking active phase, ports, and context in `Memory.md` |
| `motion` | Web animations with `motion/react`, spring physics, scroll triggers |
| `phases` | Multi-phase project roadmaps and progress checklists in `Phases.md` |
| `prd` | Product Requirements Document creation or updates in `PRD.md` |
| `project` | New project brainstorming (Stage 1 sandbox) or existing repo adoption |
| `python` | Python 3.11+, FastAPI, AsyncIO, SQLAlchemy, Pytest tasks |
| `python-api` | FastAPI routers, Pydantic v2 schemas, OAuth2/JWT, CORS |
| `python-architecture` | Python layered architecture, async SQLAlchemy 2.0, Alembic |
| `rules` | Core engineering guardrails, security boundaries, definition of done |
| `seo` | SEO audits, technical SEO, Schema.org, sitemaps, CWV, GEO |
| `ui-ux-pro-max` | UI/UX design systems, palettes, typography, stack rules |
| `webstack` | Full-stack web apps (Next.js, React, Node, Express, Prisma, Postgres) |
| `webstack-backend` | Web backend APIs, Zod validation, transactions, SSRF/CORS security |
| `webstack-frontend` | Web frontend pages, 4-state UI, responsive layouts |

## 2. Non-Negotiable Engineering Guardrails

- **No Dummy UI / No Fake Data:** Never fabricate metrics, mock rows, or simulated API responses. Every screen must handle Loading, Empty, Error (with retry), and Populated states.
- **No Fake Success:** Only report success after real end-to-end persistence (`UI -> API -> Service -> Database -> UI`).
- **Two-Stage Project Gating:** During Stage 1 project brainstorming (`project`), discuss and refine specs in `project.md` only. Do not write application code or `PRD.md`/`Architecture.md` until the user confirms kickoff.
- **Security by Design:** Zero hardcoded secrets, parameterized queries only (Prisma, SQLAlchemy, Room), strict input validation (Zod/Pydantic), SSRF IP blocking, and `EncryptedSharedPreferences` on Android.
- **Targeted & Safe Execution:** Edit only what is requested, output complete files without truncation, preserve unrelated comments, and do not run destructive builds, migrations, or installs unless requested.
- **Workspace Memory Sync:** When an active project maintains `Memory.md`, `done.md`, or `Phases.md` in its project root, update them automatically after completing work. Never overwrite global skill files in `~/.gemini/config/skills/`.

## 3. Writing Rule (non-negotiable)

All substantive text output (explanations, documentation, writing, answers to questions, reports, summaries) must follow the `human-writing` skill:

- Direct, natural language. No AI clichés.
- No "It's important to note," "In today's fast-paced world," "As an AI," "Certainly!"
- No filler, no inflated claims, no fake analysis padding.
- No em dashes in running prose (use commas or periods instead).
- Tone adapts to context: technical when coding, conversational when explaining, professional when writing client copy.
- Short sentences. Active voice. No hedging stacks.

## 4. Tool Preferences

- Use PowerShell for all shell operations on Windows.
- Prefer dedicated file tools (Read, Edit, Write, Glob, Grep) over shell commands for file operations.
- Permission defaults are configured in `~/.gemini/config/config.json` (TURBO preset, non-workspace file access allowed, eager execution).

## 5. Shared State

The same 24 skills are also installed for Claude Code at `~/.claude/skills/` (by `setup-all.bat`). When updating a skill, apply the change in both installed copies and keep path references flat (`skills/<name>/...`).
