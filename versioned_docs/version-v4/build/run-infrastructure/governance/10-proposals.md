---
title: Governance proposals and upgrades
description: Submit, fund and vote on a governance proposal, and upgrade your node when a software upgrade passes.
persona: operator
surface: cli
verified_on: pending
---

# Governance proposals and upgrades

Changes to the Verana network are decided by on-chain governance. A proposal carries one or more messages. If the vote passes, the chain executes them. This guide covers software upgrades and parameter changes.

## Goal

A proposal is submitted, funded and voted on, and every node runs the right binary when a software upgrade takes effect.

## Prerequisites

- `veranad` v0.10.8, the version testnet and devnet run. See [Prerequisites for running a node](../run-a-node/12-prerequisites.md).
- A key with VNA for the deposit and the fees.
- To have a say in the vote, staked VNA.
- For upgrades, a node run by cosmovisor. See [Join the testnet](../run-a-node/50-join-testnet.md) for the install and the directory layout.

The commands below use these variables. They need `bash`. In `zsh`, the default shell on macOS, run `setopt sh_word_split` first, so that `$FEES` is read as separate options.

```bash
export NODE=https://rpc.testnet.verana.network
export API=https://api.testnet.verana.network
export CHAIN_ID=vna-testnet-1
export FEES="--gas auto --gas-adjustment 1.5 --gas-prices 0.0025uvna"
```

## Who can propose and vote

Any account can submit a proposal and any account can add to its deposit.

Voting power is staked VNA. A validator votes with all the stake delegated to it. A delegator who votes replaces the validator's vote for their own share. A vote from an account with nothing staked has no weight.

## The rules of a vote

These are the testnet values. Devnet has the same ones. Governance can change them, so read them before you rely on them:

```bash
veranad query gov params --node $NODE
```

| Setting | Testnet value |
|---|---|
| Minimum deposit | 10 VNA |
| Smallest single deposit | 1% of the minimum |
| Time to reach the deposit | 48 hours |
| Voting period | 10 minutes |
| Quorum | 33.4% of the staked VNA must vote |
| Threshold | more than 50% yes, not counting abstain |
| Veto | more than 33.4% `no_with_veto` rejects the proposal |
| Expedited proposal | 50 VNA deposit, 5 minute vote, 66.7% threshold |

The deposit comes back when the proposal passes or is rejected, and when it never reaches the minimum deposit. It is burned when the proposal is vetoed.

## Steps

### 1. Write the proposal file

#### A software upgrade

This is the proposal that upgraded testnet to v0.10.7. It is proposal 1 on testnet, submitted on 28 October 2026, and it took effect at height 219020, about one hour later.

```json
{
  "messages": [
    {
      "@type": "/cosmos.upgrade.v1beta1.MsgSoftwareUpgrade",
      "authority": "verana10d07y265gmmuvt4z0w9aw880jnsr700j22m4w8",
      "plan": {
        "name": "v0.10.7",
        "height": "219020",
        "info": "{\"binaries\":{\"linux/amd64\":\"https://github.com/verana-labs/verana-node/releases/download/v0.10.7/veranad-linux-amd64\",\"linux/arm64\":\"https://github.com/verana-labs/verana-node/releases/download/v0.10.7/veranad-linux-arm64\",\"darwin/amd64\":\"https://github.com/verana-labs/verana-node/releases/download/v0.10.7/veranad-darwin-amd64\",\"darwin/arm64\":\"https://github.com/verana-labs/verana-node/releases/download/v0.10.7/veranad-darwin-arm64\"}}"
      }
    }
  ],
  "metadata": "",
  "deposit": "10000000uvna",
  "title": "Upgrade to Verana v0.10.7",
  "summary": "Software upgrade to Verana v0.10.7. Fills the pp and de lookup indexes through state migrations and bounds block gas to 100,000,000.",
  "expedited": false
}
```

For your own upgrade:

- `authority` is the address of the governance module. Check it with `veranad query auth module-account gov --node $NODE`.
- `plan.name` must be exactly the upgrade name built into the new binary. It is also the name of the cosmovisor directory.
- `plan.height` must leave time for the vote and for every operator to install the binary. Testnet produces a block about every 6 seconds. Read the current height with `veranad status --node $NODE | jq -r .sync_info.latest_block_height`.

#### A parameter change

A parameter change sends the module's `MsgUpdateParams`. The message replaces all parameters of the module, so start from the live values and change only what you mean to change:

```bash
curl -s $API/td/v1/params | jq .params
```

This example raises `trust_deposit_rate` from 5% to 6%:

```json
{
  "messages": [
    {
      "@type": "/verana.td.v1.MsgUpdateParams",
      "authority": "verana10d07y265gmmuvt4z0w9aw880jnsr700j22m4w8",
      "params": {
        "trust_deposit_share_value": "1.000000000000000000",
        "trust_deposit_rate": "0.060000000000000000",
        "wallet_user_agent_reward_rate": "0.100000000000000000",
        "user_agent_reward_rate": "0.100000000000000000",
        "trust_deposit_max_yield_rate": "0.200000000000000000",
        "trust_deposit_block_reward_share": "0.200000000000000000"
      }
    }
  ],
  "metadata": "",
  "deposit": "10000000uvna",
  "title": "Raise the trust deposit rate to 6%",
  "summary": "trust_deposit_rate from 0.05 to 0.06.",
  "expedited": false
}
```

The chain keeps its own `trust_deposit_share_value`, whatever the file says. The [parameters page](../../../reference/network/parameters.md) lists every parameter. `veranad tx gov draft-proposal` writes a skeleton file for any message type.

### 2. Submit the proposal

```bash
veranad tx gov submit-proposal proposal.json \
  --from <key> --chain-id $CHAIN_ID --node $NODE $FEES
```

