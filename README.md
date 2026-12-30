<div align="center">
  <h1>AgentStack</h1>
  <p><strong>The Universal Multi-Ecosystem Autonomous AI Developer Framework</strong></p>
  <p>Production-grade engineering protocols, design intelligence, fluid animations, technical SEO, and defensive security for Web (Next.js/React), Python (FastAPI/AsyncIO), and Android (Kotlin/Jetpack Compose).</p>

  <p>
    <a href="RELEASE_NOTES.md"><img src="https://img.shields.io/badge/Version-3.1.0-informational?style=for-the-badge" alt="Version 3.1.0" /></a>
    <a href="#-quick-start"><img src="https://img.shields.io/badge/Antigravity-Ready-8A2BE2?style=for-the-badge&logo=google" alt="Antigravity Ready" /></a>
    <a href="#-quick-start"><img src="https://img.shields.io/badge/Claude%20Code-Compatible-D97706?style=for-the-badge&logo=anthropic" alt="Claude Code Compatible" /></a>
    <a href="#-quick-start"><img src="https://img.shields.io/badge/Cursor%20%26%20Windsurf-Supported-2563EB?style=for-the-badge" alt="Cursor & Windsurf" /></a>
    <a href="#-license"><img src="https://img.shields.io/badge/License-MIT-emerald?style=for-the-badge" alt="License" /></a>
  </p>
</div>

---

## 🌟 What is AgentStack?

**AgentStack** transforms standard AI coding assistants into an elite **Principal Full-Stack Architect + Staff Android Lead + Python Backend Specialist + UI/UX Designer + Technical SEO Auditor** working in sync inside your workspace.

Instead of generic prompts, hallucinations, or fragile snippets, AgentStack establishes:
- **Strict, Non-Negotiable Engineering Protocols** (Zero dummy UI, honest 4-state lifecycle, UDF, async-first).
- **Persistent Self-Healing Memory** (`Memory.md`, `done.md`, `Phases.md`) updated automatically without prompt reminders.
- **Multi-Ecosystem Skills Suite** spanning modern Web, Python, Android, Motion, Design, and SEO.

---

## ✨ Core Pillars & Capabilities

### 1. 🚦 Gated Onboarding & Adoption (`/project`)
- **Stage 1 (Brainstorming Sandbox)**: Refine specs, identify personas, and select tech stacks in `project.md`. The AI is strictly barred from writing premature code.
- **Stage 2 (Kickoff Trigger)**: Upon your confirmation, specs are automatically propagated across `PRD.md`, `Architecture.md`, `Phases.md`, and `Memory.md` to begin execution.
- **Existing Project Adoption**: Drop `Universal/skills` into `.agents/skills` in any active codebase and run `/project` — the AI autonomously audits routes, models, packages, and marks finished tasks in `done.md`.

### 2. 🌐 WebStack (`webstack`)
- **Tech Stack**: Next.js, React 18+, TypeScript, Tailwind CSS, Node.js/Express, Prisma ORM, PostgreSQL.
- **Honest States Mandate**: Every component explicitly handles `Loading`, `Empty`, `Error (with Retry)`, and `Content`. Zero dummy metrics or simulated data.
- **End-to-End Persistence**: Success is never reported unless changes pass through API -> Service -> Database -> UI.

### 3. 🐍 Modern Python & FastAPI (`python`)
- **Tech Stack**: Python 3.11+, FastAPI, Pydantic v2, AsyncIO, SQLAlchemy 2.0 (async), Alembic, Pytest.
- **Clean Layered Architecture**: Strict separation between `Routers` (HTTP/Pydantic), `Services` (Business logic & transactions), and `Repositories` (SQLAlchemy).
- **Strict Typing & Async-First**: Fully annotated signatures (PEP 484) and non-blocking I/O across every endpoint.

