---
name: session-summary
description: Summarize the current session's key decisions, changes, findings, and next steps into a structured markdown note. Use at the end of a work session, before context switch, before /new or /reset, or when the conversation has been long and complex. Triggers on "summarize session", "wrap up", "session notes", "what did we do", "save progress", "before I forget", "end of session".
---

# Session Summary — Capture Session Progress

Analyze the current conversation and produce a structured summary capturing all important information worth remembering.

## When to Run

- End of a work session
- Before `/new` or `/reset`
- After completing a complex multi-step task
- When conversation is getting long and key decisions might be lost
- User requests a summary

## Process

### Step 1: Scan the Conversation

Review the entire conversation history for:

1. **Decisions made** — architectural choices, tool selections, approach decisions
2. **Changes applied** — files created/modified/deleted, configs changed, services restarted
3. **Problems found** — bugs discovered, root causes identified, failure modes
4. **Problems solved** — what was broken, what fixed it, the resolution
5. **Open items** — things deferred, questions unanswered, next steps mentioned
6. **Facts learned** — new information about the environment, codebase, or domain
7. **Rules established** — new conventions, safety rules, or policies agreed upon

### Step 2: Write the Summary

Write to `memory/YYYY-MM-DD.md` (today's date). If the file exists, append a new section with a timestamp header.

Format:

```markdown
## Session: HH:MM — Brief Topic Description

### Decisions
- Decision 1: rationale
- Decision 2: rationale

### Changes
- `path/to/file`: what changed and why
- Service X: restarted because Y

### Issues Found
- Issue description → resolution (or "OPEN" if unresolved)

### Key Facts
- Fact that should be remembered for future sessions

### Next Steps
- [ ] Action item 1
- [ ] Action item 2

### Rules/Conventions Established
- New rule: description (consider promoting to MEMORY.md)
```

### Step 3: Promote Durable Facts

If any facts or rules from this session are durable (will matter beyond today):
1. Check if they already exist in MEMORY.md
2. If not, propose adding them (show the exact addition)
3. Wait for user confirmation before modifying MEMORY.md

## Rules

- Be concise — bullet points, not paragraphs
- Include file paths for any changes mentioned
- Use ISO dates (YYYY-MM-DD) and 24h time
- Don't duplicate information already in MEMORY.md
- If the session was trivial (simple Q&A, no changes), say so rather than generating empty sections
- Omit empty sections rather than writing "None"
