---
title: Test harness
description: "Run the end-to-end journeys of the v5 node against a local chain."
persona: operator
surface: cli
verified_on: pending
---

# Test harness

The test harness runs journeys against a running v5 chain. Each journey sends the messages of one area of the [registry specification](https://verana-labs.github.io/verifiable-trust-vpr-spec/) and checks refusals, events, state and amounts. It is in the `testharness/` folder of the v5 node, which is for now in [an open pull request](https://github.com/verana-labs/verana-node/pull/167).

## Goal

You run the journeys and read their report.

## Prerequisites

- [The `verana-node` folder you built from](../12-prerequisites.md#1-build-the-binary), with Go 1.26.8.
- A [local node](../20-local-node-isolated.md) that is running. For the container path, Docker instead.

## Steps

### 1. Choose how to run

**Against your local node**, from the `testharness` folder:

```bash
cd testharness
go run ./cmd list
go run ./cmd all --dry-run
go run ./cmd all
```

`list` shows every journey and what it needs. `--dry-run` shows what would run or be skipped, and why. The harness uses the keys in `~/.verana`: `cooluser` funds the accounts, and the council keys vote.

**In a Docker container**, which builds a fresh chain and removes it afterwards: follow the quick start of `testharness/README.md` in the repository. The script is `testharness/scripts/local-chain.sh`.

The full suite takes hours.

### 2. Run some journeys

```bash
go run ./cmd 1 2 3
```

Some journeys reuse what an earlier one saved in `journey_results/`.

### 3. Configure

| Variable | Default | Meaning |
|---|---|---|
| `NODE_RPC` | a local node | RPC endpoint |
| `NETWORK` | `local` for a local node | `local`, `devnet`, `testnet` or another name. Required when `NODE_RPC` is not a local node |
| `NODE_REST` | port 1317 on the host of `NODE_RPC` | REST endpoint |
| `HOME_DIR` | `~/.verana` for a local node | Keyring folder |
| `FAUCET_KEY` | `cooluser` | Account that funds the journeys |
| `COUNCIL_MNEMONICS` | none | Extra council keys, comma separated |
| `GAS` | `auto` | Gas limit of a transaction |

Some journeys change parameters, disable the exchange rate or add and remove validators. Run them only on a chain that you can throw away.

## Verify

Each journey ends as `PASS`, `KNOWN`, `SKIP` or `FAIL`. `KNOWN` means passed, with a recorded difference between the node and the specification. The exit code is 1 when a journey fails. Add `--markdown summary.md` or `--json report.json` to keep the results.

## Troubleshooting

| Symptom | Fix |
|---|---|
| `connection refused` | Start the node and check `NODE_RPC` |
| The harness stops at the network gas price | The node is not a v5 node |
| Journeys are skipped | `--dry-run` says which need is not met. Short-epoch journeys need a chain started with `EPOCH_LENGTH=120s` |

## Next

- [Debugging](./20-debugging-cli.md).
