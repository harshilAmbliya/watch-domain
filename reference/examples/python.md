# Python Example

**Scenario**: Adding a search endpoint to a FastAPI project.

---

## Step 1: WATCH

Read `domain-analysis/FILE_ACCESS_RULES.md`:

```
📖 MUST READ: app/routes/, app/schemas/, app/services/, app/models/
🚫 MUST NOT READ: .env, __pycache__/, venv/, poetry.lock
```

## Step 2: READ

Read existing files:

```
app/routes/items.py          → @router decorator pattern
app/schemas/item.py          → Pydantic model structure
app/services/item.py         → service function signatures
app/models/item.py           → SQLAlchemy models
```

## Step 3: THINK

Log to `domain-analysis/THINKING.md`:

```
Adding GET /api/items/search?q=&limit=&offset=
- New route + service method + request/response schemas
- Pagination via limit/offset query params
- Search scope: item name + description (ILIKE)
```

## Step 4: CHECK

| Rule | Status |
|------|--------|
| ✅ Use type hints | All functions typed |
| ✅ Use snake_case | Follows PEP 8 |
| ❌ DON'T wildcard imports | Only specific imports |
| ❌ DON'T ignore type hints | mypy configured |

## Step 5: CODE

```python
# app/schemas/item.py
class SearchRequest(BaseModel):
    q: str = Field(min_length=1, max_length=100)
    limit: int = Field(default=20, ge=1, le=100)
    offset: int = Field(default=0, ge=0)

# app/services/item.py
async def search_items(req: SearchRequest) -> SearchResponse:
    stmt = (
        select(Item)
        .where(Item.name.ilike(f"%{req.q}%") | Item.description.ilike(f"%{req.q}%"))
        .offset(req.offset).limit(req.limit)
    )
    result = await db.execute(stmt)
    items = result.scalars().all()
    return SearchResponse(items=items, total=len(items))

# app/routes/items.py
@router.get("/search", response_model=SearchResponse)
async def search_endpoint(req: Annotated[SearchRequest, Query()]):
    return await item_service.search_items(req)
```

## Summary

| ✅ DO | ❌ DON'T |
|-------|----------|
| Use Pydantic v2 for validation | Trust raw query parameters |
| Use async DB drivers (asyncpg) | Block event loop with sync calls |
| Run `ruff check . && mypy .` | Skip linting for quick changes |
| Use FastAPI Depends for DI | Instantiate services in routes |
| Keep SQL in service layer | Write raw SQL in route handlers |
