# watch-domain

A development discipline skill that auto-creates a `domain-analysis/` folder for any project and enforces a **Watch → Read → Think → Check → Code** workflow.

## How it works

1. **BOOTSTRAP**: Detects your project stack (Node.js, Python, Go, Rust, etc.) and generates `domain-analysis/` with 5 tailored files:
   - `FILE_ACCESS_RULES.md` — what files to read/not read
   - `PROPS_CONS.md` — stack-specific dos and don'ts
   - `THINKING.md` — thinking log
   - `architecture.md` — architecture decisions
   - `steps.md` — implementation progress

2. **ENFORCE**: Every time you generate code, it enforces:
   - **WATCH** → Read access rules
   - **READ** → Read domain context
   - **THINK** → Document reasoning
   - **CHECK** → Verify against rules
   - **CODE** → Generate code

## Installation

### Prerequisites
- An AI/agent that supports skills (e.g., opencode, Claude Code)

### Option 1: Manual install

Copy `SKILL.md` to your agent's skills directory:

```bash
# Linux / macOS
mkdir -p ~/.claude/skills/watch-domain
cp SKILL.md ~/.claude/skills/watch-domain/

# Windows PowerShell
New-Item -ItemType Directory -Path "$env:USERPROFILE\.claude\skills\watch-domain" -Force
Copy-Item SKILL.md "$env:USERPROFILE\.claude\skills\watch-domain\"
```

### Option 2: Using install script

```bash
# Linux / macOS
chmod +x install.sh
./install.sh

# Windows PowerShell
.\install.ps1
```

## Reference System

The skill ships with a `reference/` folder containing detailed guidance:

| File | What it covers |
|------|----------------|
| `reference/DO_DONT.md` | Universal dos/don'ts across 6 categories |
| `reference/examples/node-ts.md` | Node.js + TypeScript full walkthrough |
| `reference/examples/python.md` | Python full walkthrough |
| `reference/examples/go.md` | Go full walkthrough |
| `reference/examples/rust.md` | Rust full walkthrough |

## Usage

Once installed, activate the skill with:

```
/watch-domain
```

Or the agent may auto-trigger it when it detects a new prompt.

## Supported stacks

| Stack | Auto-detected by |
|-------|-----------------|
| Node.js + TypeScript | `package.json` + `tsconfig.json` |
| Node.js + JavaScript | `package.json` |
| Python (FastAPI/Django/Flask) | `pyproject.toml`, `requirements.txt` |
| Go | `go.mod` |
| Rust | `Cargo.toml` |
| Ruby | `Gemfile` |
| PHP | `composer.json` |
| Java | `pom.xml`, `build.gradle` |
| C# / .NET | `.csproj`, `.sln` |
| Generic | No recognized files |

## Files created by bootstrap

```
project-root/
├── domain-analysis/
│   ├── FILE_ACCESS_RULES.md
│   ├── PROPS_CONS.md
│   ├── THINKING.md
│   ├── architecture.md
│   └── steps.md
├── AGENTS.md              (if not exists)
```

## License

MIT
