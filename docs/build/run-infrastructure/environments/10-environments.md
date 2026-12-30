---
title: Environments and endpoints
sidebar_position: 1
---

# Environments and endpoints

| | devnet | testnet | mainnet |
|---|---|---|---|
| Chain id | `vna-devnet-1` | `vna-testnet-1` | not launched, planned for 2027 |
| Node version | `v0.10.8` | `v0.10.8` | |
| Stability | reset without notice | stable within a version; coins have no value | |
| Node RPC | `https://rpc.devnet.verana.network` | `https://rpc.testnet.verana.network` | |
| Node REST | `https://api.devnet.verana.network` | `https://api.testnet.verana.network` | |
| Indexer | `https://idx.devnet.verana.network` | `https://idx.testnet.verana.network` | |
| Trust graph | `https://graph.devnet.verana.network` | `https://graph.testnet.verana.network` | |
| Search | `https://search.devnet.verana.network` | `https://search.testnet.verana.network` | |
| Frontend | `https://app.devnet.verana.network` | `https://app.testnet.verana.network` | |
| Visualizer | `https://vis.devnet.verana.network` | `https://vis.testnet.verana.network` | |
| Faucet | `https://faucet.devnet.verana.network` | `https://faucet.testnet.verana.network` | |
| Explorer | `https://explorer.devnet.verana.network` | `https://explorer.testnet.verana.network` | |
| Playground | | `https://playground.testnet.verana.network` | |
| ECS ecosystem DID (the Verana Council's VS Agent) | `did:webvh:QmS9A72aycFgQV18yAQ5yByhFuuAw4CWmCMfskd8YzczwG:council.devnet.verana.network` | `did:webvh:QmaG8Zk91utJCRpHZ6ruVKwedNEWXUm1vnXvttf6pENZHM:council.testnet.verana.network` | |
| Verana Foundation VS Agent | `https://foundation.devnet.verana.network` | `https://foundation.testnet.verana.network` | |

The graph is an API: check it at `/health`. The faucet is an API too: check it at `/v1/info`. A [local node](../run-a-node/20-local-node-isolated.md) is initialised with the chain id `vna-testnet-1`.

Who controls the ECS ecosystem, who owns the playground and the demos, and how to get your Organization credential on these networks: [Who runs what on devnet and testnet](../../../understand/network/who-runs-what.md).

Each network page has the peers and chain history: [devnet](./15-devnet.md), [testnet](./20-testnet.md), [mainnet](./30-mainnet.md). Chain and registry parameters are in [network parameters](../../../reference/network/parameters.md).
