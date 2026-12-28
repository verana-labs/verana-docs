# Verana Devnet

Devnet is for integration work. It receives new versions first and can be reset without notice. Its coins have no value.

| | Value |
|---|---|
| Chain id | `vna-devnet-1` |
| Coin | VNA (`uvna`, 1 VNA = 1,000,000 `uvna`) |
| Node version | `v0.10.8` |
| Genesis | 15 October 2026, 13:09 UTC, version `v0.10.6` |
| Upgrade `v0.10.7` | height 213499 |
| RPC | `https://rpc.devnet.verana.network` |
| REST API | `https://api.devnet.verana.network` |
| Indexer | `https://idx.devnet.verana.network` |
| Trust graph | `https://graph.devnet.verana.network` |
| Search | `https://search.devnet.verana.network` |
| Frontend (**Get VNA** for test coins) | `https://app.devnet.verana.network` |
| Faucet API | `https://faucet.devnet.verana.network/v1/info` |
| Visualizer | `https://vis.devnet.verana.network` |
| Explorer | `https://explorer.devnet.verana.network` |
| Genesis file | `https://utc-public-bucket.s3.bhs.io.cloud.ovh.net/vna-devnet-1/config/genesis.json` |
| ECS ecosystem DID ([who runs what](../../../understand/network/who-runs-what.md)) | `did:webvh:QmS9A72aycFgQV18yAQ5yByhFuuAw4CWmCMfskd8YzczwG:council.devnet.verana.network` |

## Peers

```bash
curl -s https://utc-public-bucket.s3.bhs.io.cloud.ovh.net/vna-devnet-1/persistent_peers/persistent_peers.json | jq -r '.persistent_peers'
```

To run a node, see [Join devnet](../run-a-node/40-local-node-join-network.md).

## Parameters

See [network parameters](../../../reference/network/parameters.md).
