---
name: python
description: "Expert Python engineering skill for modern production systems. Covers Python 3.11+, FastAPI, Pydantic v2, AsyncIO, SQLAlchemy 2.0 (async), Alembic migrations, Clean Architecture, Pytest, and strict type safety. Use automatically on any Python backend, FastAPI, or script task."
user-invocable: true
argument-hint: "[module-name] [endpoint-type] [architecture-layer]"
license: MIT
metadata:
  runtime: "Python 3.11+"
  frameworks: "FastAPI, Pydantic v2, SQLAlchemy 2.0"
  architecture: "Clean Architecture + Repository Pattern + AsyncIO"
  testing: "Pytest + Pytest-AsyncIO"
---

> **AgentStack scope:** Existing project conventions and explicit requirements take precedence over these examples. Apply only relevant guidance. Use the shared rules for safe tests, approvals and truthful completion. Do not introduce dependencies or redesign unrelated parts without need.


# 🐍 Python: Expert Modern Python & FastAPI Skill

This skill provides complete Python engineering intelligence for production-grade, async-safe, and cleanly structured Python backends, APIs, and microservices.

---

## 🧭 Workspace Integration & Synchronization

When working within an active project, this skill synchronizes with the workspace skills:
- 📖 **Master Protocol**: `[python](SKILL.md)`
- ⚡ **API & Schema Standards**: `[python-api](../python-api/SKILL.md)`
- 🏛️ **Architecture & Data**: `[python-architecture](../python-architecture/SKILL.md)`
- 🚀 **Project Onboarding**: `[project](../project/SKILL.md)`
- 📄 **Requirements**: `[prd](../prd/SKILL.md)`
- 🏗️ **Architecture**: `[architecture](../architecture/SKILL.md)`
- 📜 **Strict Rules**: `[rules](../rules/SKILL.md)`
- 🧠 **Memory & State**: `[memory](../memory/SKILL.md)`
- ✅ **Audit Log**: `[done](../done/SKILL.md)`
- 🗺️ **Roadmap**: `[phases](../phases/SKILL.md)`

> **Project tracking:** Update existing opted-in project tracking files once per implementation turn, using evidence and noting untested work.

---

## ⚡ Core Philosophy & Guardrails

1. **Async-First & Non-Blocking**:
   - All I/O operations (database access, HTTP client calls, file reads) must be asynchronous using `async` / `await`.
   - Never use blocking synchronous libraries inside async event loops.

2. **Clean Layered Architecture**:
   - `Routers` handle HTTP request/response serialization via Pydantic.
   - `Services` encapsulate business logic and transactions.
   - `Repositories` interact with database models via SQLAlchemy.

3. **Strict Type Annotations**:
   - Fully annotate all function signatures, parameters, and return types (PEP 484).
   - Use union types (`str | None`), generic collections (`list[Item]`, `dict[str, Any]`).

4. **Targeted Edits & Clean Code**:
   - Keep changes scoped to the request, including necessary dependent files and tests.
   - Edit complete files directly; summarize the diff unless full file text is requested.
   - Keep newly generated code free of unnecessary inline comments; preserve existing unrelated comments unless asked.

5. **Security, Environment Isolation & No Unauthorized Commands**:
   - Assume an isolated virtual environment (`.venv` via `uv`, Poetry, or `venv`). Run safe targeted local checks when permitted; require approval for destructive migrations, installs, remote writes or costly operations.
   - Never use raw SQL string interpolation (use async SQLAlchemy 2.0 ORM/parameterized bindings), hash passwords with `bcrypt`/`argon2`, manage config via `pydantic-settings`, and guard outbound `httpx` requests against SSRF.
   - Never return dummy/simulated responses; persist data in real storage.

---

## 🏗️ Production Code Templates

### 1. Application Entrypoint (`app/main.py`)
```python
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from contextlib import asynccontextmanager
from app.core.config import settings
from app.api.v1.router import api_v1_router
from app.db.session import engine

@asynccontextmanager
async def lifespan(app: FastAPI):
    yield
    await engine.dispose()

app = FastAPI(
    title=settings.PROJECT_NAME,
    lifespan=lifespan,
    docs_url="/docs" if settings.DEBUG else None
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.ALLOWED_CORS_ORIGINS,
    allow_credentials=True,
    allow_methods=["GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"],
    allow_headers=["Authorization", "Content-Type"],
)

app.include_router(api_v1_router, prefix="/api/v1")
```

### 2. Service Layer with Transaction Management
```python
from uuid import UUID
from app.repositories.item_repository import ItemRepository
from app.schemas.item import ItemCreate, ItemResponse
from app.models.item import ItemModel
from fastapi import HTTPException, status

class ItemService:
    def __init__(self, repository: ItemRepository) -> None:
        self.repository = repository

    async def get_item(self, item_id: UUID) -> ItemResponse:
        item = await self.repository.get_by_id(item_id)
        if not item:
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND,
                detail=f"Item with ID {item_id} not found"
            )
        return ItemResponse.model_validate(item)

    async def create_item(self, payload: ItemCreate) -> ItemResponse:
        entity = ItemModel(
            title=payload.title,
            description=payload.description
        )
        saved_entity = await self.repository.create(entity)
        return ItemResponse.model_validate(saved_entity)
```

### 3. Pytest Async Testing Recipe
```python
import pytest
from httpx import AsyncClient, ASGITransport
from app.main import app

@pytest.mark.asyncio
async def test_create_item_endpoint():
    async with AsyncClient(
        transport=ASGITransport(app=app),
        base_url="http://test"
    ) as client:
        response = await client.post(
            "/api/v1/items/",
            json={"title": "Test Task", "description": "Automated verification"}
        )
        assert response.status_code == 201
        data = response.json()
        assert data["title"] == "Test Task"
        assert "id" in data
```

