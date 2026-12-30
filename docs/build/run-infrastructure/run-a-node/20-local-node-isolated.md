---
title: Run an isolated local node
description: "Run your own Verana v5 chain with a council of three corporations on your computer."
persona: operator
surface: cli
verified_on: local v5 chain 2026-12-30
---

# Run an isolated local node

You start a v5 chain on your computer. Use it for development and debugging. It is not connected to any network.

## Goal

A local chain with one validator produces blocks and accepts your transactions.

## Prerequisites

- [The v5 `veranad` binary](./12-prerequisites.md#1-build-the-binary), and the `verana-node` folder you built it in.
- `python3`, `curl` and `jq`.
- Free ports 26656, 26657, 1317, 9090, 9091 and 6060.

## Steps

### 1. Start the chain

:::caution
The script uses `~/.verana` and needs it to be empty. The first command deletes it, with all the keys in it. Back up what you need.
:::

```bash
rm -rf ~/.verana
./scripts/setup_primary_validator.sh
```

The script starts the node in the foreground. Before that, it:

- creates a chain with the chain id `vna-testnet-1`,
- creates the keys `cooluser`, `council_member1` and `council_member2` from public test mnemonics, and gives them coins,
- seats a [council](../../../understand/network/network-governance.md) of three corporations, one per key, with `veranad genesis add-council`,
- makes the corporation of `cooluser` the first validator,
- adds an exchange rate between USD and VNA, which the gas price needs,
- shortens the times: blocks about every second, council votes of 30 seconds with 10 seconds before execution, and 60 seconds of unbonding.

It also writes `~/genesis.json` and `~/primary_validator_info.txt`.

Never use these keys or settings outside a test.

### 2. Understand the genesis council

A v5 chain has no token votes and no validator creation by stake. Its genesis must hold a council of at least three corporations. `veranad genesis add-council` reads them from a JSON file and creates, for each one, its group, its corporation entry, its verifiable service entry and version 1 of its governance framework. It also sets the slashing fractions to 0. Read its flags with:

```bash
veranad genesis add-council --help
```

The script keeps the file it used in `~/.verana/config/council.json`.

### 3. Send a transaction

In a second terminal:

```bash
export PATH=$PATH:$(go env GOPATH)/bin
COOL=$(veranad keys show cooluser -a --keyring-backend test)

veranad tx bank send "$COOL" "$COOL" 1000uvna \
  --from cooluser --keyring-backend test \
  --chain-id vna-testnet-1 \
  --gas auto --gas-adjustment 1.5 --gas-prices 0.25uvna -y
```

The output has a `txhash` and `code: 0`. That means the node accepted the transaction, not yet that it is in a block.

### 4. Add a second validator (optional)

With the first node still running, in the `verana-node` folder:

```bash
./scripts/setup_secondary_validator.sh 2
```

The script deletes `~/.verana2` and creates a second node in it. It creates a corporation for that node, funds it, and passes a council proposal that admits the corporation and seats its validator. Then it starts the node in the background. Its RPC is `http://localhost:26757` and its log is `/tmp/verana-validator2.log`.

Both validators have the same voting power, so the chain stops if one of them stops. To stop the second node for good, first [remove its validator](./60-join-validator.md#stop-validating):

- Its key is `validator2`: add `--home ~/.verana2 --keyring-backend test` to each command.
- Set `CORP` to the address in the line `Corporation verana1... operates ...` that the script printed.
- Set `NODE=http://localhost:26657` and `CHAIN_ID=vna-testnet-1`.

Then stop the process. Its id is in `/tmp/verana-validator2.pid`.

## Verify

```bash
veranad query tx <txhash>
veranad query poa council
veranad query co get-corporation 1
```

The transaction shows `code: 0`. The council lists three members, or four after step 4. `members_without_validator` lists the two that run no node.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| The script fails at `Initializing the chain` | `~/.verana` already holds a chain | Remove `~/.verana`, then run the script again |
| `failed to listen` or `address already in use` | Another program uses one of the ports | Stop it, then start again |
| The second script fails on `sed: can't read` on macOS | GNU `sed` comes before the system one on your `PATH` | Run it with `PATH=/usr/bin:$PATH` in front |

## Next

- [Council proposals](../governance/10-proposals.md).
- [Test harness](./testing/30-test-harness.md).
- [Command reference](../../../reference/cli/veranad/index.md).
