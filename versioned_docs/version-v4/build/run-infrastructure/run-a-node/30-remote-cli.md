---
title: Use the remote CLI
description: "Query a Verana network and send transactions with veranad, without running a node."
persona: operator
surface: cli
verified_on: pending
---

# Using Remote CLI

You use `veranad` on your computer against a public node.

## Goal

You read data from a network and send a transaction to it.

## Prerequisites

- [The `veranad` binary](./12-prerequisites.md#1-install-or-update-the-veranad-binary).
- [An account with test coins](./12-prerequisites.md#3-create-and-fund-an-account).

## Steps

### 1. Choose the network

| Network | `CHAIN_ID` | `NODE_RPC` |
|---|---|---|
| testnet | `vna-testnet-1` | `https://rpc.testnet.verana.network` |
| devnet | `vna-devnet-1` | `https://rpc.devnet.verana.network` |
| [local node](./20-local-node-isolated.md) | `vna-testnet-1` | `http://localhost:26657` |

```bash
export CHAIN_ID=vna-testnet-1
export NODE_RPC=https://rpc.testnet.verana.network
```

### 2. Query

```bash
veranad query bank balances <address> --node $NODE_RPC
veranad query ec list-ecosystems --node $NODE_RPC
veranad query ec get-ecosystem 1 --node $NODE_RPC
veranad query block --type=height 100 --node $NODE_RPC
```

### 3. Send coins

```bash
veranad tx bank send my-account <recipient-address> 100000uvna \
  --chain-id $CHAIN_ID --node $NODE_RPC \
  --keyring-backend file \
  --gas auto --gas-adjustment 1.4 --gas-prices 0.0025uvna
```

The command shows the transaction and asks you to confirm. It then prints a `txhash`. `code: 0` here only means that the transaction entered the mempool.

On a local node, the gas price is `0.25uvna`.

## Verify

```bash
veranad query tx <txhash> --node $NODE_RPC
veranad query bank balances <recipient-address> --node $NODE_RPC
```

The transaction shows `code: 0` and the recipient has the coins.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `insufficient fees` | The gas price is too low | Use `--gas-prices 0.0025uvna` or more |
| `account ... not found` | The sender has no coins on this network | [Fund the account](./12-prerequisites.md#3-create-and-fund-an-account) |
| `tx ... not found` | The transaction is not in a block yet | Wait a few seconds and query again |

## Next

- [Command reference](../../../reference/cli/veranad/index.md). Ecosystems, schemas and participants are managed for a corporation by an authorized operator.
- [Environments and endpoints](../environments/10-environments.md).
