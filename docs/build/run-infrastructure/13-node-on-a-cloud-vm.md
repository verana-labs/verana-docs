---
title: Node on a cloud VM
description: "Disks, firewall, keys and backups for a Verana v5 node on a virtual machine."
sidebar_position: 13
persona: operator
surface: shell
verified_on: pending
---

# Node on a cloud VM

A node runs on a plain virtual machine. You do not need Kubernetes for one node or one validator.

## Size

No sizing has been measured for v5. The figures below are a starting point taken from the v4 networks. Watch CPU, memory and disk, and adjust.

| | Full node | Validator |
|---|---|---|
| CPU, memory | 4 vCPU, 8 GB | 4 vCPU, 16 GB |
| Disk | 200 GB SSD, grows with the chain history | the same, plus a separate volume for backups |

## Ports

| Port | Use | Open to |
|---|---|---|
| 26656 | Peer-to-peer | Full node: your peers. Validator: your [sentries](./run-a-node/70-sentry-architecture.md) |
| 26657 | RPC | Only your own services. No public RPC on a validator |
| 1317 | REST API | Only your own services |
| 9090 | gRPC | Only your own services |

An [indexer](./20-indexer.md) needs a node that keeps every block and its results from genesis. Plan the disk for that.

## Keys and backups

- Take a daily snapshot of the disk.
- Keep `~/.verana/config/priv_validator_key.json`, the consensus key, offline as well.
- Never run two nodes with the same consensus key. They sign twice, and the validator is jailed for good.

## Next

- [Run a node](./run-a-node/10-overview.md).
- [Join a network](./run-a-node/50-join-a-network.md).
