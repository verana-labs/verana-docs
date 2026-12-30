# Debugging CLI and Nodes

## Logs

A node started by hand prints its logs to the terminal:

```bash
veranad start
```

A node that runs under `systemd`:

```bash
journalctl -u veranad -f
```

For more detail, add `--log_level debug` to `veranad start`.

## Node status

```bash
veranad status | jq .sync_info
veranad status | jq .node_info
```

## Transactions

Look up one transaction by its hash. `code` is `0` when it succeeded, otherwise `raw_log` says why it failed.

```bash
veranad query tx <txhash> --node $NODE_RPC
```

List the transactions of one block:

```bash
veranad query txs --query "tx.height=<height>" --node $NODE_RPC
```

Add `--dry-run` to a `tx` command to simulate it without sending it. With `--dry-run`, give `--from` as an address, not a key name.

## Balances

```bash
veranad query bank balances <address> --node $NODE_RPC
```
