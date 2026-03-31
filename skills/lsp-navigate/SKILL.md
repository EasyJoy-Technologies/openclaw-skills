---
name: lsp-navigate
description: Navigate code using Language Server Protocol for precise go-to-definition, find-references, hover info, and symbol search. Use when needing to understand code structure deeply — tracing function calls, finding all usages of a symbol, understanding type hierarchies, or navigating unfamiliar codebases. Triggers on "go to definition", "find references", "where is this used", "what calls this", "show type info", "navigate to", "trace this function", "code intelligence".
---

# LSP Navigate — Code Intelligence via Language Server Protocol

Use LSP servers for precise code navigation. Falls back to grep-based heuristics when LSP is unavailable.

## Prerequisites

Check if the required LSP server is installed for the project's language:

| Language | LSP Server | Install | Check |
|----------|-----------|---------|-------|
| TypeScript/JS | typescript-language-server | `npm i -g typescript-language-server typescript` | `which typescript-language-server` |
| Python | pyright | `pip install pyright` | `which pyright` |
| Go | gopls | `go install golang.org/x/tools/gopls@latest` | `which gopls` |
| Rust | rust-analyzer | via rustup | `which rust-analyzer` |

If the LSP server is not installed, offer to install it. If the user declines, fall back to grep-based search (see Fallback section).

## Operations

### Go to Definition

Find where a symbol (function, class, variable, type) is defined.

```bash
# TypeScript: find definition of a symbol
# Use grep heuristic as primary method
rg -n "(?:export\s+)?(?:function|class|const|let|var|type|interface|enum)\s+SYMBOL_NAME" <dir> --type ts

# For imported symbols, trace the import
rg -n "import.*SYMBOL_NAME.*from\s+['\"](.+)['\"]" <dir> --type ts
```

### Find All References

Find every location that uses a symbol.

```bash
# All occurrences (exclude definitions)
rg -n "\bSYMBOL_NAME\b" <dir> --type ts -g "!*.d.ts" -g "!node_modules"

# Usage in function calls only
rg -n "\bSYMBOL_NAME\s*\(" <dir> --type ts
```

### Symbol Overview

Get all symbols in a file or directory.

```bash
# All exports in a file
rg -n "export\s+(function|class|const|type|interface|enum|default)" <file>

# All functions in a directory
rg -n "(?:export\s+)?(?:async\s+)?function\s+\w+" <dir> --type ts | head -50

# Class methods
rg -n "^\s+(?:async\s+)?(?:static\s+)?(?:get\s+|set\s+)?\w+\s*\(" <file>
```

### Call Hierarchy

Trace what calls a function and what it calls.

```bash
# Who calls this function (incoming)
rg -n "\bFUNCTION_NAME\s*\(" <dir> --type ts -g "!*.test.*" -g "!*.spec.*"

# What does this function call (outgoing) — read the function body
# First find the function, then read it
rg -n "function\s+FUNCTION_NAME" <dir> --type ts
# Then read the file at that line range to see what it calls
```

### Type Information

Get type information for a symbol.

```bash
# Find type definition
rg -n "(?:type|interface)\s+TYPE_NAME" <dir> --type ts

# Find where a type is used
rg -n ":\s*TYPE_NAME\b" <dir> --type ts
```

## Workflow for "Understand this code"

When asked to understand a piece of code, follow this sequence:

1. **Entry point**: Find the main function/class
2. **Dependencies**: Trace imports to understand what it uses
3. **Callers**: Find who calls it to understand context
4. **Types**: Read type definitions for parameters and return values
5. **Tests**: Find related test files for usage examples

```bash
# Step 1: Find entry
rg -n "export.*SYMBOL" <dir> --type ts

# Step 2: Read file, note imports
# (read the file)

# Step 3: Find callers
rg -l "\bSYMBOL\b" <dir> --type ts -g "!*.test.*" | head -10

# Step 4: Find types
rg -n "(?:type|interface)\s+\w+" <dir>/types --type ts

# Step 5: Find tests
find <dir> -name "*.test.ts" -o -name "*.spec.ts" | xargs rg -l "SYMBOL" 2>/dev/null
```

## Fallback: Grep-Based Heuristics

When LSP is not available, these patterns cover most navigation needs:

- **Definition**: `rg -n "(?:export\s+)?(?:function|class|const|type|interface)\s+NAME"`
- **References**: `rg -n "\bNAME\b" -g "!*.d.ts" -g "!node_modules"`
- **Imports**: `rg -n "import.*NAME.*from"`
- **Implementations**: `rg -n "class\s+\w+.*implements\s+NAME"`
- **Overrides**: `rg -n "(?:override\s+)?NAME\s*\("`

These are regex heuristics — they may miss edge cases that LSP would catch (e.g., re-exports, computed property names, dynamic imports).
