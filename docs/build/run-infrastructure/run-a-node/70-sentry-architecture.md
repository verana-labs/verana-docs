---
title: Sentry architecture
description: "Keep a validator behind full nodes that face the internet."
persona: operator
surface: cli
verified_on: pending
---

# Sentry architecture

A sentry is a full node that stands between your validator and the internet. The validator connects only to your sentries, so its address stays private.

```mermaid
flowchart LR
  V["Your validator<br/>no public access"] --- S1["Your sentry 1"]
  V --- S2["Your sentry 2"]
  S1 --- N["Public peers of the network"]
  S2 --- N
```

## Goal

Your validator talks only to your sentries.

## Prerequisites

- Each node, sentry or validator, has [joined the network](./50-join-a-network.md).
- The public peers of the network. There is no public v5 network yet, so no list exists.

## Steps

### 1. Get the node ids

On each node:

```bash
veranad comet show-node-id
```

### 2. Configure the validator

Edit the `[p2p]` section of `~/.verana/config/config.toml`:

```toml
pex = false
persistent_peers = "<sentry-1-id>@<sentry-1-ip>:26656,<sentry-2-id>@<sentry-2-ip>:26656"
addr_book_strict = false   # only if you reach your sentries on private IP addresses
```

### 3. Configure each sentry

```toml
pex = true
persistent_peers = "<public-peers>,<validator-id>@<validator-ip>:26656"
private_peer_ids = "<validator-id>"          # never share the validator's address
unconditional_peer_ids = "<validator-id>"    # always accept the validator
addr_book_strict = false   # only if the validator is on a private IP address
```

### 4. Close the ports and restart

- Validator: allow port 26656 from your sentries only. Keep 26657 and 1317 closed.
- Sentries: allow port 26656 from everyone.

Restart each node.

## Verify

On each node:

```bash
curl -s localhost:26657/net_info | jq '{n_peers: .result.n_peers, peers: [.result.peers[].node_info.moniker]}'
```

The validator shows only your sentries.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| The validator has no peers | Wrong node id, or the firewall of a sentry | Check step 1 and step 4 |

## Next

- Serve RPC and REST to your applications from a full node, not from your validator.
- [Become a validator](./60-join-validator.md).
