---
title: Environments
description: "Devnet, testnet and mainnet: what each is for and what you can expect from it."
sidebar_position: 2
---

# Environments

| Network | Purpose | Stability | Status |
|---|---|---|---|
| devnet | integration work by the component teams; the first network to receive a new version | reset without notice | v4 |
| testnet | the network everyone builds and demonstrates on; public indexer, frontend, faucet, playground, demo casts | stable within a version; coin has no value | v4 from 13 October 2026 |
| mainnet | production | | planned for 2027 |

```mermaid
flowchart LR
  DEV[devnet<br/>integration work] -->|new versions arrive here first| TEST[testnet<br/>build and demonstrate]
  TEST -->|planned| MAIN[mainnet<br/>production]
```

Testnet is where the guides in this documentation are verified, and where the playground, the demo ecosystems and the listed wallets run. Its coin is free from the faucet. Endpoints, chain identifiers and peers are in [Environments and endpoints](../../build/run-infrastructure/environments/10-environments.md).

The services that come with devnet and testnet (the ECS ecosystem, the playground, the demos) each belong to a corporation: [Who runs what on devnet and testnet](./who-runs-what.md).

Mainnet will be launched by the founding validators of the Verana Council after a security audit of the registry modules and of the trust resolution path.

## Where next

- [Who runs what on devnet and testnet](./who-runs-what.md).
- [Versions and roadmap](./versions-and-roadmap.md).
- Build: [Run the infrastructure](../../build/run-infrastructure/index.md).
