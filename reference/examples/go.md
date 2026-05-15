# Go Example

**Scenario**: Adding a product listing handler to a Gin-based API.

---

## Step 1: WATCH

Read `domain-analysis/FILE_ACCESS_RULES.md`:

```
📖 MUST READ: internal/handler/, internal/service/, internal/repository/, internal/model/
🚫 MUST NOT READ: .env, vendor/, binaries
```

## Step 2: READ

Read existing files:

```
internal/handler/product.go    → Handler struct + method pattern
internal/service/product.go   → service interface + impl
internal/repository/product.go → repository pattern
internal/model/product.go      → struct definitions
```

## Step 3: THINK

Log to `domain-analysis/THINKING.md`:

```
Adding GET /api/products?category=&page=&size=
- Handler → service → repository query
- SQL WHERE + LIMIT/OFFSET (not in-app filtering)
- Requires auth: role=viewer or above
```

## Step 4: CHECK

| Rule | Status |
|------|--------|
| ✅ Use gofmt | All files formatted |
| ✅ Standard project layout | Follows golang-standards |
| ✅ Handle errors explicitly | All errors checked |
| ❌ DON'T ignore err | None ignored |
| ❌ DON'T use global state | DI via struct fields |

## Step 5: CODE

```go
// internal/repository/product.go
func (r *ProductRepo) ListByCategory(ctx context.Context, cat string, page, size int) ([]model.Product, error) {
    offset := (page - 1) * size
    rows, err := r.db.QueryContext(ctx,
        `SELECT id, name, category, price_cents FROM products
         WHERE category = $1 ORDER BY id LIMIT $2 OFFSET $3`,
        cat, size, offset)
    if err != nil { return nil, fmt.Errorf("query products: %w", err) }
    defer rows.Close()
    var products []model.Product
    for rows.Next() {
        var p model.Product
        if err := rows.Scan(&p.ID, &p.Name, &p.Category, &p.PriceCents); err != nil {
            return nil, fmt.Errorf("scan product: %w", err)
        }
        products = append(products, p)
    }
    return products, rows.Err()
}

// internal/service/product.go
func (s *ProductService) ListByCategory(ctx context.Context, cat string, page, size int) ([]model.Product, error) {
    if page < 1 { page = 1 }
    if size < 1 || size > 100 { size = 20 }
    return s.repo.ListByCategory(ctx, cat, page, size)
}

// internal/handler/product.go
func (h *ProductHandler) ListByCategory(c *gin.Context) {
    cat := c.Query("category")
    page, _ := strconv.Atoi(c.DefaultQuery("page", "1"))
    size, _ := strconv.Atoi(c.DefaultQuery("size", "20"))
    products, err := h.svc.ListByCategory(c.Request.Context(), cat, page, size)
    if err != nil { c.JSON(500, gin.H{"error": "internal error"}); return }
    c.JSON(200, products)
}
```

## Summary

| ✅ DO | ❌ DON'T |
|-------|----------|
| Use `gofmt` / `go vet` / `golangci-lint` | Commit unformatted code |
| Return domain errors from service layer | Leak SQL errors to handler |
| Use `context.Context` throughout | Ignore context cancellation |
| Use DI via struct fields | Use `init()` or global vars |
| Run `go test ./...` before committing | Skip tests for "obvious" changes |
