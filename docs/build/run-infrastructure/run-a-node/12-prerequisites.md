---
title: Prerequisites for running a node
description: "Install the veranad binary, create an account and get test coins."
persona: operator
surface: cli
verified_on: pending
---

# Prerequisites for Running a Node

## Goal

You have the `veranad` command line tool, an account, and test coins on that account.

## Prerequisites

- Linux or macOS on `amd64` or `arm64`. The released Linux binary needs glibc 2.34 or later, for example Ubuntu 22.04 or later.
- `curl` and `jq`.

## Steps

### 1. Install or Update the Veranad Binary {#1-install-or-update-the-veranad-binary}

This binary is for commands against a network or a local chain. To run a node that syncs a public network, do not use it: follow [Join testnet](./50-join-testnet.md), which starts with an older version.

**Option A: download the release** that testnet and devnet run (`v0.10.8`).

```bash
# OS is linux or darwin, ARCH is amd64 or arm64
OS=linux
ARCH=amd64
BASE=https://github.com/verana-labs/verana-node/releases/download/v0.10.8

curl -fLO $BASE/veranad-$OS-$ARCH
curl -fsL $BASE/md5sums.txt | grep "veranad-$OS-$ARCH\$" | sed 's|binaries/||' | md5sum -c -

chmod +x veranad-$OS-$ARCH
sudo mv veranad-$OS-$ARCH /usr/local/bin/veranad
veranad version
```

The checksum line must print `OK`. The last command prints `v0.10.8`.

**Option B: build from source.** You need Go 1.26.8, `git`, `make` and `gcc`.

```bash
git clone https://github.com/verana-labs/verana-node.git
cd verana-node
git checkout v0.10.8
make install

export PATH=$PATH:$(go env GOPATH)/bin
veranad version
```

### 2. Set the variables of your network

```bash
export CHAIN_ID=vna-testnet-1
export NODE_RPC=https://rpc.testnet.verana.network
```

For devnet, use `vna-devnet-1` and `https://rpc.devnet.verana.network`.

### 3. Create and Fund an Account {#3-create-and-fund-an-account}

```bash
export USER_ACC=my-account
veranad keys add $USER_ACC --keyring-backend file
```

The command asks for a passphrase, then prints the address (`verana1...`) and a mnemonic. Write the mnemonic down and keep it offline.

To restore an account from its mnemonic:

```bash
veranad keys add $USER_ACC --recover --keyring-backend file
```

To get test coins, use **Get VNA** in the frontend ([testnet](https://app.testnet.verana.network), [devnet](https://app.devnet.verana.network)). See [Get VNA](../../ecosystems/05-get-started.md#get-vna). The faucet funds the wallet account that you connect, so then use **Send VNA** to move coins to your CLI address. A program can call the [faucet API](../../../reference/faucet-api.md) with its own key.

## Verify

```bash
USER_ADDR=$(veranad keys show $USER_ACC -a --keyring-backend file)
veranad query bank balance $USER_ADDR uvna --node $NODE_RPC
```

The amount is in `uvna`. 1 VNA is 1,000,000 `uvna`.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `veranad: command not found` after `make install` | The Go binary folder is not on your `PATH` | Add `$(go env GOPATH)/bin` to `PATH` |
| `version 'GLIBC_2.34' not found` | Your Linux is too old for the release binary | Use Ubuntu 22.04 or later, or build from source |

## Next

- [Use the remote CLI](./30-remote-cli.md).
- [Join testnet](./50-join-testnet.md).
