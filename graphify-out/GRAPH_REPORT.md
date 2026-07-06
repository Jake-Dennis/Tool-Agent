# Graph Report - Tool-Agent  (2026-07-07)

## Corpus Check
- 22 files · ~7,696 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 270 nodes · 258 edges · 28 communities (26 shown, 2 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `bfe1d6ca`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- [[_COMMUNITY_Community 0|Community 0]]
- [[_COMMUNITY_Community 1|Community 1]]
- [[_COMMUNITY_Community 2|Community 2]]
- [[_COMMUNITY_Community 3|Community 3]]
- [[_COMMUNITY_Community 4|Community 4]]
- [[_COMMUNITY_Community 5|Community 5]]
- [[_COMMUNITY_Community 6|Community 6]]
- [[_COMMUNITY_Community 7|Community 7]]
- [[_COMMUNITY_Community 8|Community 8]]
- [[_COMMUNITY_Community 9|Community 9]]
- [[_COMMUNITY_Community 10|Community 10]]
- [[_COMMUNITY_Community 11|Community 11]]
- [[_COMMUNITY_Community 12|Community 12]]
- [[_COMMUNITY_Community 13|Community 13]]
- [[_COMMUNITY_Community 14|Community 14]]
- [[_COMMUNITY_Community 16|Community 16]]
- [[_COMMUNITY_Community 17|Community 17]]
- [[_COMMUNITY_Community 18|Community 18]]
- [[_COMMUNITY_Community 19|Community 19]]
- [[_COMMUNITY_Community 20|Community 20]]
- [[_COMMUNITY_Community 21|Community 21]]

## God Nodes (most connected - your core abstractions)
1. `Tool-Agent Architecture` - 10 edges
2. `fileHashes` - 9 edges
3. `fileHashes` - 9 edges
4. `Impact Analysis with GitNexus` - 8 edges
5. `stats` - 7 edges
6. `stats` - 7 edges
7. `Debugging with GitNexus` - 7 edges
8. `Exploring Codebases with GitNexus` - 7 edges
9. `Refactoring with GitNexus` - 7 edges
10. `orchestrator` - 6 edges

## Surprising Connections (you probably didn't know these)
- None detected - all connections are within the same source files.

## Communities (28 total, 2 thin omitted)

### Community 0 - "Community 0"
Cohesion: 0.10
Nodes (19): Checklists, code:block1 (1. impact({target: "X", direction: "upstream"})  → Map all d), code:block2 (- [ ] rename({symbol_name: "oldName", new_name: "newName", d), code:block3 (- [ ] context({name: target}) — see all incoming/outgoing re), code:block4 (- [ ] context({name: target}) — understand all callees), code:block5 (rename({symbol_name: "validateUser", new_name: "authenticate), code:block6 (impact({target: "validateUser", direction: "upstream"})), code:block7 (detect_changes({scope: "all"})) (+11 more)

### Community 1 - "Community 1"
Cohesion: 0.12
Nodes (15): branch, cacheKeys, cjkSegmentation, indexedAt, lastCommit, remoteUrl, repoPath, schemaVersion (+7 more)

### Community 2 - "Community 2"
Cohesion: 0.12
Nodes (15): branch, cacheKeys, cjkSegmentation, indexedAt, lastCommit, remoteUrl, repoPath, schemaVersion (+7 more)

### Community 3 - "Community 3"
Cohesion: 0.13
Nodes (14): After Indexing, analyze — Build or refresh the index, clean — Delete the index, code:bash (node .gitnexus/run.cjs analyze), code:bash (node .gitnexus/run.cjs status), code:bash (node .gitnexus/run.cjs clean), code:bash (node .gitnexus/run.cjs wiki), code:bash (node .gitnexus/run.cjs list) (+6 more)

### Community 4 - "Community 4"
Cohesion: 0.13
Nodes (14): Checklist, code:block1 (1. query({search_query: "<error or symptom>"})            → ), code:block2 (- [ ] Understand the symptom (error message, unexpected beha), code:block3 (query({search_query: "payment validation error"})), code:block4 (context({name: "validatePayment"})), code:cypher (MATCH path = (a)-[:CodeRelation {type: 'CALLS'}*1..2]->(b:Fu), code:block6 (trace({ from: "processCheckout", to: "fetchRates" })), code:block7 (1. query({search_query: "payment error handling"})) (+6 more)

### Community 5 - "Community 5"
Cohesion: 0.14
Nodes (13): Always Start Here, code:jsonc ({), code:text (list_repos {}               → repos 1–50,    nextOffset 50, ), code:cypher (MATCH (caller)-[:CodeRelation {type: 'CALLS'}]->(f:Function ), Control & data dependence (`pdg_query`), GitNexus Guide, Graph Schema, Paginating `list_repos` (+5 more)

### Community 6 - "Community 6"
Cohesion: 0.14
Nodes (13): Checklist, code:block1 (1. impact({target: "X", direction: "upstream"})  → What depe), code:block2 (- [ ] impact({target, direction: "upstream"}) to find depend), code:block3 (impact({), code:block4 (detect_changes({scope: "staged"})), code:block5 (1. impact({target: "validateUser", direction: "upstream"})), Example: "What breaks if I change validateUser?", Impact Analysis with GitNexus (+5 more)

### Community 7 - "Community 7"
Cohesion: 0.15
Nodes (12): Checklist, code:block1 (1. READ gitnexus://repos                          → Discover), code:block2 (- [ ] READ gitnexus://repo/{name}/context), code:block3 (query({search_query: "payment processing"})), code:block4 (context({name: "validateUser"})), code:block5 (1. READ gitnexus://repo/my-app/context       → 918 symbols, ), Example: "How does payment processing work?", Exploring Codebases with GitNexus (+4 more)

### Community 8 - "Community 8"
Cohesion: 0.08
Nodes (31): agent, orchestrator, reviewer, tester, writer, docs/**, scripts/**, description (+23 more)

### Community 9 - "Community 9"
Cohesion: 0.17
Nodes (12): capabilities, fts, graph, vectorSearch, provider, status, provider, status (+4 more)

### Community 10 - "Community 10"
Cohesion: 0.17
Nodes (12): capabilities, fts, graph, vectorSearch, provider, status, provider, status (+4 more)

### Community 11 - "Community 11"
Cohesion: 0.12
Nodes (15): Agents (defined in `opencode.json` and `.opencode/agents/`), Always Do, Always Do, Always Do, CLI, Commands (from `.opencode/commands/`), Cross-Links, GitNexus — Code Intelligence (+7 more)

### Community 12 - "Community 12"
Cohesion: 0.33
Nodes (5): Always Do, CLI, GitNexus — Code Intelligence, Never Do, Resources

### Community 16 - "Community 16"
Cohesion: 0.11
Nodes (17): code:block1 (┌─────────────────────────────────────────────────┐), Community Map (from graphify clustering), `.gitnexus/` — GitNexus Index, GitNexus (MCP Server), GitNexus Skills (6 files), Graphify (CLI + Skill), `graphify-out/` — Graphify Output, Graphify Plugin (1 file) (+9 more)

### Community 17 - "Community 17"
Cohesion: 0.22
Nodes (9): fileHashes, AGENTS.md, ARCHITECTURE.md, CLAUDE.md, graphify-out/graph.html, graphify-out/graph.json, graphify-out/GRAPH_REPORT.md, graphify-out/manifest.json (+1 more)

### Community 18 - "Community 18"
Cohesion: 0.22
Nodes (9): fileHashes, AGENTS.md, ARCHITECTURE.md, CLAUDE.md, graphify-out/graph.html, graphify-out/graph.json, graphify-out/GRAPH_REPORT.md, graphify-out/manifest.json (+1 more)

### Community 19 - "Community 19"
Cohesion: 0.22
Nodes (9): code:block2 (User asks to edit code), code:block3 (User asks about codebase), code:block4 (User gives multi-step task), code:block5 (git commit), Execution Flows, Flow 1: Code Change → Safety Check, Flow 2: New Codebase → Understanding, Flow 3: Complex Task → Orchestrator (+1 more)

### Community 20 - "Community 20"
Cohesion: 0.40
Nodes (4): Agent Reference, Command Reference, Quick Start, Tool-Agent Documentation

### Community 21 - "Community 21"
Cohesion: 0.40
Nodes (5): command, graph, reindex, description, description

## Knowledge Gaps
- **167 isolated node(s):** `$schema`, `description`, `mode`, `model`, `prompt` (+162 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `capabilities` connect `Community 9` to `Community 1`?**
  _High betweenness centrality (0.009) - this node is a cross-community bridge._
- **Why does `capabilities` connect `Community 10` to `Community 2`?**
  _High betweenness centrality (0.009) - this node is a cross-community bridge._
- **What connects `$schema`, `description`, `mode` to the rest of the system?**
  _167 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Community 0` be split into smaller, more focused modules?**
  _Cohesion score 0.1 - nodes in this community are weakly interconnected._
- **Should `Community 1` be split into smaller, more focused modules?**
  _Cohesion score 0.125 - nodes in this community are weakly interconnected._
- **Should `Community 2` be split into smaller, more focused modules?**
  _Cohesion score 0.125 - nodes in this community are weakly interconnected._
- **Should `Community 3` be split into smaller, more focused modules?**
  _Cohesion score 0.13333333333333333 - nodes in this community are weakly interconnected._