The answer has a `txhash`. A `code` of 0 only means that the transaction entered the mempool. Confirm that it ran:

```bash
veranad query tx <txhash> --node $NODE
```

Then find the proposal id:

```bash
veranad query gov proposals --node $NODE
```

### 3. Complete the deposit

A proposal with less than the minimum deposit waits in `PROPOSAL_STATUS_DEPOSIT_PERIOD`. Anyone can add to it:

```bash
veranad tx gov deposit <proposal-id> 5000000uvna \
  --from <key> --chain-id $CHAIN_ID --node $NODE $FEES
```

The voting period starts when the deposit is complete.

### 4. Vote

The options are `yes`, `no`, `abstain` and `no_with_veto`. You have 10 minutes on testnet.

```bash
veranad tx gov vote <proposal-id> yes \
  --from <key> --chain-id $CHAIN_ID --node $NODE $FEES
```

Confirm it with `veranad query tx <txhash>`, as in step 2.

### 5. Follow the result

```bash
veranad query gov tally <proposal-id> --node $NODE
veranad query gov proposal <proposal-id> --node $NODE
```

The status becomes `PROPOSAL_STATUS_PASSED`, `PROPOSAL_STATUS_REJECTED` or `PROPOSAL_STATUS_FAILED`. Failed means the vote passed but a message could not be executed. A parameter change is in force as soon as the status is passed. For a software upgrade, continue with step 6.

### 6. Install the upgrade binary before the plan height

Every node operator does this, validators and full nodes alike. Check the scheduled plan:

```bash
veranad query upgrade plan --node $NODE
```

Download the binary for your platform from the release, and check it against `md5sums.txt`:

```bash
export VERSION=v0.10.7
export RELEASE=https://github.com/verana-labs/verana-node/releases/download/$VERSION
curl -fLO $RELEASE/veranad-linux-amd64
curl -fsSL $RELEASE/md5sums.txt | grep linux-amd64
md5sum veranad-linux-amd64
```

The two checksums must be equal. Put the binary in the cosmovisor directory named after the plan:

```bash
mkdir -p $HOME/.verana/cosmovisor/upgrades/$VERSION/bin
cp veranad-linux-amd64 $HOME/.verana/cosmovisor/upgrades/$VERSION/bin/veranad
chmod +x $HOME/.verana/cosmovisor/upgrades/$VERSION/bin/veranad
$HOME/.verana/cosmovisor/upgrades/$VERSION/bin/veranad version
```

Do not replace the running binary and do not restart the node.

### 7. Let the chain reach the plan height

At the plan height the old binary stops with `UPGRADE "<name>" NEEDED at height: <height>` and writes `data/upgrade-info.json`. Cosmovisor reads that file, backs up the data, switches to `upgrades/<name>` and restarts the node. Blocks resume when validators with more than two thirds of the voting power run the new binary.

Without cosmovisor, stop the node at that point, replace the binary and start it again.

Cosmovisor makes the switch only on a node that is in step with the network. A node that is still catching up exits at the plan height before cosmovisor can act, and restarts in a loop. Switch it by hand, as in [step 7 of joining testnet](../run-a-node/50-join-testnet.md#7-switch-to-v0107).

## Releases with no upgrade plan

Some releases are installed as a plain binary replacement, with no proposal and no plan height. Testnet and devnet moved from v0.10.7 to v0.10.8 this way.

No proposal triggers the switch. Follow the release announcement. On a running node that is in step with the network, you can give cosmovisor the height yourself with `cosmovisor add-upgrade <name> <binary> --upgrade-height <height> --force`, as in [step 8 of joining testnet](../run-a-node/50-join-testnet.md#8-switch-to-v0108). When a release changes how blocks are executed, the validators must switch together. To do it by hand:

1. Agree on the time with the other validators.
2. Stop the node.
3. Replace the binary that cosmovisor runs: `$HOME/.verana/cosmovisor/current/bin/veranad`.
4. Start the node.

A node that executes blocks differently from the rest of the network computes a different state and stops.

## Verify

```bash
veranad query upgrade applied v0.10.7 --node $NODE
```

It returns the height at which the plan ran, `219020` on testnet. Check also that your node has caught up (`catching_up` is `false`):

```bash
veranad status | jq '.sync_info | {latest_block_height, catching_up}'
```

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| The transaction returned code 0 but nothing changed | Code 0 is only the mempool check | Run `veranad query tx <txhash>` and read the code and log there |
| The transaction is refused for its fee | Gas price under 0.0025uvna | Pass `--gas-prices 0.0025uvna` |
| Out of gas | The default gas limit is too low for the message | Pass `--gas auto --gas-adjustment 1.5` |
| The proposal disappeared | It did not reach the minimum deposit in 48 hours | Submit it again |
| The node stops with `UPGRADE "..." NEEDED` and stays down | No binary in `upgrades/<name>/bin`, or the directory name differs from the plan name | Install the binary under the exact plan name and start the node |
| `BINARY UPDATED BEFORE TRIGGER!` | The new binary started before the plan height | Run the previous binary until the plan height |
| The plan must not run | The vote passed by mistake, or the binary is faulty | Before the plan height, pass a proposal with `/cosmos.upgrade.v1beta1.MsgCancelUpgrade` |
| A validator is jailed after the upgrade | It missed more than 50 of the last 100 blocks | Fix the node, wait 10 minutes, then run `veranad tx slashing unjail` |

Do not use `--unsafe-skip-upgrades` to get past a halt. It skips the migration of the upgrade, so your node no longer matches the network.

## Next

- [Network parameters](../../../reference/network/parameters.md): every value that a proposal can change.
- [Block rewards and fees](../../../reference/network/block-rewards.md): the community pool that governance can spend.
