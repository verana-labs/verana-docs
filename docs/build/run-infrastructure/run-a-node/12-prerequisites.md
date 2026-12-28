---
title: Prerequisites for running a node
description: "Build the v5 veranad binary from source and create an account."
persona: operator
surface: cli
verified_on: pending
---

# Prerequisites for running a node

## Goal

You have the v5 `veranad` command line tool and an account.

## Prerequisites

- Linux or macOS.
- Go 1.26.8, `git`, `make` and `gcc`.
- `curl`, `jq` and `python3` for the guides of this section.

## Steps

### 1. Build the binary {#1-build-the-binary}

There is no v5 release yet. For now you build from the source of [the v5 node pull request](https://github.com/verana-labs/verana-node/pull/169).

```bash
git clone https://github.com/verana-labs/verana-node.git
cd verana-node
git fetch origin pull/169/head:v5
git checkout v5
make install

export PATH=$PATH:$(go env GOPATH)/bin
veranad version
```

A v4 binary cannot run a v5 chain. If you also use v4, keep the two binaries apart, each with its own `--home` folder.

### 2. Create an account {#2-create-an-account}

```bash
veranad keys add my-account --keyring-backend file
```

The command asks for a passphrase, then prints the address (`verana1...`) and a mnemonic. Write the mnemonic down and keep it offline.

To restore an account from its mnemonic, add `--recover`.

### 3. Get coins

Every transaction costs a [network fee](../../../reference/network/fees.md), paid in `uvna`. 1 VNA is 1,000,000 `uvna`.

On your [local chain](./20-local-node-isolated.md), start the chain first: its first step deletes `~/.verana` with the keys in it, so create `my-account` again afterwards. Then send coins from the `cooluser` account that the setup script creates. It is in the `test` keyring:

```bash
veranad tx bank send cooluser "$(veranad keys show my-account -a --keyring-backend file)" 10000000uvna \
  --from cooluser --keyring-backend test \
  --chain-id vna-testnet-1 \
  --gas auto --gas-adjustment 1.5 --gas-prices 0.25uvna
```

`0.25uvna` is the gas price of the local chain. On another chain, [read the price](../../../reference/network/fees.md#network-gas-price) first.

## Verify

```bash
veranad query bank balance "$(veranad keys show my-account -a --keyring-backend file)" uvna
```

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `veranad: command not found` | The Go binary folder is not on your `PATH` | Add `$(go env GOPATH)/bin` to `PATH` |
| The build asks for another Go version | The node requires Go 1.26.8 | Install that version |

## Next

- [Run an isolated local node](./20-local-node-isolated.md).
- [Use the remote CLI](./30-remote-cli.md).
