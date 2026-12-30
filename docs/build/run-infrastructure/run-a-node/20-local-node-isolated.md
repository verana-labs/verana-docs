---
title: Run an isolated local node
description: "Build the Verana node from source and run your own chain on your computer."
persona: operator
surface: cli
verified_on: pending
---

# Developer Local Node (Build From Source)

You build the node and start a chain on your computer. Use it for debugging and development. It is not connected to any public network.

## Goal

A local chain with one validator produces blocks and accepts your transactions.

## Prerequisites

- Linux or macOS.
- Go 1.26.8, `git`, `make`, `gcc`, `python3` and `curl`.

## Steps

### 1. Build the binary

```bash
git clone https://github.com/verana-labs/verana-node.git
cd verana-node
git checkout v0.10.8
make install
export PATH=$PATH:$(go env GOPATH)/bin
```

### 2. Start the chain

:::caution
The script uses `~/.verana` and needs it to be empty. The next command deletes it, with all the keys in it. Back up what you need first.
:::

```bash
rm -rf ~/.verana
./scripts/setup_primary_validator.sh
```

The script:

- creates a chain with chain id `vna-testnet-1` (the name is the same as testnet, but the chain is yours alone),
- creates and funds the key `cooluser` from a public test mnemonic,
- sets the minimum gas price to `0.25uvna`, the block time to about 1 second and the governance voting period to 100 seconds,
- starts the node in the foreground.

The node listens on:

- RPC: `http://localhost:26657`
- REST API: `http://localhost:1317`
- gRPC: `localhost:9090`

### 3. Send a transaction

In a second terminal, in the `verana-node` folder:

```bash
export PATH=$PATH:$(go env GOPATH)/bin
COOL=$(veranad keys show cooluser -a --keyring-backend test)

veranad tx bank send "$COOL" "$COOL" 1000uvna \
  --from cooluser --keyring-backend test \
  --chain-id vna-testnet-1 --node http://localhost:26657 \
  --gas auto --gas-adjustment 1.4 --gas-prices 0.25uvna -y
```

The output has a `txhash` and `"code": 0`. That means the node accepted the transaction, not yet that it is in a block.

### 4. Add a second validator (optional)

With the first node still running:

```bash
./scripts/setup_secondary_validator.sh 2
```

The script deletes `~/.verana2`, creates a second node in it, funds it, registers it as a validator and starts it in the background. Its RPC is `http://localhost:26757` and its log is `/tmp/verana-validator2.log`.

Both validators have the same stake, so the chain stops if one of them stops.

To stop the second node:

```bash
kill $(cat /tmp/verana-validator2.pid)
```

## Verify

```bash
veranad query tx <txhash> --node http://localhost:26657
veranad query bank balances $(veranad keys show cooluser -a --keyring-backend test) --node http://localhost:26657
veranad query ec list-ecosystems --node http://localhost:26657
```

The transaction shows `code: 0`. The list of ecosystems is empty on a new chain.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| The script fails at `Initializing the chain` | `~/.verana` already holds a chain | Remove `~/.verana`, then run the script again |
| `address already in use` | Another node uses the ports | Stop the other node |

## Next

- [Test harness](./testing/30-test-harness.md).
- [Command reference](../../../reference/cli/veranad/index.md). Most registry transactions act for a corporation, so start with `co`.
