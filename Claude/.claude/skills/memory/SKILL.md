---
name: memory
description: Persistent project memory and status tracker maintaining runtime state, active phase, implemented features, and architectural decisions. Use automatically after completing tasks or checking project context via Memory.md.
user-invocable: true
argument-hint: "[status-update-or-module]"
---

# 🧠 Project Memory & Status Tracker (`Memory.md`)

Use this template to maintain `Memory.md` in the **active project root** with persistent system context, current execution focus, and runtime state across development turns (do not overwrite the globally installed skill file).

---

## 1. Project Identity & Overview
- **Project Name**: `[Project Name — Waiting for User Initial Specification]`
- **Platform Scope**: `[Web (webstack) | Android App (droid) | Python API/CLI (python) | Full-Stack]`
- **Primary Goal**: `[Brief statement of what this project accomplishes]`
- **Primary Tech Stack**:
  - **Web Frontend**: `[e.g., React 18 / Next.js + TailwindCSS + Vite]`
  - **Android Mobile**: `[e.g., Kotlin + Jetpack Compose + Material 3 + Room + Hilt]`
  - **Python Backend / Tooling**: `[e.g., Python 3.11+ + FastAPI + Pydantic v2 + Async SQLAlchemy]`
  - **Database / Local Storage**: `[e.g., PostgreSQL + Async SQLAlchemy / Prisma ORM | Room DB (Android)]`
- **Master Reference**: `[prd](../prd/SKILL.md)` | `[webstack](../webstack/SKILL.md)` | `[droid](../droid/SKILL.md)` | `[python](../python/SKILL.md)`

---

## 2. System Status & Active Runtime
- **Frontend Status**: `[Not Started / Active at http://localhost:...]`
- **Android App Status**: `[Not Started / Ready to build / Running on Emulator or Physical Device]`
- **Python / Backend Status**: `[Not Started / Virtualenv ready / Active at http://localhost:8000]`
- **Database Status**: `[Not Started / Synced with database]`
- **Active Workspace**: `[Default Workspace]`

---

## 3. Current Phase & Active Focus
- **Current Phase**: `Phase 1 — Project Initialization & Specification Setup`
- **Active Task**: `Ready to receive new project requirements and specifications from user.`
- **Pending Actions**:
  - Receive project name, goals, and feature list from user.
  - Update `PRD.md`, `Architecture.md`, `Design.md`, and `Phases.md` accordingly.

---

## 4. Implemented Features & Modules
*(This section is automatically updated as features are built and verified)*
- *[No modules implemented yet — Fresh template ready for new project]*

---

## 5. Key Decisions & Architectural Notes
- System follows universal WebStack, Droid & Python rules (automatic memory sync, full file outputs, zero dummy data, targeted edits, no unauthorized automatic commands).
- Web: Full OLED Dark Mode and Clean Light Mode supported by design tokens.
- Android: Material 3 dynamic color scheme, Clean Architecture (UDF), Room offline-first persistence, and Baseline Profile optimization.
- Python: FastAPI async endpoints, Pydantic v2 schemas, SQLAlchemy 2.0 repository pattern, and Pytest-asyncio testing.
- Structured REST JSON responses with Zod / Pydantic validation.

---

## 6. Immediate Next Steps
1. User provides new project brief and requirements.
2. Populate `PRD.md` with features and data models.
3. Configure `Architecture.md` with system diagrams and directory layout.
4. Begin Phase 1 / Phase 2 implementation.
