---
description: Query the Graphify knowledge graph. Usage: /graph <question>
---

Run `graphify query "$ARGUMENTS"` to query the knowledge graph using BFS traversal. If that fails due to encoding, run instead with `$env:PYTHONUTF8=1; graphify query "$ARGUMENTS"`. Return the traversal results and explain the connections found.
