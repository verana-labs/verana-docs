# Sentry Architecture and Connectivity (Testnet)

A sentry is a full node that stands between your validator and the internet. Your validator connects only to your sentries, so its address stays private.

```mermaid
flowchart LR
  V[Your validator<br/>no public access] --- S1[Your sentry 1]
  V --- S2[Your sentry 2]
  S1 --- N[Verana testnet sentries<br/>and other peers]
  S2 --- N
```

## Verana testnet sentries

```text
042007ba90215c51b9c91e8020e700be29f59e6d@sentry1.testnet.verana.network:26656
ee2f079c23f2bacd63e9f6cfe56fe41533452e74@sentry2.testnet.verana.network:26656
a9b9520cf7826f4ddd02c91a8623ae239440eee2@sentry3.testnet.verana.network:26656
```

The same list is published as a file:

```bash
curl -s https://utc-public-bucket.s3.bhs.io.cloud.ovh.net/vna-testnet-1/persistent_peers/sentry_peers.json \
  | jq -r '.persistent_peers'
```

A sentry accepts one connection per IP address. Two of your nodes behind the same public IP cannot both connect to it.

## Set up the nodes

Each node, sentry or validator, first [joins testnet](./50-join-testnet.md). Get the ID of each one:

```bash
veranad comet show-node-id
```

Then edit the `[p2p]` section of `~/.verana/config/config.toml` and restart the node.

**Validator**

```toml
pex = false
persistent_peers = "<sentry-1-id>@<sentry-1-ip>:26656,<sentry-2-id>@<sentry-2-ip>:26656"
addr_book_strict = false   # only if you reach your sentries on private IP addresses
```

**Each sentry**

```toml
pex = true
persistent_peers = "<verana-sentries>,<validator-id>@<validator-ip>:26656"
private_peer_ids = "<validator-id>"          # never share the validator's address
unconditional_peer_ids = "<validator-id>"    # always accept the validator
addr_book_strict = false   # only if the validator is on a private IP address
```

Firewall:

- Validator: allow port 26656 from your sentries only. Keep 26657 and 1317 closed.
- Sentries: allow port 26656 from everyone.

## Without your own sentries

Your validator can connect straight to the Verana sentries. It is simpler, but your validator is then on the public internet.

```toml
pex = false
persistent_peers = "<verana-sentries>"
```

## Check

On each node:

```bash
curl -s localhost:26657/net_info | jq '{n_peers: .result.n_peers, peers: [.result.peers[].node_info.moniker]}'
```

The validator shows only your sentries, or only the Verana sentries.

## RPC and API for your applications

Use `https://rpc.testnet.verana.network` and `https://api.testnet.verana.network` to get started. For production-like use, serve RPC and API from your own full node, not from your validator.
