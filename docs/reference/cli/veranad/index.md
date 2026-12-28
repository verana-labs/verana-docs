---
title: veranad command line
sidebar_position: 0
---

# veranad command line

The command line of the Verana node, one page per module. The pages are generated from the help output of `veranad`, v5 (unreleased).

Not every message has a command. Council messages, which include every parameter update, are written as JSON and sent inside a council proposal. The [message catalog](../../network/message-catalog.md) shows which messages have a command.

## Common flags

Set the node and the chain id of the network you use:

```bash
export NODE=<rpc endpoint>
export CHAIN_ID=<chain id>
```

A transaction needs a key, a gas limit and a fee:

```bash
veranad tx <module> <command> <arguments> \
  --from <key> --chain-id $CHAIN_ID --node $NODE \
  --gas <gas limit> --fees <fee>uvna
```

The fee is the gas limit multiplied by the network gas price. See [Fees](../../network/fees.md).

A query needs only the node:

```bash
veranad query <module> <command> <arguments> --node $NODE -o json
```

The node has no command that lists a whole registry. Lists come from an indexer.

## Modules

| Module | Page | Transaction commands | Query commands |
|---|---|---|---|
| Accreditation | [`ac`](./ac.md) | 13 | 4 |
| Corporation | [`co`](./co.md) | 3 | 2 |
| Credential schema | [`cs`](./cs.md) | 3 | 3 |
| Delegation | [`de`](./de.md) | 4 | 5 |
| Digests | [`di`](./di.md) | 2 | 2 |
| Distribution | [`ds`](./ds.md) | 0 | 0 |
| Ecosystem | [`ec`](./ec.md) | 3 | 2 |
| Governance framework | [`gf`](./gf.md) | 4 | 3 |
| Validator set | [`poa`](./poa.md) | 1 | 2 |
| Trust deposit | [`td`](./td.md) | 1 | 5 |
| Verifiable service | [`vs`](./vs.md) | 3 | 3 |
| Exchange rate | [`xr`](./xr.md) | 1 | 3 |
