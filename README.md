# 🧠 project-memory

> A portable AI memory system for any project. Drop it in, and your AI never forgets.

Designed for **Antigravity (Gemini CLI)** but works with any AI tool that supports system context files.

---

## The Problem

Every new AI session starts from zero. You re-explain the stack, re-justify decisions, re-describe where you left off. It's friction that kills flow.

## The Solution

A `.memory/` folder that lives in your project. Your AI reads it at the start of every session and updates it automatically as you work.

---

## Structure

```
.memory/
├── SKILL.md        ← AI reads this — knows how to manage all other files
├── INDEX.md        ← Master session log (auto-updated)
├── CONTEXT.md      ← Project goals, audience, constraints
├── STACK.md        ← Tech, tools, APIs, environment
├── DECISIONS.md    ← Key choices + rationale (never deleted)
├── PROGRESS.md     ← Live state: done / in progress / next / blocked
└── NOTES.md        ← Catch-all: research, links, ideas, snippets
```

---

## Quick Start

### 1. Clone this repo somewhere permanent

```bash
git clone https://github.com/YOUR_USERNAME/project-memory.git ~/tools/project-memory
```

### 2. Bootstrap any project

```bash
cd /your/project
bash ~/tools/project-memory/init-memory.sh "My Project Name"
```

### 3. Start your Antigravity session

```
@agency-memory-manager let's get started
```

### 4. Wrap up

Just say: `wrap up for today`

---

## How Updates Work

| You mention... | Updated file |
|---|---|
| Project goal, scope, audience | `CONTEXT.md` |
| A tool, language, framework, API | `STACK.md` |
| A choice or "we decided to..." | `DECISIONS.md` |
| Task done, blocker, next step | `PROGRESS.md` |
| Link, idea, snippet, research | `NOTES.md` |
| Session summary | `INDEX.md` |

---

## License

MIT — fork it, adapt it, use it however you like.
