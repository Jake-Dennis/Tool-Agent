---
description: One-time project setup for fresh clones. Installs GitNexus, Graphify, indexes the repo, and builds the initial graph.
agent: orchestrator
---

Run `scripts/setup.ps1` in PowerShell to:
1. Install GitNexus (if missing) via `npm install -g gitnexus`
2. Run `gitnexus analyze --force` to index the codebase
3. Install Graphify (if missing) via `uv tool install graphifyy`
4. Run `graphify update .` to build the code knowledge graph

After setup completes, tell the user to restart opencode and that they can now use `/reindex` to stay updated.
