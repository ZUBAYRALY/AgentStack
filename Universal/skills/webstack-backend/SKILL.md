---
name: webstack-backend
description: Universal Backend Web Development Protocol covering Node/Express/Fastify, Prisma/Drizzle, Zod validation, security hardening, and error envelopes. Use when building or updating web backend APIs or database models.
user-invocable: true
argument-hint: "[controller-or-endpoint] [model]"
---

> **AgentStack scope:** Existing project conventions and explicit requirements take precedence over these examples. Apply only relevant guidance. Use the shared rules for safe tests, approvals and truthful completion. Do not introduce dependencies or redesign unrelated parts without need.


# ⚙️ Backend Web Development Protocol

**Project Tech Stack**: `[Configure: e.g., Node.js (Express / Fastify / NestJS) or Python (FastAPI / Django) + PostgreSQL / MySQL / MongoDB + Prisma / Drizzle / TypeORM]`

---

## 📚 Essential Documents
Before building or modifying backend code, review the relevant existing project documents and only the relevant references below:
- 📄 **[prd](../prd/SKILL.md)**: Functional requirements, data specifications, and business logic.
- 🏗️ **[architecture](../architecture/SKILL.md)**: API route contracts, database schema models, and service layer flow.
- 📜 **[rules](../rules/SKILL.md)**: Strict execution constraints and security standards.
- 🧠 **[memory](../memory/SKILL.md)**: Active endpoints, database status, and configuration.
- ✅ **[done](../done/SKILL.md)**: List of already completed backend endpoints & models.

---

## ⚙️ Architecture & Execution Principles
- **Robust Input Validation**: Validate 100% of incoming request payloads, query params, and route parameters using a schema validator (e.g., Zod, Joi, or Pydantic). Never trust unvalidated input.
- **Centralized Error Handling**:
  - Wrap controllers/endpoints in standardized error handlers.
  - Return consistent, predictable JSON response envelopes:
    - Success: `{ "success": true, "data": ... }`
    - Failure: `{ "success": false, "error": "Human-readable message" }`
  - Never crash the process on runtime exceptions.
- **Data Integrity & Persistence**:
  - Always enforce database-level constraints (foreign keys, uniqueness, not-null constraints).
  - Use database transactions for multi-step mutations.
  - Select only needed columns/fields; prevent N+1 query patterns.
- **Security & Guardrails**:
  - Store all sensitive credentials, API keys, and connection strings strictly in backend environment variables (`.env`). Never leak secrets to client bundles.
  - Implement parameterized ORM queries (Prisma / Drizzle); never concatenate raw SQL strings.
  - Protect authentication cookies with `httpOnly: true`, `secure: true`, and `sameSite: "lax"`.
  - Block SSRF by preventing external HTTP fetchers from calling private/loopback IP ranges (`127.0.0.1`, `10.0.0.0/8`, `192.168.0.0/16`, `169.254.169.254`).
  - Implement rate limiting and explicit origin CORS policies in production.
  - Scope all queries by authenticated tenant / `userId`.

---

## ⚡ Performance & Reliability Mandate
- **Fast Response Times**: Optimize standard REST/GraphQL endpoints to respond in under 300-500ms.
- **Idempotency**: Ensure mutations that may be retried (e.g., payment, email sending, job dispatch) are strictly idempotent.
- **Clean Logging**: Provide structured console logging for errors and critical milestones. Never log sensitive credentials, passwords, or auth tokens.

---

## 🚫 Backend Strict Execution Rules
1. Keep changes scoped to the request, including necessary dependent files and tests.
2. Edit files directly and summarize the diff.
3. Keep generated code clean without unnecessary comments; preserve existing unrelated comments.
4. 🚫 Run safe targeted local checks when permitted; require approval for destructive migrations, installs, remote writes or costly operations.
> **Project tracking:** Update existing opted-in project tracking files once per implementation turn, using evidence and noting untested work.
