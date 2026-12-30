---
title: Become a validator
description: "Get a Verana v5 validator seated by the council, watch it, unjail it and remove it."
persona: operator
surface: cli
verified_on: pending
---

# Become a validator

A validator signs the blocks of the network. In v5 you cannot make yourself a validator by bonding coins. The council seats you.

- A validator is run by a corporation that is a member of the council. The validator's address is the address of that corporation.
- Each validator bonds 1 VNA (1,000,000 `uvna`) from the corporation's account. All validators have the same voting power.
- Delegation, redelegation and `veranad tx staking create-validator` are refused.
- Validators are paid from the distribution pool, according to their uptime. See [fees](../../../reference/network/fees.md#distribution-order).

For a network operator, this is like a shared infrastructure consortium: the members decide who runs a node, and each node counts once.

## Goal

Your node is in the validator set and signs blocks.

## Prerequisites

- A node that [joined the network](./50-join-a-network.md) and has caught up, preferably [behind sentries](./70-sentry-architecture.md).
- An account that is a member of your corporation, with coins for fees and for the bond.
- A council member willing to submit the proposal, and enough council votes to pass it.

The commands use `NODE` and `CHAIN_ID` as in [council proposals](../governance/10-proposals.md). Add the `--keyring-backend` of your key to each command that names it.

## Steps

### 1. Create your corporation

If you have none, [create a corporation](../../ecosystems/10-create-corporation.md). Note its `policy_address`:

```bash
export CORP=<policy-address>
```

### 2. Fund the bond

```bash
veranad tx bank send <your-key> $CORP 1000000uvna \
  --from <your-key> --chain-id $CHAIN_ID --node $NODE \
  --gas auto --gas-adjustment 1.5 --gas-prices 0.25uvna
```

`0.25uvna` is the price of a local chain. [Read the price](../../../reference/network/fees.md#network-gas-price) of your network.

### 3. Get your consensus public key

Run this on the validator node:

```bash
veranad comet show-validator
```

Send the output and `CORP` to the council member who submits the proposal.

### 4. The council admits and seats you

The council member writes these messages and follows [council proposals](../governance/10-proposals.md). `$COUNCIL` is the council account, `$GROUP` the council group id, both from `veranad query poa council`.

```json
[
  {
    "@type": "/cosmos.group.v1.MsgUpdateGroupMembers",
    "admin": "$COUNCIL",
    "group_id": "$GROUP",
    "member_updates": [{ "address": "$CORP", "weight": "1", "metadata": "my-validator" }]
  },
  {
    "@type": "/verana.poa.v1.MsgAddValidator",
    "authority": "$COUNCIL",
    "validator_address": "$CORP",
    "description": { "moniker": "my-validator", "identity": "", "website": "", "security_contact": "", "details": "" },
    "pubkey": { "@type": "/cosmos.crypto.ed25519.PubKey", "key": "<key from step 3>" }
  }
]
```

Replace the `$` names with their values. If your corporation already has a seat, leave out the first message.

The node refuses to add a validator when the address is not a council member, when it still has a validator with bonded coins, or when the validator set is full. The maximum is set at genesis (25 by default).

### 5. Back up the keys

Keep your mnemonic and `~/.verana/config/priv_validator_key.json` offline. Never run two nodes with the same consensus key.

## Verify

```bash
VALOPER=$(veranad debug addr $CORP | awk '/Bech32 Val/ {print $3}')

veranad query poa council --node $NODE
veranad query staking validator $VALOPER --node $NODE
veranad query slashing signing-info "$(veranad comet show-validator)" --node $NODE
```

Your corporation is a member and is not in `members_without_validator`. The status is `BOND_STATUS_BONDED` with 1,000,000 tokens.

## Stay online

The chain needs more than two thirds of the validators to sign. With few validators, one that goes offline can stop it.

A validator that misses too many blocks is jailed. No coins are slashed: both slashing fractions are 0. Read the window and the jail time of your network with `veranad query slashing params`. A validator that signs two blocks at one height is jailed for good.

### Unjail

Fix the cause, wait until the node has caught up and the jail time has passed. The signer of the unjail message is your corporation, so it goes through a proposal of your corporation:

```json
{ "@type": "/cosmos.slashing.v1beta1.MsgUnjail", "validator_addr": "<VALOPER>" }
```

Put this message in the corporation proposal of the next section instead of the removal.

## Stop validating {#stop-validating}

Your corporation can remove its own validator. A member of the corporation submits this proposal:

```bash
MEMBER=$(veranad keys show <your-key> -a)

jq -n --arg corp "$CORP" --arg member "$MEMBER" '{
  group_policy_address: $corp, proposers: [$member], metadata: "",
  title: "Stop validating", summary: "Remove our validator",
  messages: [{ "@type": "/verana.poa.v1.MsgSelfRemoveValidator", validator_address: $corp }]
}' > remove.json

veranad tx group submit-proposal remove.json --exec try \
  --from <your-key> --chain-id $CHAIN_ID --node $NODE \
  --gas auto --gas-adjustment 1.5 --gas-prices 0.25uvna
```

With `--exec try`, the proposal runs at once if your own vote is enough for your corporation's decision policy. If not, the other members vote and someone runs `veranad tx group exec <proposal-id>`.

The council can also remove a validator, with `/verana.poa.v1.MsgRemoveValidator` and the fields `authority` and `validator_address`.

What happens next:

- The bond goes back to the corporation after the unbonding time. It is not burned, although the help text of `veranad tx poa self-remove-validator` says so.
- The network keeps the record of the removed validator while evidence against it can still be used. See `veranad query poa holds`. Until the record is deleted, you can be seated again only with the same consensus key. A tombstoned key, one that signed two blocks at the same height, is refused. You then need a new key, which is accepted once the record is deleted.
- The last bonded validator cannot be removed.
- A council seat that has a validator leaves the council only together with it: the removal of the validator comes before the removal of the member, in the same proposal or earlier.

Keep your node running until the removal has executed.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `address is not a council member` | The seat does not exist yet | Admit the corporation in the same proposal, before `MsgAddValidator` |
| The proposal fails to execute with an insufficient funds error | The corporation account holds less than the bond | Fund it, then submit a new proposal |
| `staking message not allowed under proof of authority` | You tried a staking transaction | Only the council seats validators |

## Next

- [Sentry architecture](./70-sentry-architecture.md).
- [Council proposals and upgrades](../governance/10-proposals.md).
