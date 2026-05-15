# Rust Example

**Scenario**: Adding a team member invite endpoint to an Axum web API.

---

## Step 1: WATCH

Read `domain-analysis/FILE_ACCESS_RULES.md`:

```
📖 MUST READ: src/routes/, src/handlers/, src/services/, src/models/, src/db/
🚫 MUST NOT READ: .env, target/, Cargo.lock
```

## Step 2: READ

Read existing files:

```
src/handlers/team.rs      → handler fn signature
src/services/team.rs      → service with Result<_, AppError>
src/models/team.rs        → structs + derive macros
src/db/team.rs            → query functions
```

## Step 3: THINK

Log to `domain-analysis/THINKING.md`:

```
Adding POST /api/teams/:id/invite
- Handler → service → DB insert
- Validation: requester must be admin, email not duplicate
- Token via Uuid, expires in 48h
```

## Step 4: CHECK

| Rule | Status |
|------|--------|
| ✅ Use Clippy | `clippy::all` enabled |
| ✅ Use Result/Option | `Result<T, AppError>` everywhere |
| ❌ DON'T unwrap() in prod | No unwrap — all `?` propagation |
| ❌ DON'T ignore warnings | `#![deny(warnings)]` |

## Step 5: CODE

```rust
// src/models/team.rs
#[derive(Deserialize)]
pub struct InviteRequest {
    #[validate(email)]
    pub email: String,
}

#[derive(Serialize)]
pub struct InviteResponse {
    pub token: String,
    pub expires_at: DateTime<Utc>,
}

// src/services/team.rs
pub async fn invite_member(
    pool: &PgPool, team_id: Uuid, requester_id: Uuid, req: InviteRequest,
) -> Result<InviteResponse, AppError> {
    if !is_team_admin(pool, team_id, requester_id).await? {
        return Err(AppError::Forbidden("Only admins can invite".into()));
    }
    if is_team_member(pool, team_id, &req.email).await? {
        return Err(AppError::Conflict("Already a member".into()));
    }
    let token = Uuid::new_v4().to_string();
    let expires = Utc::now() + Duration::hours(48);
    sqlx::query("INSERT INTO invitations (team_id, email, token, expires_at) VALUES ($1, $2, $3, $4)")
        .bind(team_id).bind(&req.email).bind(&token).bind(expires)
        .execute(pool).await?;
    Ok(InviteResponse { token, expires_at: expires })
}

// src/handlers/team.rs
pub async fn invite_handler(
    State(state): State<AppState>, Path(team_id): Path<Uuid>,
    Extension(requester): Extension<AuthenticatedUser>, Json(req): Json<InviteRequest>,
) -> Result<Json<InviteResponse>, AppError> {
    let resp = team_service::invite_member(&state.pool, team_id, requester.id, req).await?;
    Ok(Json(resp))
}
```

## Summary

| ✅ DO | ❌ DON'T |
|-------|----------|
| Use `?` for error propagation | Use `.unwrap()` / `.expect()` in prod |
| Define domain errors via custom `AppError` enum | Return generic 500 for business logic failures |
| Run `cargo clippy -- -D warnings` | Ignore clippy suggestions |
| Use compile-time checked queries (sqlx) | Write raw SQL without validation |
| Keep handlers thin — delegate to services | Put DB logic in handler functions |
