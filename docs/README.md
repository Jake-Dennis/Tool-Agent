# Tool-Agent Documentation

This directory contains project documentation.

## Quick Start

This project is an AI-agent workspace. To get started:

1. **Reindex periodically** — run `/reindex` or `scripts/reindex.ps1` to keep both GitNexus and Graphify up to date
2. **Query the graph** — run `/graph <question>` to explore codebase relationships
3. **Use the orchestrator** — select the orchestrator agent for multi-step tasks that need planning and delegation

## Command Reference

| Command | Description |
|---------|-------------|
| `/reindex` | Reindex GitNexus and Graphify |
| `/graph <query>` | Query the knowledge graph (BFS) |
| `/graph path A B` | Shortest path between two concepts |
| `/graphify .` | Build/full rebuild the knowledge graph |

## Agent Reference

| Agent | When to use |
|-------|-------------|
| **orchestrator** | Multi-step tasks, planning, delegation |
| **reviewer** | Code review, style checks, bug hunting |
| **tester** | Writing and running tests |
| **writer** | Writing documentation |