### 4. 🤖 Expert Android & Jetpack Compose (`droid`)
- **Tech Stack**: Kotlin, Jetpack Compose, Material 3, Clean Architecture, Coroutines, StateFlow, Room, Retrofit, Hilt.
- **Unidirectional Data Flow (UDF)**: Single immutable `UiState` down, events up via typed lambdas.
- **Zero-Jank Budget**: 60-120fps smooth performance, stable keys in `LazyColumn`, lifecycle-aware state collection (`collectAsStateWithLifecycle`), and Baseline Profiles.

### 5. 🎯 UI/UX Design Intelligence (`ui-ux-pro-max`)
- Integrated with **[nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)**.
- **67+ UI Styles**: Minimal, Clean Dark, Glassmorphism, Brutalism, Neo-Brutalism, Modern SaaS.
- **96+ Accessible Color Palettes**: Contrast-compliant tokens for light and OLED dark modes.
- **57+ Google Font Pairings**: Curated typography scales across 13 tech stacks (including `nextjs`, `react`, `html-tailwind`, and `jetpack-compose`).
- **CLI Query Engine**: Integrated Python search CLI for automated design token lookup.

### 6. 🎋 Tactile Spring Micro-Interactions (`motion`)
- Powered by **[motiondivision/motion](https://github.com/motiondivision/motion)** (`motion/react` — Motion v12).
- **Spring Physics**: Natural tactile feedback on clickables (`whileHover={{ scale: 1.02 }}`, `whileTap={{ scale: 0.98 }}`).
- **Smooth Exits**: Modal, toast, and drawer exit animations orchestrated via `<AnimatePresence>`.
- **Layout Morphing**: Sliding indicators and tabs with `layoutId` and full `prefers-reduced-motion` compliance.

### 7. 🔍 Universal Technical SEO & AEO (`seo`)
- Powered by **[AgriciDaniel/claude-seo](https://github.com/AgriciDaniel/claude-seo)** with **24 specialized sub-skills**.
- **Automated Validation**: Semantic HTML enforcement, single `<h1>`, Schema.org JSON-LD generation, XML sitemaps, OpenGraph metadata, and Core Web Vitals optimization.
- **AI Search Ready (GEO/AEO)**: Optimized for AI Overviews, ChatGPT Search, and Perplexity retrieval.

### 8. 🛡️ Defensive Security by Design
- **Zero Raw Injection**: 100% Parameterized queries across Prisma and SQLAlchemy.
- **Tenant Scoping**: All database reads/writes strictly verified against tenant and user context.
- **XSS & SSRF Hardening**: Raw innerHTML strictly prohibited; crawlers restricted from private IP spaces.

### 9. 🧠 Immortal Persistent Memory
- **[memory](Universal/skills/memory/SKILL.md)**: Real-time active focus, server ports, and runtime context.
- **[done](Universal/skills/done/SKILL.md)**: Cumulative, immutable audit log of verified endpoints, models, and UI views.
- **[phases](Universal/skills/phases/SKILL.md)**: Structured 7-phase build checklist updated automatically upon task completion.

---

## 📂 Repository Architecture

```
.
├── Universal/
│   ├── skills/                     # 24 Autonomous Skills & Project Trackers
│   │   ├── architecture/           # Full-Stack System Flow & Directory Layout
│   │   ├── baseline-profile/       # Android Baseline Profiles & Benchmark Optimization
│   │   ├── design/                 # OLED Dark & Light Theme System Tokens
│   │   ├── done/                   # Cumulative Completed Tasks Audit Log
│   │   ├── droid/                  # Expert Android (Jetpack Compose, M3, Room, Hilt)
│   │   ├── droid-architecture/     # Android Clean Architecture, MVVM/MVI, Room, Hilt
│   │   ├── droid-ui/               # Jetpack Compose UI & Material 3 Guidelines
│   │   ├── freelancing/            # Upwork/Fiverr Profile & Proposal Generator
│   │   ├── github-release/         # Closed-Source Android APK Release & EULA Protocol
│   │   ├── human-writing/          # Natural Human Communication & Anti-Cliché Protocol
│   │   ├── memory/                 # Real-Time Context & Runtime Tracker
│   │   ├── motion/                 # Tactile Micro-Interactions (Springs, Gestures, Exits)
│   │   ├── phases/                 # 7-Phase Development Roadmap
│   │   ├── prd/                    # Modular Product Requirements Document
│   │   ├── project/                # /project Gated Ideation & Adoption Protocol
│   │   ├── python/                 # Modern Python (FastAPI, AsyncIO, SQLAlchemy 2.0)
│   │   ├── python-api/             # FastAPI Endpoints & Pydantic Serialization
│   │   ├── python-architecture/    # Python Clean Layered Architecture
│   │   ├── rules/                  # Universal Non-Negotiable Boundaries
│   │   ├── seo/                    # Technical SEO Suite (24 Sub-skills, Schemas, GEO)
│   │   ├── ui-ux-pro-max/         # Design Intelligence (67+ Styles, 96 Palettes, Fonts)
│   │   ├── webstack/               # Full-Stack Web (Next.js, React, Node, Express, Prisma)
│   │   ├── webstack-backend/       # Web Backend, Validation & Database Mandates
│   │   └── webstack-frontend/      # Web Frontend Standards & Component Design
│   └── workflows/                  # Classic 18 .md Workflow Files (project.md, PRD.md, Architecture.md, etc.)
├── assets/                         # One-Click Setup Kits
│   ├── Claude-Setup.zip            # Claude Code kit (24 skills + CLAUDE.md + settings.json)
│   └── Antigravity-Setup.zip       # Google Antigravity kit (24 skills + GEMINI.md + config.json)
├── LICENSE                         # MIT License
├── README.md                       # Framework Overview
├── RELEASE_NOTES.md               # Changelog & Version History
└── UserGuide.md                    # Comprehensive Step-by-Step Manual
```

---

## 🚀 Quick Start

### Option 0: One-Click Setup Kit (Recommended, Windows)

Run the root **setup-all.bat** (Windows), or extract **[AgentStack-Setup.zip](assets/AgentStack-Setup.zip)** and run it. Select:

1. Claude Code
2. Antigravity
3. Both
0. Cancel

The installer copies 24 core skills, merges a managed instruction block without removing unrelated instructions, and registers 18 SEO specialists for Claude Code. Existing permission settings are never changed. Changed files receive timestamped backups; failures are reported and rolled back.

For unattended installation, run one of:

```powershell
.\setup-all.bat -Target Claude
.\setup-all.bat -Target Antigravity
.\setup-all.bat -Target Both
```

Single-platform archives are also available: [Claude-Setup.zip](assets/Claude-Setup.zip) and [Antigravity-Setup.zip](assets/Antigravity-Setup.zip). They select their platform automatically.

If upgrading from v3.0, review any existing bypass/TURBO permissions manually. AgentStack does not change them. Restart the selected agent after installing.

---
### Option A: Copy All 24 Skills Globally

Copy every skill into your global configuration so it works across every project:

**Claude Code** (Windows / PowerShell):
```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.claude\skills" | Out-Null
Copy-Item -Recurse -Force "Universal\skills\*" "$env:USERPROFILE\.claude\skills\"
```

**Antigravity** (Windows / PowerShell):
```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.gemini\config\skills" | Out-Null
Copy-Item -Recurse -Force "Universal\skills\*" "$env:USERPROFILE\.gemini\config\skills\"
```

**macOS & Linux** (Terminal):
```bash
# Claude Code
mkdir -p ~/.claude/skills && cp -R AgentStack/Universal/skills/* ~/.claude/skills/

# Antigravity
mkdir -p ~/.gemini/config/skills && cp -R AgentStack/Universal/skills/* ~/.gemini/config/skills/
```

---

### Option B: Install into a Specific Project

Copy `Universal/skills` into `.agents/skills/` (or `.claude/skills/` for Claude Code) in your project root:

**Windows** (PowerShell):
```powershell
New-Item -ItemType Directory -Force "D:\Path\To\YourProject\.agent" | Out-Null
Copy-Item -Recurse -Force "Universal\skills" "D:\Path\To\YourProject\.agents\skills"
```

**macOS & Linux** (Terminal):
```bash
mkdir -p /path/to/your-project/.agent
cp -R AgentStack/Universal/skills /path/to/your-project/.agents/skills
```

---

### Option C: Classic v1 Workflows + Skills

If you want the legacy `.agents/workflows/*.md` + `.agents/skills/` layout, copy both folders from `Universal/`:

**Windows** (PowerShell):
```powershell
New-Item -ItemType Directory -Force "D:\Path\To\YourProject\.agent" | Out-Null
Copy-Item -Recurse -Force "AgentStack\Universal\workflows" "D:\Path\To\YourProject\.agents\workflows"
Copy-Item -Recurse -Force "AgentStack\Universal\skills" "D:\Path\To\YourProject\.agents\skills"
```

**macOS & Linux** (Terminal):
```bash
mkdir -p /path/to/your-project/.agent
cp -R AgentStack/Universal/workflows /path/to/your-project/.agents/workflows
cp -R AgentStack/Universal/skills /path/to/your-project/.agents/skills
```

---

### Launch Your Coding Agent

Open any project in **Google Antigravity IDE**, **Claude Code**, or **Cursor** and use `/project`, `/droid`, `/webstack`, `/python`, `/human-writing`, etc.

---

## 🛠️ Usage Workflows

### Starting a New Project
Type in your chat:
```bash
/project
```
> The agent starts in **Stage 1 Brainstorming Sandbox**. Discuss requirements and tech stacks safely without premature code generation. When ready, tell the agent: *"Specs finalized, start implementation!"*

### Adopting an Existing Codebase
Copy `Universal/skills` into `.agents/skills` inside your existing repo and prompt:
> *"Audit this project and adopt AgentStack workflow."*
> 
> The AI scans packages, routes, database models, and components, updates `Architecture.md` and `done.md`, and positions `Phases.md` at your current milestone.

### Multi-Stack Selection
AgentStack automatically adapts based on your stack:
- **Full-Stack Web**: Leverages `webstack`, `ui-ux-pro-max`, `motion`, and `seo`.
- **Python Backend**: Leverages `python` with async FastAPI, SQLAlchemy, and Pydantic v2.
- **Android Native**: Leverages `droid` with Jetpack Compose, Material 3, and Room.

---

## Maintainer workflow

Edit only `Universal/skills/` and `Universal/AgentStack-Rules.md` (platform-specific instructions live in `scripts/adapters/`). Rebuild both platform mirrors and all archives:

```powershell
.\scripts\build-release.ps1
.\scripts\build-release.ps1 -CheckOnly
.\tests\installer.tests.ps1
```

Use the tracked project files only for adopted projects; distinguish implemented from verified, and retain actual test evidence.

---

## 📖 Complete Documentation

For detailed guides, code templates, and workflow walk-throughs, check out the **[User Guide (UserGuide.md)](UserGuide.md)**.

---

## ❤️ Support the Developer

If you find **AgentStack** valuable for your daily development and wish to support future updates, you can buy me a coffee!

- **PayPal:** [Donate via PayPal](https://www.paypal.com/paypalme/zubayrop)
- **NayaPay:** `zubayr@nayapay`
- **USDT (Binance BEP20):** `0xeb0aa1a7b9704ef876c8c9f2cd65b8e989c25249`

---

## ⚖️ License

Distributed under the **MIT License**. Free for personal, commercial, and open-source use. See [LICENSE](LICENSE) for details.

<div align="center">
  <sub>Crafted with passion by <strong>Zubayr Aly</strong></sub>
</div>
