---
name: memory-extract
description: Extract durable facts, decisions, preferences, and conventions from the current conversation and save them to appropriate memory files. Use after complex discussions, debugging sessions, architecture decisions, or when valuable information was discovered that should persist across sessions. Triggers on "save this to memory", "remember this", "extract memories", "don't forget", "note this for later", "persist this", "update memory with what we learned".
---

# Memory Extract — Save Valuable Information to Persistent Memory

Analyze recent conversation and extract information worth persisting to memory files.

## What to Extract

### High Value (Always Save)
- **Architecture decisions**: "We chose X because Y" → MEMORY.md
- **Working rules**: "Always do X before Y" → MEMORY.md
- **Environment facts**: New port, service, path, domain discovered → MEMORY.md or TOOLS.md
- **Project conventions**: Coding style, naming, structure decisions → MEMORY.md
- **Safety rules**: "Never do X without confirmation" → MEMORY.md
- **User preferences**: Communication style, workflow preferences → USER.md

### Medium Value (Save if Specific)
- **Bug root causes**: "Service X fails when Y because Z" → memory/YYYY-MM-DD.md
- **Deployment notes**: Steps taken, order matters → memory/YYYY-MM-DD.md
- **Configuration discoveries**: Non-obvious config that took effort to find → appropriate file
- **Integration details**: How system A connects to system B → MEMORY.md or topic file

### Low Value (Skip)
- Trivial Q&A exchanges
- Temporary debugging steps that led nowhere
- Generic knowledge the model already has
- Information already in memory files

## Process

### Step 1: Scan Recent Conversation

Review the conversation for extractable information. Focus on:
- Messages where decisions were made
- Messages where new facts were discovered
- Messages where rules were established
- Messages where problems were solved (the root cause + fix)

### Step 2: Check Existing Memory

Before writing anything, read:
1. `MEMORY.md` — check for duplicates
2. `memory/` directory listing — check for today's file and recent entries
3. Relevant topic files if they exist

Skip any fact that already exists in memory.

### Step 3: Categorize and Write

For each extracted fact, determine the destination:

| Destination | Content Type | Lifespan |
|------------|-------------|----------|
| `MEMORY.md` | Durable facts, rules, conventions | Permanent |
| `TOOLS.md` | Ports, services, domains, paths | Permanent (environment) |
| `USER.md` | User preferences, timezone, style | Permanent (personal) |
| `memory/YYYY-MM-DD.md` | Progress notes, temporary context, session-specific findings | Days to weeks |
| `memory/<topic>.md` | Topic-specific reference | Medium-term |

### Step 4: Write with Structure

When writing to memory files:

**For MEMORY.md** — append under the appropriate existing section. If no section fits, add a new subsection. Use bullet points.

```markdown
## Working Rules
- New rule: description (date established)
```

**For dated files** — use timestamp headers:

```markdown
## HH:MM — Topic
- Fact 1
- Fact 2
```

**For topic files** — use clear headings and maintain existing structure.

### Step 5: Report

Tell the user what was extracted and where it was saved:

```
Extracted N items from this session:
- MEMORY.md: added 2 entries (working rules, environment facts)
- memory/2026-03-31.md: added 3 entries (debug findings, deployment notes)
- Skipped 1 duplicate (already in MEMORY.md)
```

## Rules

- Never overwrite existing content — append or update
- Use concise bullet points, not prose
- Include the date when a rule was established
- For MEMORY.md edits, show the diff and get confirmation before writing
- For dated memory files, write directly (low risk)
- Prefer updating an existing entry over creating a duplicate
- Maximum 10 items per extraction — if more, prioritize by value
