# Graph Report - Tool-Agent  (2026-07-07)

## Corpus Check
- 14 files · ~5,310 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 185 nodes · 171 edges · 16 communities (14 shown, 2 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `0f6eb99f`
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

## God Nodes (most connected - your core abstractions)
1. `Impact Analysis with GitNexus` - 8 edges
2. `stats` - 7 edges
3. `stats` - 7 edges
4. `Debugging with GitNexus` - 7 edges
5. `Exploring Codebases with GitNexus` - 7 edges
6. `Refactoring with GitNexus` - 7 edges
7. `orchestrator` - 6 edges
8. `Commands` - 6 edges
9. `GitNexus Guide` - 6 edges
10. `permission` - 5 edges

## Surprising Connections (you probably didn't know these)
- None detected - all connections are within the same source files.

## Communities (16 total, 2 thin omitted)

### Community 0 - "Community 0"
Cohesion: 0.10
Nodes (19): Checklists, code:block1 (1. impact({target: "X", direction: "upstream"})  → Map all d), code:block2 (- [ ] rename({symbol_name: "oldName", new_name: "newName", d), code:block3 (- [ ] context({name: target}) — see all incoming/outgoing re), code:block4 (- [ ] context({name: target}) — understand all callees), code:block5 (rename({symbol_name: "validateUser", new_name: "authenticate), code:block6 (impact({target: "validateUser", direction: "upstream"})), code:block7 (detect_changes({scope: "all"})) (+11 more)

### Community 1 - "Community 1"
Cohesion: 0.12
Nodes (16): cacheKeys, cjkSegmentation, fileHashes, opencode.json, indexedAt, lastCommit, remoteUrl, repoPath (+8 more)

### Community 2 - "Community 2"
Cohesion: 0.12
Nodes (16): cacheKeys, cjkSegmentation, fileHashes, opencode.json, indexedAt, lastCommit, remoteUrl, repoPath (+8 more)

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
Cohesion: 0.15
Nodes (12): agent, orchestrator, description, mode, model, permission, prompt, bash (+4 more)

### Community 9 - "Community 9"
Cohesion: 0.17
Nodes (12): capabilities, fts, graph, vectorSearch, provider, status, provider, status (+4 more)

### Community 10 - "Community 10"
Cohesion: 0.17
Nodes (12): capabilities, fts, graph, vectorSearch, provider, status, provider, status (+4 more)

### Community 11 - "Community 11"
Cohesion: 0.22
Nodes (8): Always Do, Always Do, CLI, GitNexus — Code Intelligence, Graphify — Knowledge Graph, Never Do, Never Do, Resources

### Community 12 - "Community 12"
Cohesion: 0.33
Nodes (5): Always Do, CLI, GitNexus — Code Intelligence, Never Do, Resources

## Knowledge Gaps
- **118 isolated node(s):** `$schema`, `description`, `mode`, `model`, `read` (+113 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `capabilities` connect `Community 9` to `Community 1`?**
  _High betweenness centrality (0.013) - this node is a cross-community bridge._
- **Why does `capabilities` connect `Community 10` to `Community 2`?**
  _High betweenness centrality (0.013) - this node is a cross-community bridge._
- **What connects `$schema`, `description`, `mode` to the rest of the system?**
  _118 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Community 0` be split into smaller, more focused modules?**
  _Cohesion score 0.1 - nodes in this community are weakly interconnected._
- **Should `Community 1` be split into smaller, more focused modules?**
  _Cohesion score 0.11764705882352941 - nodes in this community are weakly interconnected._
- **Should `Community 2` be split into smaller, more focused modules?**
  _Cohesion score 0.11764705882352941 - nodes in this community are weakly interconnected._
- **Should `Community 3` be split into smaller, more focused modules?**
  _Cohesion score 0.13333333333333333 - nodes in this community are weakly interconnected._