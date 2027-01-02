---
title: Debugging the CLI and nodes
description: "Logs, node status, transactions and simulation with veranad."
persona: operator
surface: cli
verified_on: pending
---

# Debugging the CLI and nodes

## Logs

A node started by hand prints its logs to the terminal. Add `--log_level debug` for more detail:

```bash
veranad start --log_level debug
```

A node that runs under `systemd`:

```bash
journalctl -u veranad -f
```

## Node status

```bash
veranad status | jq .sync_info
veranad status | jq .node_info
```

Add `--node <rpc-url>` to ask another node.

## Transactions

Look up one transaction by its hash. `code` is `0` when it succeeded. Otherwise `raw_log` says why it failed. A transaction that failed still paid its fee.

```bash
veranad query tx <txhash>
```

List the transactions of one block:

```bash
veranad query txs --query "tx.height=<height>"
```

Add `--dry-run` to a `tx` command to estimate its gas without sending it. With `--dry-run`, give the sender as an address, not a key name.

## Balances and the gas price

```bash
veranad query bank balances <address>
veranad query td gas-price
```

## Common fee errors

| Code | Meaning |
|---|---|
| 10 | The fee is not in `uvna` |
| 13 | The fee is below the required fee |
| 41 | A fee-granted transaction declares more gas than its cap |

See [fees](../../../../reference/network/fees.md).
