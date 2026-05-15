# Node.js + TypeScript Example

**Scenario**: Adding a user profile endpoint to an Express + TypeScript API.

---

## Step 1: WATCH

Read `domain-analysis/FILE_ACCESS_RULES.md`:

```
📖 MUST READ: src/routes/, src/controllers/, src/services/, src/types/
🚫 MUST NOT READ: .env, dist/, node_modules/, package-lock.json
```

## Step 2: READ

Read existing files to understand conventions:

```
src/routes/users.ts        → route pattern
src/controllers/user.ts    → controller signature
src/services/user.ts       → service layer
src/types/user.ts          → type definitions
```

## Step 3: THINK

Log to `domain-analysis/THINKING.md`:

```
Adding GET /users/:id/profile
- New controller method + service method + type
- Follows existing UserController pattern (not new file)
- Trade-off: cohesive controller, ~20 LOC added
```

## Step 4: CHECK

| Rule | Status |
|------|--------|
| ✅ Use TypeScript interfaces | ProfileResponse type defined |
| ✅ Use async/await | Service method is async |
| ❌ DON'T use `any` | All types explicit |
| ❌ DON'T mix concerns | Profile logic stays in UserService |

## Step 5: CODE

```typescript
// src/types/user.ts
export interface UserProfile {
  id: string;
  displayName: string;
  avatarUrl: string | null;
  joinedAt: Date;
}

// src/services/user.ts
export async function getUserProfile(userId: string): Promise<UserProfile> {
  const user = await db.user.findUnique({ where: { id: userId } });
  if (!user) throw new NotFoundError('User not found');
  return profileMapper(user);
}

// src/controllers/user.ts
export async function getProfile(req: Request, res: Response, next: NextFunction) {
  try {
    const profile = await userService.getUserProfile(req.params.id);
    res.json({ data: profile });
  } catch (err) { next(err); }
}
```

## Summary

| ✅ DO | ❌ DON'T |
|-------|----------|
| Define types before implementation | Use `any` to bypass type checking |
| Follow existing route/controller/service layering | Inline business logic in route handlers |
| Use async/await with try/catch | Mix Promises and callbacks |
| Validate params with Zod or Joi | Trust unsanitized `req.params` |
| Run `npm run typecheck && npm run lint` | Skip type checking for "small" changes |
