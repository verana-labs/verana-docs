---
title: Versions and roadmap
description: "v3, v4 and v5 of the specifications and the software, and what each changed."
sidebar_position: 3
---

# Versions and roadmap

The specifications and the software move together in numbered versions. This documentation is v4.

| Version | Specifications | What it brought | Networks |
|---|---|---|---|
| v3 | Verifiable Trust v3, VPR v3 | The minimum viable model: trust registries, permissions, validation processes, DID directory, trust deposits | the 2025 testnet |
| v4 | Verifiable Trust v4, VPR v4, component specifications | Ecosystems and participants replace trust registries and permissions; corporations as group-governed actors with operators and agents; multi-asset pricing with exchange rates; the Badge credential; VS Agent with vt-flow, OpenID4VC and AnonCreds; indexer with trust resolution and TRQP; the trust graph; the MCP server | devnet, testnet from 13 October 2026 |
| v5 | drafts | Planned: a schema authorization policy extension, council-based governance, tokenomics updates, a visualizer specification | pre-releases only |
| v6 | planned | Trust Spanning Protocol, multi-tenant agents, delegation for AI agents, HSM and enclave custody, vLEI and personhood credentials as additional trust sources | |

```mermaid
flowchart LR
  V3[v3<br/>archived] --> V4[v4<br/>live on devnet and testnet]
  V4 --> V5[v5<br/>draft specifications]
  V5 --> V6[v6<br/>planned]
```

## Current releases

The newest release of each component. A public network can run another version. To see what a network runs, look at the **Status** block at the bottom of the frontend sidebar, on [testnet](https://app.testnet.verana.network) or [devnet](https://app.devnet.verana.network). It shows the versions of the node (**Network**), the indexer, the graph and the frontend.

| Component | Release |
|---|---|
| Node | v0.10.8 |
| Indexer | v3.2.0 |
| VS Agent | v2.1.0 |
| Frontend | v0.25.0 |
| Trust graph | v1.0.0 |
| Visualizer | v2.0.0 |

Component release numbers do not follow the specification version: each component is versioned on its own.

## v5

v5 is being specified and implemented. It is not what testnet or devnet run. You can read the drafts of [Verifiable Trust v5](https://verana-labs.github.io/verifiable-trust-spec/), [VPR v5](https://verana-labs.github.io/verifiable-trust-vpr-spec/) and the [v5 indexer specification](https://github.com/verana-labs/verana-spec/blob/main/v5/verana-indexer/spec.md). Drafts can change.

The [roadmap](https://github.com/verana-labs/verana-spec/blob/main/ROADMAP.md) in verana-spec is the source for scope and planning. The version dropdown of this site switches between the v4 documentation (current) and the archived v3 pages.
