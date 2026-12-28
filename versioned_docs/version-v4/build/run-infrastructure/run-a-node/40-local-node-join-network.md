---
title: Join devnet
description: "Run a full node on the Verana devnet."
persona: operator
surface: cli
verified_on: pending
---

# Join Devnet

Devnet is where new versions arrive first. It can be reset without notice, and then you start your node again from nothing. For most uses, [join testnet](./50-join-testnet.md).

## Goal

Your own full node follows `vna-devnet-1`.

## Prerequisites

The same as for [Join testnet](./50-join-testnet.md).

## Steps

Follow [Join testnet](./50-join-testnet.md) with these differences.

| | Devnet |
|---|---|
| Chain id | `vna-devnet-1` |
| Public RPC, to compare heights | `https://rpc.devnet.verana.network` |
| Height of the `v0.10.7` upgrade | 213499 |
| Height for the switch to `v0.10.8` | 600000. Any height from 590935 to 635631 works |

Use 600000 instead of 709500 in step 8 and in [Recover from a late switch](./50-join-testnet.md#recover-from-a-late-switch).

In step 3, set these two variables:

```bash
export CHAIN_ID=vna-devnet-1
export PEERS=$(curl -s https://utc-public-bucket.s3.bhs.io.cloud.ovh.net/vna-devnet-1/persistent_peers/persistent_peers.json | jq -r '.persistent_peers')
echo $PEERS
```

`echo` must print a list of `id@host:26656` entries.

## Verify

```bash
veranad status | jq '{network: .node_info.network, sync: .sync_info}'
```

`network` is `vna-devnet-1`.

## Troubleshooting

See [Join testnet](./50-join-testnet.md#troubleshooting).

## Next

- [Join as a validator](./60-join-validator.md).
