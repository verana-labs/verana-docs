# Verana Testnet

Testnet is the network to build and demonstrate on. Its coins have no value.

| | Value |
|---|---|
| Chain id | `vna-testnet-1` |
| Coin | VNA (`uvna`, 1 VNA = 1,000,000 `uvna`) |
| Node version | `v0.10.8` |
| Genesis | 13 October 2026, 22:36 UTC, version `v0.10.6` |
| Upgrade `v0.10.7` | height 219020, 28 October 2026 |
| Block time | about 6 seconds |
| RPC | `https://rpc.testnet.verana.network` |
| REST API | `https://api.testnet.verana.network` |
| Indexer | `https://idx.testnet.verana.network` |
| Trust graph | `https://graph.testnet.verana.network` |
| Search | `https://search.testnet.verana.network` |
| Frontend (**Get VNA** for test coins) | `https://app.testnet.verana.network` |
| Faucet API | `https://faucet.testnet.verana.network/v1/info` |
| Visualizer | `https://vis.testnet.verana.network` |
| Explorer | `https://explorer.testnet.verana.network` |
| Playground | `https://playground.testnet.verana.network` |
| Genesis file | `https://utc-public-bucket.s3.bhs.io.cloud.ovh.net/vna-testnet-1/config/genesis.json` |
| ECS ecosystem DID ([who runs what](../../../understand/network/who-runs-what.md)) | `did:webvh:QmaG8Zk91utJCRpHZ6ruVKwedNEWXUm1vnXvttf6pENZHM:council.testnet.verana.network` |

## Peers

Connect your node to the public sentries:

```text
042007ba90215c51b9c91e8020e700be29f59e6d@sentry1.testnet.verana.network:26656
ee2f079c23f2bacd63e9f6cfe56fe41533452e74@sentry2.testnet.verana.network:26656
a9b9520cf7826f4ddd02c91a8623ae239440eee2@sentry3.testnet.verana.network:26656
```

```bash
curl -s https://utc-public-bucket.s3.bhs.io.cloud.ovh.net/vna-testnet-1/persistent_peers/sentry_peers.json | jq -r '.persistent_peers'
```

See [Join testnet](../run-a-node/50-join-testnet.md) and [sentry architecture](../run-a-node/70-sentry-architecture.md). Applications use the RPC and REST endpoints above.

## Parameters

See [network parameters](../../../reference/network/parameters.md).
