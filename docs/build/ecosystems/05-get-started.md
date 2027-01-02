---
title: Set up the CLI
description: "Install nothing extra: set the variables and keys every ecosystem guide uses, and check the network you talk to."
sidebar_position: 5
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-30
---

# Set up the CLI

Every ecosystem guide uses the `veranad` command line. This page sets up the variables and keys they share.

## Goal

A shell that can query the network and sign transactions.

## Prerequisites

- The `veranad` v5 binary.
- The RPC endpoint and chain id of a v5 network, when one opens, or a local development chain.
- `jq`.

The guides reuse the variables of this page and the ids you set later. Keep them in a file and load it in each new shell.

## Steps

### 1. Set the network variables

```bash
NODE=<rpc-endpoint>
CHAIN_ID=<chain-id>
TX=(--node "$NODE" --chain-id "$CHAIN_ID" --gas auto --gas-adjustment 1.3 --gas-prices 0.25uvna)
Q=(--node "$NODE" --output json)
```

The guides append `"${TX[@]}"` to transactions and `"${Q[@]}"` to queries. The arrays work in bash and zsh. In zsh, the default shell of macOS, first run `setopt interactive_comments`. Without it, zsh does not accept the comments in the examples.

On a local development chain started with the script of the node repository, use:

```bash
NODE=http://localhost:26657
CHAIN_ID=vna-testnet-1
veranad config set client chain-id "$CHAIN_ID"
veranad config set client keyring-backend test
```

The funded key of that chain is `cooluser`, in the `test` keyring.

The network has one gas price, set in fiat and converted into the native token once per epoch. Read it and put it in `--gas-prices`:

```bash
veranad query td gas-price "${Q[@]}" | jq -r .network_gas_price_native
```

```text
0.250000000000000000
```

### 2. Create your keys

```bash
veranad keys add alice        # a member of the corporation
veranad keys add bob          # a second member
veranad keys add trade-ops    # a delegate, signs daily operations
veranad keys add trade-vs     # the VS account of your service
```

Keys live in your keyring. Back up each mnemonic. Both members pay network fees when they vote, so fund both keys, from the network's faucet when one is available, or from a funded account:

```bash
veranad tx bank multi-send <funded-key> "$(veranad keys show alice -a)" "$(veranad keys show bob -a)" \
  2000000000uvna "${TX[@]}"
```

`1 VNA = 1000000 uvna`.

### 3. Read what a transaction did

A broadcast only returns a transaction hash. Read the result, and the events that carry the new ids:

```bash
veranad query tx <txhash> "${Q[@]}" | jq '{code, raw_log, events: [.events[] | select(.type == "create_corporation")]}'
```

`code` 0 means success. Each guide names the event to look for.

Wait until a transaction is in a block before you send the next one from the same key. Otherwise the second one fails with `account sequence mismatch`.

### 4. Read the network identifiers

```bash
veranad query gf params "${Q[@]}" | jq -r '"\(.vpr_id) \(.ngf_version)"'
```

The first value is the VPR id, used in schema identifiers. The second is the version of the network governance framework in force. You need both later.

## Verify

```bash
veranad query bank balances "$(veranad keys show alice -a)" "${Q[@]}"
```

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `spendable balance 0uvna is smaller than ...: insufficient funds` | the paying account has no VNA | fund it; if a fee granter pays, fund the granter |
| `message does not exist in allowed messages: message not allowed` | the fee granter does not pay for this message type | ask for that type in the delegation, or pay the fee yourself |

## Next

- [Create a corporation](./10-create-corporation.md).
- Spec: [network fees](https://verana-labs.github.io/verifiable-trust-vpr-spec/#network-fees).
