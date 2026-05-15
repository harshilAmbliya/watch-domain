# Universal Dos and Don'ts

## 1. File Access

| | Rule |
|-|------|
| ✅ DO | Read `domain-analysis/FILE_ACCESS_RULES.md` at start of every session |
| ✅ DO | Read source files before editing |
| ✅ DO | Check `AGENTS.md` for build/lint/test commands |
| ❌ DON'T | Read `.env`, credentials, secrets, private keys |
| ❌ DON'T | Read or modify `node_modules/`, `dist/`, `build/`, `__pycache__/`, `.git/` |
| ❌ DON'T | Modify lock files or auto-generated artifacts |

## 2. Code Style & Structure

| | Rule |
|-|------|
| ✅ DO | Follow existing code conventions (naming, imports, formatting) |
| ✅ DO | Use the language's standard toolchain (gofmt, rustfmt, black, prettier) |
| ✅ DO | Keep files focused — one responsibility per file |
| ❌ DON'T | Mix concerns in one file (DB + HTTP + validation) |
| ❌ DON'T | Add comments that restate obvious code |
| ❌ DON'T | Leave dead code, commented-out code, or debug prints |

## 3. Architecture

| | Rule |
|-|------|
| ✅ DO | Document decisions in `domain-analysis/THINKING.md` before coding |
| ✅ DO | Keep dependency graph clean — layers depend inward |
| ❌ DON'T | Introduce new frameworks without discussing trade-offs |
| ❌ DON'T | Create circular dependencies |
| ❌ DON'T | Hardcode config — use env vars or config files |

## 4. Security

| | Rule |
|-|------|
| ✅ DO | Validate and sanitize all user inputs |
| ✅ DO | Use parameterized queries / ORM for DB access |
| ❌ DON'T | Log or expose passwords, tokens, API keys, PII |
| ❌ DON'T | Commit secrets to version control |
| ❌ DON'T | Use `eval()` / `exec()` with user input |

## 5. Testing & Quality

| | Rule |
|-|------|
| ✅ DO | Run test suite after making changes |
| ✅ DO | Run linters and type checkers before considering work done |
| ✅ DO | Write tests for bug fixes and new functionality |
| ❌ DON'T | Skip tests because "it's a small change" |
| ❌ DON'T | Ignore compiler warnings or lint errors |

## 6. Workflow Discipline

| | Rule |
|-|------|
| ✅ DO | Follow Watch→Read→Think→Check→Code in order |
| ✅ DO | Update `domain-analysis/steps.md` as you progress |
| ❌ DON'T | Start coding before completing Think and Check steps |
| ❌ DON'T | Assume — verify by reading actual source code |
