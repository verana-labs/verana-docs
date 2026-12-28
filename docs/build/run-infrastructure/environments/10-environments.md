---
title: Environments and endpoints
sidebar_position: 1
---

# Environments and endpoints

There is no public v5 network. So v5 has no public endpoints, chain id, genesis file or peers to list.

v5 starts from a new genesis. A v4 node, its data and its accounts do not move to v5.

## What you can use today

A chain on your own computer. See [run an isolated local node](../run-a-node/20-local-node-isolated.md).

| Value of the local chain | Setting |
|---|---|
| Chain id | `vna-testnet-1`. The chain is yours alone. It is not a public network. |
| RPC | `http://localhost:26657` |
| REST API | `http://localhost:1317` |
| gRPC | `localhost:9090` |

## What you need when a v5 network opens

Its operators publish these values. Do not use v4 values for them.

| Value | Where you use it |
|---|---|
| Chain id | `--chain-id` of every transaction |
| Genesis file | `~/.verana/config/genesis.json` of your node |
| Persistent peers | `config.toml` of your node |
| Node version, and the upgrades since genesis | Which binaries you install |
| RPC and REST endpoints | [Remote CLI](../run-a-node/30-remote-cli.md) and your applications |

A network started anew is a different registry, with its own schema identifiers. See [environments](../../../understand/network/environments.md).

The v4 networks are described in the [v4 documentation](https://docs.verana.io/docs/build/run-infrastructure/environments/environments).
