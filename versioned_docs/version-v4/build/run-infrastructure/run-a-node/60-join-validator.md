---
title: Join as a validator
description: "Turn a synced Verana node into a validator, watch it, and unjail it."
persona: operator
surface: cli
verified_on: pending
---

# Join as a Validator

A validator signs blocks and earns rewards for it. It loses part of its stake if it goes offline or signs two blocks at one height.

## Goal

Your node is in the validator set of `vna-testnet-1` and signs blocks.

## Prerequisites

- A node that [joined testnet](./50-join-testnet.md) and has caught up: `catching_up` is `false`.
- An [account with test coins](./12-prerequisites.md#3-create-and-fund-an-account) in a keyring on that server. This guide bonds 5 VNA.
- A server that stays online, preferably [behind sentries](./70-sentry-architecture.md).

Know the live rules before you start ([all parameters](../../../reference/network/parameters.md)):

| Rule | Value |
|---|---|
| Window in which missed blocks are counted | 100 blocks, about 10 minutes |
| You are jailed when you miss | more than 50 of them, about 5 minutes offline |
| Jail time | 10 minutes |
| Stake lost for downtime | 1% |
| Stake lost for double signing | 5%, and the validator is removed for good |
| Active validators | up to 100, by stake |
| Time to get unbonded stake back | 21 days |

:::caution
The chain stops if validators with more than one third of the stake are offline. Testnet has few validators, so do not bond a large amount before your node is stable.
:::

## Steps

### 1. Create the validator file

Run this on the validator node. It holds the consensus key of your validator.

```bash
export CHAIN_ID=vna-testnet-1
export KEY=my-account
export MONIKER=my-validator

cat > validator.json <<EOF
{
  "pubkey": $(veranad comet show-validator),
  "amount": "5000000uvna",
  "moniker": "$MONIKER",
  "commission-rate": "0.1",
  "commission-max-rate": "0.2",
  "commission-max-change-rate": "0.01",
  "min-self-delegation": "1000000"
}
EOF
cat validator.json
```

| Field | Meaning |
|---|---|
| `amount` | Your self-delegation. Bond more than the minimum: if a downtime penalty takes you below `min-self-delegation`, you cannot unjail until you delegate more. |
| `commission-rate` | Your share of the delegators' rewards. The network minimum is 0. |
| `commission-max-rate` | The highest rate you can ever set. You cannot change it later. |
| `commission-max-change-rate` | The largest rise in one day. You cannot change it later. |
| `min-self-delegation` | In `uvna`. |

### 2. Send the transaction

```bash
veranad tx staking create-validator validator.json \
  --from $KEY --keyring-backend file \
  --chain-id $CHAIN_ID \
  --gas auto --gas-adjustment 1.5 --gas-prices 0.0025uvna
```

The command uses your local node. It prints a `txhash`.

### 3. Confirm it

```bash
veranad query tx <txhash>
```

`code` must be `0`. A `code: 0` at broadcast time is not enough.

### 4. Back up the keys

Keep two things offline:

- the mnemonic of your account,
- the file `~/.verana/config/priv_validator_key.json`, the consensus key.

Never run two nodes with the same consensus key. They sign twice and you are removed.

## Verify

```bash
VALOPER=$(veranad keys show $KEY --bech val -a --keyring-backend file)
veranad query staking validator $VALOPER -o json | jq .validator
veranad query slashing signing-info "$(veranad comet show-address)" -o json | jq .val_signing_info
```

`status` is `BOND_STATUS_BONDED`. In the signing info, `missed_blocks_counter` stays low. It is left out when it is zero.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `status` is `BOND_STATUS_UNBONDED` and you are not jailed | Your stake is not in the top 100 | Delegate more |
| `jailed` is `true` | You missed too many blocks | See below |
| The node falls behind | Disk, network or peers | `journalctl -u veranad -f` |

### Unjail

Fix the cause first and wait until the node has caught up. After `jailed_until` in the signing info, run:

```bash
veranad tx slashing unjail \
  --from $KEY --keyring-backend file \
  --chain-id $CHAIN_ID \
  --gas auto --gas-adjustment 1.5 --gas-prices 0.0025uvna
```

Then run the checks of [Verify](#verify) again. `jailed` is shown only while it is `true`.

## Next

- Upgrades halt the chain at a set height, and every validator needs the new binary in cosmovisor before that. A validator that is late misses blocks and can be jailed. See [governance and upgrades](../governance/10-proposals.md).
- [Sentry architecture](./70-sentry-architecture.md).
