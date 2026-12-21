# scoop-bucket

[Scoop](https://scoop.sh) bucket for The 40 Thieves tools.

## Install

```powershell
scoop bucket add the-40-thieves https://github.com/The-40-Thieves/scoop-bucket
scoop install the-40-thieves/agent-graph
```

Upgrade later with `scoop update agent-graph`.

## Manifests

- `agent-graph`: turns transcripts from Claude Code, Codex, Cursor and other
  coding agents into one queryable graph. Installs the `agent-graph` CLI and the
  `agent-graph-mcp` server from the prebuilt Windows x86_64 archive on each
  GitHub release. Homepage: https://github.com/The-40-Thieves/agent-graph

## Updates

`bump-agent-graph.yml` checks for a new release every 6 hours. It recomputes the
archive's sha256 and requires the release's manifest to match before it prepares
a review branch. A maintainer opens and merges the pull request.
