---
name: rules
description: Universal non-negotiable execution rules, memory sync mandates, no-dummy-data rule, security boundaries, and definition-of-done checklist. Always enforce automatically across every coding, architecture, and implementation task.
user-invocable: true
argument-hint: "[scope-or-check]"
---

# 📜 Non-Negotiable Rules & Execution Boundaries (Rules.md)

This document establishes the universal, non-negotiable rules and execution boundaries for AI coding agents operating across this repository.

---

## 1. Non-Negotiable Core Rules

### 1.1 Shared project state
- For adopted or already tracked projects, read Memory.md, done.md and Phases.md at start, then update relevant files once per implementation turn. Do not create tracking files for unrelated audits or small tasks. Record exact evidence, pending work and next steps; never write secrets. Do not modify global skills.

### 1.2 No Dummy UI & No Fake Data
- Every data-driven UI element or interactive action must, as applicable:
  - Perform a real implemented backend action,
  - Display real persisted database data,
  - Or display a clear `Empty State` / `Not Connected` state with actionable triggers.
- 🚫 **NEVER** fabricate dummy metrics, fake database rows, fake charts, or simulated notifications.

### 1.3 Evidence-based success
- Report actual checks and outcomes. For mutations, verify persistence when applicable; for read-only, UI-only, CLI or documentation tasks, verify appropriate acceptance criteria instead. Untested work is implemented, not verified.

### 1.4 AI & API Budget Guard (Safe Defaults)
- Default to free or locally configured models and zero-cost APIs unless explicitly configured otherwise by the user.
- Strictly adhere to a $0 unauthorized paid spend policy. Never trigger paid API usage without explicit user consent.

### 1.5 The Reality Rule
- Implement real validation, real duplicate checking, and real integrity constraints.
- System outputs and score calculations must be evidence-based and traceable to actual data.

---

## 2. Strict Execution Protocols (Metaprompt)

### 2.1 Targeted edits
- Keep the change scoped to the request, including required dependencies and tests. Preserve unrelated work and existing conventions.

### 2.2 Output
- Edit files directly when available; summarize changes and evidence. Provide complete file content when explicitly requested.

### 2.3 Clean Code Comments
- Keep newly generated code clean and avoid redundant comments or filler explanations.
- Preserve existing unrelated comments, license headers, and docstrings when editing existing files unless asked otherwise.

### 2.4 Verification and permission
- Run safe targeted offline tests, build, lint and type checks when appropriate and permitted; inspect commands first. Ask before package installs, destructive commands, remote writes, production migrations, paid services or publication. Do not bypass permission controls. Only delegate when supported and authorized.

### 2.5 Authentication
- Fix authentication loops without weakening authorization or production access controls.

---

## 3. Universal Security & Boundary Standards

### 3.1 Secrets & Credential Isolation
- **Zero Secrets in Code**: Never hardcode API keys, database credentials, passwords, or tokens in source code, commits, or client-side bundles.
- **Web**: Secrets strictly reside in backend `.env` files. Client bundles must never include private tokens (never prefix sensitive keys with `VITE_` or `NEXT_PUBLIC_`).
- **Python**: Enforce `.env` isolation via `pydantic-settings`. Ensure `.env` is listed in `.gitignore`.
- **Android**: Never store raw keys in `AndroidManifest.xml` or code. Keep privileged secrets on the backend; BuildConfig and APK contents are not secret storage. Use Android Keystore-backed storage for device credentials.

### 3.2 Injection Shields & Parameterized Queries
- **Zero Raw SQL String Concatenation**: Every SQL query must use parameterized statements or ORM mapping (Prisma, async SQLAlchemy 2.0, Room DAOs).
- **Strict Schema Validation**: Validate 100% of external user inputs before processing (Zod for Web, Pydantic v2 for Python, Kotlin type safety for Android).

### 3.3 Network, SSRF & Transport Security
- **HTTPS & TLS Enforcement**: All network transport must be encrypted (TLS 1.2/1.3).
- **Android Network Security**: Enforce `android:usesCleartextTraffic="false"` to block unencrypted HTTP traffic.
- **SSRF Prevention**: External HTTP fetchers (Node `fetch`, Python `httpx`, Android Retrofit) must block calls to private/loopback IP ranges including IPv4/IPv6 private, loopback, link-local, reserved and metadata addresses; validate DNS resolution and every redirect, using a controlled allowlist where practical.

### 3.4 Data at Rest & Storage Protection
- **Password Hashing**: Passwords must always be hashed with `bcrypt` or `argon2` with appropriate work factors. Never store plain or MD5/SHA hashes.
- **Android Storage Security**: Sensitive tokens must use `EncryptedSharedPreferences` or Android Keystore. Plain `SharedPreferences` is forbidden for secrets. Set `android:allowBackup="false"` to prevent unauthorized data extraction.
- **Tenant & Workspace Isolation**: Every read/write query must enforce tenant/user ownership scoping (`WHERE user_id = :auth_user_id`).

---

## 4. Definition of Done
- [ ] Applicable acceptance criteria met.
- [ ] Relevant automated or manual checks executed with recorded results.
- [ ] Data integrity and authorization verified where relevant.
- [ ] No new dead controls or unlabelled sample data.
- [ ] Remaining blockers and untested behavior reported.
- [ ] Opted-in project tracking synchronized.
Mark only evidence-backed items; use N/A for irrelevant checks.
