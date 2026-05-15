---
name: watch-domain
description: Auto-bootstrap domain-analysis folder for any project, then enforce Watch→Read→Think→Check→Code workflow
trigger: /watch-domain
author: community
license: MIT
version: 1.0.0
tags: [workflow, discipline, planning, architecture, domain-analysis]
---

# /watch-domain

Enforces a disciplined development workflow. Two modes:

1. **BOOTSTRAP** — If `domain-analysis/` doesn't exist, detect project type and create all files
2. **ENFORCE** — If it exists, follow Watch→Read→Think→Check→Code sequence

---

## MODE 1: BOOTSTRAP

When `domain-analysis/` is missing, auto-detect the project and generate the entire folder.

### Project detection

| Files present | Stack detected |
|---------------|----------------|
| `package.json` + `tsconfig.json` | Node.js + TypeScript |
| `package.json` (no tsconfig) | Node.js + JavaScript |
| `pyproject.toml` or `requirements.txt` | Python |
| `go.mod` | Go |
| `Cargo.toml` | Rust |
| `Gemfile` | Ruby |
| `composer.json` | PHP |
| `pom.xml` or `build.gradle` | Java |
| `*.csproj` or `*.sln` | C# / .NET |
| None of the above | Generic project |

### Bootstrap output

Creates `domain-analysis/` with 5 files tailored to the detected stack:

```
domain-analysis/
├── FILE_ACCESS_RULES.md   # What to read / not read
├── PROPS_CONS.md          # Stack-specific dos and don'ts
├── THINKING.md            # Thinking log template
├── architecture.md        # Architecture decision template
└── steps.md               # Step tracker
```

Also creates `AGENTS.md` in project root with build/test/lint commands if missing.

---

## MODE 2: ENFORCE

### Step 1 — WATCH
Read `domain-analysis/FILE_ACCESS_RULES.md`

### Step 2 — READ
Read all files listed under MUST READ + relevant source files

### Step 3 — THINK
Add to `domain-analysis/THINKING.md`:
- What is being built/changed?
- Approaches considered
- Decision rationale

### Step 4 — CHECK
Verify against `domain-analysis/PROPS_CONS.md`:
- Any DON'T violations?
- All DO rules followed?

### Step 5 — CODE
Generate code. Never read MUST NOT READ files.

---

## Reference System

Stack-specific examples and detailed dos/don'ts are in:

```
reference/
├── README.md         — How to use this reference
├── DO_DONT.md        — Universal ✅ DO / ❌ DON'T (6 categories)
└── examples/
    ├── node-ts.md    — Node.js + TypeScript
    ├── python.md     — Python
    ├── go.md         — Go
    └── rust.md       — Rust
```

## Universal rules

### NEVER
- Read `.env` or secret files
- Expose passwords, tokens, API keys
- Modify auto-generated files
- Skip the Watch→Read→Think→Check→Code sequence

### ALWAYS
- Document decisions in THINKING.md before coding
- Verify against PROPS_CONS.md before changes
- Run build/test/lint after changes
