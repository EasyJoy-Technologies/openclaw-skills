---
name: code-search
description: Fast codebase search combining glob file matching and ripgrep content search. Find files by pattern, search code by regex, explore project structure. Use when needing to find files, search for patterns in code, understand codebase structure, locate definitions, trace usage of functions/variables, or explore unfamiliar projects. Triggers on "find files", "search code", "grep for", "where is", "find all uses of", "explore this codebase", "project structure".
---

# Code Search — Fast Codebase Exploration

Efficient codebase search combining file pattern matching and content search. Always prefer these methods over raw shell grep.

## Capabilities

### 1. File Search (Glob)

Find files by name pattern, sorted by modification time (newest first).

```bash
# Find by extension
find <dir> -type f -name "*.ts" | head -50

# Find by glob pattern
find <dir> -type f \( -name "*.test.ts" -o -name "*.spec.ts" \)

# Find recently modified files
find <dir> -type f -name "*.ts" -mtime -7 | head -30

# Find by path pattern
find <dir> -path "*/services/*.ts" -type f
```

When to use: Need to find files by name, discover project structure, find config files, locate test files.

### 2. Content Search (Ripgrep)

Search file contents with full regex support. Always use `rg` instead of `grep` when available.

```bash
# Basic search (shows matching files only)
rg -l "pattern" <dir>

# Search with context lines
rg -n -C 2 "pattern" <dir>

# Regex search
rg -n "function\s+\w+Handler" <dir> --type ts

# Search with file type filter
rg -n "import.*from" --type ts <dir>
rg -n "def " --type py <dir>

# Search with glob filter
rg -n "TODO" -g "*.ts" -g "!node_modules" <dir>

# Count matches per file
rg -c "pattern" <dir>

# Multiline search
rg -n -U "interface\s*\{[^}]*\}" <dir> --type ts
```

When to use: Find function definitions, trace imports, locate string usage, find TODOs, search for patterns across codebase.

### 3. Project Structure Discovery

For exploring unfamiliar projects, use this sequence:

1. **Top-level structure**: `find <dir> -maxdepth 2 -type d | sort | head -50`
2. **Key config files**: `find <dir> -maxdepth 2 -name "package.json" -o -name "tsconfig.json" -o -name "Makefile" -o -name "*.toml" -o -name "*.yaml" | sort`
3. **Entry points**: `rg -l "main\(|export default|app\." <dir> --type ts --type js | head -20`
4. **File type distribution**: `find <dir> -type f | sed 's/.*\.//' | sort | uniq -c | sort -rn | head -15`

## Search Strategy

### For "Where is X defined?"
```bash
rg -n "(?:function|class|const|let|var|type|interface|export)\s+X" <dir> --type ts
```

### For "What calls/uses X?"
```bash
rg -n "X\(" <dir> --type ts -g "!*.test.*" -g "!*.spec.*"
```

### For "What changed recently?"
```bash
git log --oneline -20
git diff --stat HEAD~5
git log --all --oneline --diff-filter=M -- "*.ts" | head -20
```

### For "Show me the API surface"
```bash
rg -n "export\s+(function|class|const|type|interface)" <dir>/src --type ts | head -40
```

## Tips

- Always exclude `node_modules`, `.git`, `dist`, `build` from searches: use `-g "!node_modules"` or `--ignore-file`
- For large results, pipe through `head -N` to avoid flooding context
- When searching for exact strings with special chars, use `rg -F "literal string"`
- Prefer `rg -l` (file list only) for initial discovery, then `rg -n -C 2` for details on interesting files
- If `rg` is not installed, fall back to `grep -rn --include="*.ts"` but note it's slower
