---
title: Use the remote CLI
description: "Query a Verana v5 node and send transactions with veranad, without running a node."
persona: operator
surface: cli
verified_on: local v5 chain 2026-12-30
---

# Use the remote CLI

You use `veranad` on your computer against a node that someone else runs, or against your own.

## Goal

You read data from a chain and send a transaction to it.

## Prerequisites

- [The v5 `veranad` binary](./12-prerequisites.md#1-build-the-binary).
- [An account](./12-prerequisites.md#2-create-an-account) with coins on that chain.
- The RPC address and chain id of the chain. There is no public v5 endpoint. Use your [local chain](./20-local-node-isolated.md).

## Steps

### 1. Point at the node

```bash
export NODE=http://localhost:26657
export CHAIN_ID=vna-testnet-1
```

### 2. Query

```bash
veranad query bank balances "$(veranad keys show my-account -a --keyring-backend file)" --node $NODE
veranad query co get-corporation 1 --node $NODE
veranad query td gas-price --node $NODE
veranad query block --type=height 100 --node $NODE
```

The node reads entries by their id. Lists of ecosystems, corporations or schemas come from an [indexer](../../../reference/indexer/index.md).

### 3. Send coins

```bash
veranad tx bank send my-account <recipient-address> 100000uvna \
  --chain-id $CHAIN_ID --node $NODE \
  --keyring-backend file \
  --gas auto --gas-adjustment 1.5 --gas-prices 0.25uvna
```

Use the price that `query td gas-price` returned as `network_gas_price_native`. It is one price for the whole network, fixed for an epoch. See [fees](../../../reference/network/fees.md).

The command shows the transaction and asks you to confirm. It then prints a `txhash`. `code: 0` here only means that the node accepted the transaction.

## Verify

```bash
veranad query tx <txhash> --node $NODE
veranad query bank balances <recipient-address> --node $NODE
```

The transaction shows `code: 0` and the recipient has the coins.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `insufficient fee` (code 13) | The fee is below the required fee | Use the current network gas price |
| `tx ... not found` | The transaction is not in a block yet | Wait a few seconds and query again |

## Next

- [Command reference](../../../reference/cli/veranad/index.md).
- [Node API](../../../reference/network/node-api.md).
