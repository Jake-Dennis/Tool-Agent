<!-- gitnexus:start -->
# GitNexus — Code Intelligence

This project is indexed by GitNexus as **Tool-Agent** (85 symbols, 78 relationships, 0 execution flows). Use the GitNexus MCP tools to understand code, assess impact, and navigate safely.

> Index stale? Run `node .gitnexus/run.cjs analyze` from the project root — it auto-selects an available runner. No `.gitnexus/run.cjs` yet? `npx gitnexus analyze` (npm 11 crash → `npm i -g gitnexus`; #1939).

## Always Do

- **MUST run impact analysis before editing any symbol.** Before modifying a function, class, or method, run `impact({target: "symbolName", direction: "upstream"})` and report the blast radius (direct callers, affected processes, risk level) to the user.
- **MUST run `detect_changes()` before committing** to verify your changes only affect expected symbols and execution flows. For regression review, compare against the default branch: `detect_changes({scope: "compare", base_ref: "main"})`.
- **MUST warn the user** if impact analysis returns HIGH or CRITICAL risk before proceeding with edits.
- When exploring unfamiliar code, use `query({search_query: "concept"})` to find execution flows instead of grepping. It returns process-grouped results ranked by relevance.
- When you need full context on a specific symbol — callers, callees, which execution flows it participates in — use `context({name: "symbolName"})`.
- For security review, `explain({target: "fileOrSymbol"})` lists taint findings (source→sink flows; needs `analyze --pdg`).

## Never Do

- NEVER edit a function, class, or method without first running `impact` on it.
- NEVER ignore HIGH or CRITICAL risk warnings from impact analysis.
- NEVER rename symbols with find-and-replace — use `rename` which understands the call graph.
- NEVER commit changes without running `detect_changes()` to check affected scope.

## Resources

| Resource | Use for |
|----------|---------|
| `gitnexus://repo/Tool-Agent/context` | Codebase overview, check index freshness |
| `gitnexus://repo/Tool-Agent/clusters` | All functional areas |
| `gitnexus://repo/Tool-Agent/processes` | All execution flows |
| `gitnexus://repo/Tool-Agent/process/{name}` | Step-by-step execution trace |

## CLI

| Task | Read this skill file |
|------|---------------------|
| Understand architecture / "How does X work?" | `.claude/skills/gitnexus/gitnexus-exploring/SKILL.md` |
| Blast radius / "What breaks if I change X?" | `.claude/skills/gitnexus/gitnexus-impact-analysis/SKILL.md` |
| Trace bugs / "Why is X failing?" | `.claude/skills/gitnexus/gitnexus-debugging/SKILL.md` |
| Rename / extract / split / refactor | `.claude/skills/gitnexus/gitnexus-refactoring/SKILL.md` |
| Tools, resources, schema reference | `.claude/skills/gitnexus/gitnexus-guide/SKILL.md` |
| Index, status, clean, wiki CLI commands | `.claude/skills/gitnexus/gitnexus-cli/SKILL.md` |

<!-- gitnexus:end -->

# Tool-Agent — Agent & Skill Cross-Reference

This project has a team of agents and a set of skills that work together:

## Agents (defined in `opencode.json` and `.opencode/agents/`)

| Agent | File | Purpose |
|-------|------|---------|
| **orchestrator** | `opencode.json` | Decomposes tasks, delegates to sub-agents, tracks progress |
| **reviewer** | `.opencode/agents/reviewer.md` | Code review (style, bugs, edge cases) |
| **tester** | `.opencode/agents/tester.md` | Write and run tests |
| **writer** | `.opencode/agents/writer.md` | Write and update documentation |

## Skills (from `.claude/skills/gitnexus/`)

| Skill | Used By | When |
|-------|---------|------|
| `gitnexus-exploring` | orchestrator, reviewer | Understanding unfamiliar code |
| `gitnexus-impact-analysis` | orchestrator, reviewer | Before any edit — check blast radius |
| `gitnexus-debugging` | orchestrator, tester | Tracing bugs through call chains |
| `gitnexus-refactoring` | orchestrator | Safe rename/extract/refactor |
| `gitnexus-guide` | all | Tool/resource/schema reference |
| `gitnexus-cli` | all | Running analyze/status/clean |

## Commands (from `.opencode/commands/`)

| Command | Usage | What it does |
|---------|-------|-------------|
| `/setup` | `opencode run setup` | Fresh-clone setup — installs GitNexus + Graphify, indexes the project |
| `/reindex` | `opencode run reindex` | Reindex both GitNexus and Graphify (auto-installs missing tools) |
| `/graph` | `opencode run graph "query"` | Query the knowledge graph |

## Always Do (Tool Availability)

Before using any GitNexus or Graphify tool, verify it is available:
- **GitNexus MCP tools** — try running `impact()` or `context()`. If the tool is missing, run `scripts/setup.ps1` to install.
- **Graphify CLI** — run `graphify --version`. If not found, run `uv tool install graphifyy`.
- **Knowledge graph** — check `graphify-out/graph.json` exists. If not, run `graphify update .` (code-only, no API needed).
- **Auto-update** — run `scripts/reindex.ps1` periodically (or `/reindex`). It checks for newer versions of both tools and upgrades automatically.

<!-- graphify:start -->
# Graphify — Knowledge Graph

This project may have a knowledge graph at `graphify-out/graph.json` (built via `/graphify .`). If it exists, prefer Graphify for architecture and codebase questions.

## Always Do

- **For codebase understanding** — use `graphify query "<question>"` to get a scoped subgraph instead of grepping or reading raw files.
- **For architecture questions** — read `graphify-out/GRAPH_REPORT.md` for god nodes, communities, and surprising connections.
- **For tracing relationships** — use `graphify path "SymbolA" "SymbolB"` to find the shortest connection path.
- **For deep dives** — use `graphify explain "SymbolName"` to see all connections with confidence tags.

## Never Do

- NEVER grep for concepts across many files when `graphify query` can return a scoped subgraph in one call.
- NEVER read individual files one by one for architecture understanding — consult the graph first.

## Cross-Links

The Graphify knowledge graph (`graphify-out/graph.json`) is referenced by:
- **AGENTS.md** — this file (the Graphify section you're reading now)
- **orchestrator agent** (opencode.json) — uses graphify for architecture questions
- **writer agent** (`.opencode/agents/writer.md`) — uses graphify for doc relationship discovery

To rebuild after code changes: `graphify update .` or `git commit` (auto via post-commit hook).

<!-- graphify:end -->
