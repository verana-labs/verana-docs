---
title: Versions and roadmap
description: "Where v5 stands, and what it changes."
sidebar_position: 6
---

# Versions and roadmap

This is the v5 documentation. v5 has no stable release and no public network yet.

```mermaid
flowchart LR
  A["v3"] --> B["v4<br/>current networks"] --> C["v5<br/>new network"]
```

## Where v5 stands

| Part | State |
|---|---|
| Registry, trust and indexer specifications | Published as drafts of the next version |
| Node | Pre-release [`v5.0.0-dev.1`](https://github.com/verana-labs/verana-node/releases/tag/v5.0.0-dev.1) |
| Indexer | Pre-release [`v5.0.0-dev.2`](https://github.com/verana-labs/verana-indexer/tree/v5.0.0-dev.2) |
| Frontend and hosting provider | Draft specifications ([frontend](https://github.com/verana-labs/verana-spec/blob/main/v5/verana-frontend/spec.md), [hosting provider](https://github.com/verana-labs/verana-spec/blob/main/v5/hosting-provider/spec.md)), no v5 software |
| VS Agent | Draft specification ([verana-spec, v5/vs-agent](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md)), no v5 software |
| MCP server | Draft specification in an open pull request ([verana-spec #166](https://github.com/verana-labs/verana-spec/pull/166)), no v5 software |
| Graph | Draft specification in an open pull request ([verana-spec #154](https://github.com/verana-labs/verana-spec/pull/154)), no v5 software |

## What v5 brings

Accreditations on registered services, a declaration on each credential schema, council governance, trust units, exclusion, sponsorship, one network gas price and a distribution pool. See [From v4](../../build/from-v4/index.md).

v5 starts from a new genesis. It does not upgrade a v4 chain.

## Earlier versions

v4 runs on the current public networks and has its own documentation. v3 pages are archived.

## Where next

- [Environments](./environments.md)
- Specifications: [Specifications](../../reference/specifications.md)
