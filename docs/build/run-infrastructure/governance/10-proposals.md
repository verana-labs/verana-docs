---
title: Council proposals and upgrades
description: "Submit, vote and execute a council proposal with veranad, and upgrade your node."
persona: operator
surface: cli
verified_on: local v5 chain 2026-12-30
---

# Council proposals and upgrades

The council, a group of corporations, takes every network decision. There is no token vote and no deposit. Holding or bonding coins gives no say. See [network governance](../../../understand/network/network-governance.md).

A decision is a council proposal that carries messages. When it passes and someone executes it, the council account signs those messages.

Only a member corporation can submit or vote, and it does both through its own group. A delegate cannot do it for the corporation. So each step is a proposal of the corporation that carries a council action:

```mermaid
sequenceDiagram
  participant P as Member of corporation A
  participant Q as Member of corporation B
  participant C as Council
  P->>C: corporation A submits the proposal
  P->>C: corporation A votes
  Q->>C: corporation B votes
  P->>C: execute
```

## Goal

A council proposal changes a parameter, and you know how to upgrade a node when the council schedules an upgrade.

## Prerequisites

- [The `veranad` binary](../run-a-node/12-prerequisites.md#1-build-the-binary), and `jq`.
- A key that is a member of the group of a council corporation, with coins for fees.
- To try it alone, a [local chain](../run-a-node/20-local-node-isolated.md): `cooluser`, `council_member1` and `council_member2` each control one seat.

## The rules of a vote

Read them on your chain:

```bash
export NODE=http://localhost:26657
export CHAIN_ID=vna-testnet-1
export COUNCIL=$(veranad query poa council --node $NODE -o json | jq -r .authority)

veranad query group group-policy-info $COUNCIL --node $NODE -o json | jq .info.decision_policy
```

| Rule | Node default at genesis | Local setup script |
|---|---|---|
| Share of the member corporations that must vote yes | 0.6666 | 0.6666 |
| Voting period | 336 hours | 30 seconds |
| Earliest execution after submission | 48 hours | 10 seconds |

The network governance framework sets the majorities of a network. The v5 node also refuses a council policy with a share below 0.6666, a voting period outside 30 seconds to 30 days, or an earliest execution below 10 seconds. The earliest execution may also be at most 7 days longer than the voting period.

## Steps

### 1. Find your seat

```bash
export KEY=<your-key>
export FEES="--gas auto --gas-adjustment 1.5 --gas-prices 0.25uvna"
export MEMBER=$(veranad keys show $KEY -a --keyring-backend test)
SEATS=$(veranad query poa council --node $NODE -o json | jq -c .members)

export SEAT=$(veranad query group groups-by-member $MEMBER --node $NODE -o json \
  | jq -r --argjson s "$SEATS" '.groups[]? | .admin as $a | select($s | index($a)) | $a')
echo $SEAT
```

`$SEAT` is the address of your corporation. Use your own keyring backend instead of `test`. In zsh, write `${=FEES}` where the commands below write `$FEES`. `0.25uvna` is the price of a local chain: [read the price](../../../reference/network/fees.md#network-gas-price) of yours.

### 2. Write the council messages

This example sets the parameter `twap_window` of the exchange rate module to 2 hours. Read the current value first:

```bash
veranad query xr params --node $NODE
```

```bash
cat > council-messages.json <<JSON
[
  {
    "@type": "/verana.xr.v1.MsgUpdateParams",
    "signer": "$COUNCIL",
    "params": { "twap_window": "7200s" },
    "keys": ["twap_window"]
  }
]
JSON
```

A parameter message writes only the parameters that `keys` names. Write decimals as decimals, such as `"0.06"`. See [parameters](../../../reference/network/parameters.md) and [input forms](../../../reference/network/input-forms.md).

### 3. Submit through your corporation

```bash
jq -n --arg seat "$SEAT" --arg member "$MEMBER" --arg council "$COUNCIL" \
  --slurpfile msgs council-messages.json '{
  group_policy_address: $seat, proposers: [$member], metadata: "",
  title: "Submit a council proposal", summary: "Set twap_window to 2 hours",
  messages: [{
    "@type": "/cosmos.group.v1.MsgSubmitProposal",
    group_policy_address: $council, proposers: [$seat], metadata: "",
    title: "Set twap_window to 2 hours", summary: "twap_window of xr to 2h",
    messages: $msgs[0]
  }]
}' > submit.json

veranad tx group submit-proposal submit.json --exec try \
  --from $KEY --keyring-backend test \
  --chain-id $CHAIN_ID --node $NODE $FEES -y -o json | jq -r .txhash
```

`--exec try` counts your signature as a yes in your corporation and runs its proposal at once when that is enough. If your corporation needs more members, they vote on it, then someone executes it. In that case, use the hash of that execution transaction in the next command.

Wait for the block, then read the council proposal id:

```bash
veranad query tx <txhash> --node $NODE -o json \
  | jq -r '[.events[] | select(.type=="cosmos.group.v1.EventSubmitProposal")
      | .attributes[] | select(.key=="proposal_id") | .value | gsub("\"";"") | tonumber] | max'

export ID=<proposal-id>
```

The transaction creates two proposals: yours and the council's. The council's has the higher id.

### 4. Each member corporation votes

Each corporation votes the same way, with its own `$KEY`, `$MEMBER` and `$SEAT`:

```bash
jq -n --arg seat "$SEAT" --arg member "$MEMBER" --arg id "$ID" '{
  group_policy_address: $seat, proposers: [$member], metadata: "",
  title: "Vote on council proposal \($id)", summary: "yes",
  messages: [{ "@type": "/cosmos.group.v1.MsgVote", proposal_id: $id,
    voter: $seat, option: "VOTE_OPTION_YES", metadata: "" }]
}' > vote.json

veranad tx group submit-proposal vote.json --exec try \
  --from $KEY --keyring-backend test \
  --chain-id $CHAIN_ID --node $NODE $FEES -y
```

The options are `VOTE_OPTION_YES`, `VOTE_OPTION_NO`, `VOTE_OPTION_ABSTAIN` and `VOTE_OPTION_NO_WITH_VETO`. Votes must land within the voting period. On a local chain that is 30 seconds, so prepare the files first.

```bash
veranad query group votes-by-proposal $ID --node $NODE
veranad query group tally-result $ID --node $NODE
```

### 5. Execute

After the earliest execution time, any account can execute a proposal that has enough votes:

```bash
veranad tx group exec $ID \
  --from $KEY --keyring-backend test \
  --chain-id $CHAIN_ID --node $NODE $FEES -y
```

All messages run together. If one fails, none applies, the proposal is final and the council starts again with a new one. An attempt before the earliest execution time runs no message. Try again after that time. A passed proposal that nobody executes expires 14 days after its voting period.

## Verify

```bash
veranad query xr params --node $NODE
```

`twap_window` is `2h0m0s`. A proposal that executed successfully is removed from the chain state, so `veranad query group proposal $ID` no longer finds it. Read the events of the execution transaction instead.

On your local chain, repeat the steps with `3600s` to put the value back.

## What the council can change

| Decision | Message in the council proposal |
|---|---|
| Parameters of a module | `/verana.<module>.v1.MsgUpdateParams` |
| Exchange rates and feeders | `MsgCreateExchangeRate`, `MsgSetExchangeRateState`, `MsgRescaleExchangeRate`, `MsgGrantExchangeRateAuthorization`, `MsgRevokeExchangeRateAuthorization` of `/verana.xr.v1` |
| Network slash and corporation exclusion | `MsgSlashTrustDeposit`, `MsgSetCorporationExclusion` of `/verana.td.v1` |
| Network governance framework | `MsgAddGovernanceFrameworkDocument`, `MsgIncreaseActiveGovernanceFrameworkVersion` of `/verana.gf.v1` |
| Validators | `MsgAddValidator`, `MsgRemoveValidator` of `/verana.poa.v1`. See [become a validator](../run-a-node/60-join-validator.md) |
| Members and decision policy | `MsgUpdateGroupMembers`, `MsgUpdateGroupPolicyDecisionPolicy` of `/cosmos.group.v1` |
| Software upgrades | `MsgSoftwareUpgrade`, `MsgCancelUpgrade` of `/cosmos.upgrade.v1beta1` |
| Consensus, staking and other chain parameters | the `MsgUpdateParams` of that module |

Most of these have no command of their own: you write them in the messages file. The fields are in the [message catalog](../../../reference/network/message-catalog.md).

- The two governance framework commands of `veranad tx gf` can write the message for you. Add `--network --from $COUNCIL --generate-only` and copy `body.messages`.
- `veranad tx upgrade software-upgrade` builds a token-vote proposal, which a v5 chain does not have. Write the upgrade message by hand.

## Software upgrades

### Schedule

The council messages file for an upgrade:

```json
[
  {
    "@type": "/cosmos.upgrade.v1beta1.MsgSoftwareUpgrade",
    "authority": "$COUNCIL",
    "plan": { "name": "<upgrade-name>", "height": "<height>", "info": "" }
  }
]
```

Replace `$COUNCIL`, `<upgrade-name>` and `<height>` with their values.

- `name` must be exactly the upgrade name built into the new binary.
- `height` must leave time for the vote and for every operator to install the binary.

To cancel before that height, the council executes `/cosmos.upgrade.v1beta1.MsgCancelUpgrade` with the field `authority`.

### Install the binary

Every node operator does this, validators and full nodes alike, before the height. The node must already [run under cosmovisor](../run-a-node/50-join-a-network.md#4-run-it-under-cosmovisor): `add-upgrade` fails before `cosmovisor init`.

```bash
veranad query upgrade plan --node $NODE

export DAEMON_NAME=veranad
export DAEMON_HOME=$HOME/.verana
cosmovisor add-upgrade <upgrade-name> <path-to-new-binary>
```

At the height, the node stops and cosmovisor starts the new binary. A node that is still catching up needs a [switch by hand](../run-a-node/50-join-a-network.md#5-pass-an-old-upgrade-while-catching-up).

v5 is a fresh chain. No upgrade leads from v4 to v5.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `key with address ... not found`, or `must be executed through a proposal of ...` | You tried to vote or propose for the seat with a plain transaction | Wrap the action in a proposal of the corporation, as in steps 3 and 4 |
| `$SEAT` is empty | Your key is in no council corporation | Use a member key of a seat |
| The vote transaction has `code: 0`, but its execution logs say `proposal not open for voting` | The votes came too late | Submit a new proposal |
| The executor result is a failure | A message failed, or you executed too early | Read the logs of the execution transaction. If they say that you must wait, execute again later. Otherwise fix the message and submit a new proposal |
| The node stops with `UPGRADE "..." NEEDED` | No binary under that upgrade name | Add it with `cosmovisor add-upgrade`, then [switch by hand](../run-a-node/50-join-a-network.md#5-pass-an-old-upgrade-while-catching-up): a new start does not switch the binary |

Do not use `--unsafe-skip-upgrades` to get past a halt. It skips the upgrade, so your node no longer matches the network.

## Next

- [Network parameters](../../../reference/network/parameters.md).
- [Specification: network governance](https://verana-labs.github.io/verifiable-trust-vpr-spec/#network-governance).
