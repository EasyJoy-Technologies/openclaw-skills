# OpenClaw Skills — Development Optimization Pack

A collection of skills that enhance [OpenClaw](https://github.com/openclaw/openclaw) for software development workflows. Inspired by capabilities found in modern AI coding assistants.

## Skills

| Skill | Description |
|-------|-------------|
| **code-simplify** | Three-way parallel code review: reuse, quality, and efficiency checks on your git diff |
| **code-search** | Fast codebase search using ripgrep + glob patterns |
| **code-navigate** | Grep-based code navigation — definitions, references, call hierarchy, symbol overview |
| **memory-extract** | Extract durable facts and decisions from conversations into persistent memory files |
| **memory-organizer** | Audit memory files for duplicates, outdated entries, and bloat |
| **session-summary** | Structured session progress capture — decisions, changes, open items |
| **magic-docs** | Self-maintaining documentation via `# MAGIC DOC:` headers |

## Requirements

- [OpenClaw](https://github.com/openclaw/openclaw) installed and running
- `ripgrep` (`rg`) recommended for code-search and code-navigate

```bash
# Debian/Ubuntu
apt-get install -y ripgrep

# macOS
brew install ripgrep
```

## Installation

### Install all skills

```bash
git clone https://github.com/EasyJoy-Technologies/openclaw-skills.git
cd openclaw-skills
./install.sh
```

### Install a single skill

```bash
cp -r skills/<skill-name> ~/.openclaw/skills/<skill-name>
```

### Verify

```bash
openclaw skills check
```

All installed skills should appear as `📦` (eligible).

## Uninstall

```bash
# Remove a single skill
rm -rf ~/.openclaw/skills/<skill-name>

# Remove all skills from this pack
for d in skills/*/; do rm -rf ~/.openclaw/skills/$(basename "$d"); done
```

## Recommended: Automatic Behaviors

For maximum value, add these rules to your agent's `AGENTS.md` (under `## Automatic Behaviors`):

```markdown
### Memory Extract (on task completion)
- **After completing a complex multi-step task**: write outcome, decisions, and new rules to memory.
- Do NOT extract trivial Q&A or information already in memory.

### Code Quality Review (on code changes)
- **After making code changes**: before committing, review the diff — check for duplicated logic, quality issues, and efficiency problems.

### Magic Docs (on relevant discovery)
- When reading a file that starts with `# MAGIC DOC:`, remember it.
- If new relevant information is discovered later, update the document.

### Code Search (prefer structured search)
- Prefer `rg` (ripgrep) over raw `grep`. Exclude `node_modules`, `.git`, `dist`, `build`.
```

## How Skills Work

Skills are prompt-based modules. OpenClaw reads the `SKILL.md` frontmatter (`name` + `description`) to decide when to activate a skill. The body is loaded only when triggered.

- Skills live in `~/.openclaw/skills/<name>/`
- Each skill has a `SKILL.md` with YAML frontmatter
- OpenClaw upgrades do not affect user skills (they're outside the install directory)

## Contributing

1. Fork this repo
2. Add or improve a skill under `skills/<name>/SKILL.md`
3. Follow the [OpenClaw skill spec](https://docs.openclaw.ai)
4. Submit a PR

## License

MIT
