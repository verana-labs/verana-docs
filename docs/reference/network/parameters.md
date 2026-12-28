---
title: Network parameters
description: Every parameter of the Verana v4 network, with its testnet value, unit, meaning and who can change it.
sidebar_position: 2
---

# Network parameters

A parameter is a network-wide setting stored on chain. This page lists the parameters of node v0.10.8 with the testnet values of 28 December 2026. Devnet has the same values. They change by proposal, so read the live value before you rely on it.

Unless a table says otherwise, only [governance](../../build/run-infrastructure/governance/10-proposals.md) changes a parameter, with the `MsgUpdateParams` of its module.

```bash
export API=https://api.testnet.verana.network
export NODE=https://rpc.testnet.verana.network
```

## Registry parameters

Four registry modules have parameters: trust deposit, credential schema, delegation and exchange rate. Corporation, ecosystem, governance framework, participant and digest have none.

### Trust deposit (`td`)

```bash
curl -s $API/td/v1/params
```

| Parameter | Testnet value | Unit | Meaning |
|---|---|---|---|
| `trust_deposit_rate` | 0.05 | fraction | Extra share of a trust fee that the payer adds to its trust deposit. The same share of what the beneficiary earns goes into the beneficiary's deposit. |
| `user_agent_reward_rate` | 0.10 | fraction of the fee | Paid in a credential session that names a user agent |
| `wallet_user_agent_reward_rate` | 0.10 | fraction of the fee | Paid in a credential session that names a wallet user agent |
| `trust_deposit_share_value` | 1.0 | VNA per share | Value of one share of the deposit pool. The chain raises it when it pays yield. A proposal cannot change it. |
| `trust_deposit_max_yield_rate` | 0.20 | fraction per year | Upper limit of the yield on the deposit pool |
| `trust_deposit_block_reward_share` | 0.20 | fraction | Stored on chain. The node does not use it to split rewards, see [block rewards](./block-rewards.md). |

In practice, with `trust_deposit_rate` at 5%: an applicant who starts an onboarding process with a 100 VNA fee pays 100 VNA and adds 5 VNA to its trust deposit.

`veranad query td params` prints these rates as whole numbers multiplied by 10^18. The REST query above prints decimals.

### Credential schema (`cs`)

```bash
curl -s $API/cs/v1/params
```

| Parameter | Testnet value | Unit | Meaning |
|---|---|---|---|
| `credential_schema_schema_max_size` | 8192 | bytes | Largest JSON schema that can be stored |
| `credential_schema_issuer_grantor_validation_validity_period_max_days` | 3650 | days | Longest validity period a schema can set for issuer grantors |
| `credential_schema_verifier_grantor_validation_validity_period_max_days` | 3650 | days | Same, for verifier grantors |
| `credential_schema_issuer_validation_validity_period_max_days` | 3650 | days | Same, for issuers |
| `credential_schema_verifier_validation_validity_period_max_days` | 3650 | days | Same, for verifiers |
| `credential_schema_holder_validation_validity_period_max_days` | 3650 | days | Same, for holders |

The chain refuses to create a schema over a limit, and to update its validity periods beyond one.

### Delegation (`de`)

```bash
curl -s $API/de/v1/params
```

| Parameter | Testnet value | Unit | Meaning |
|---|---|---|---|
| `vs_operator_fee_period` | 86400s (1 day) | duration | Length of the cycle of the fee budget of a VS operator. The fee spend limit of each authorization is an amount per cycle. |

### Exchange rate (`xr`)

```bash
curl -s $API/xr/v1/params
```

| Parameter | Testnet value | Unit | Meaning |
|---|---|---|---|
| `max_validity_duration` | 31536000s (365 days) | duration | Longest validity that a new exchange rate can have |

## Chain parameters

### Governance

```bash
veranad query gov params --node $NODE
```

| Parameter | Testnet value | Meaning |
|---|---|---|
| `min_deposit` | 10 VNA | Deposit that opens the vote |
| `min_deposit_ratio` | 0.01 | Smallest single deposit, as a share of the minimum |
| `max_deposit_period` | 48 hours | Time to reach the deposit |
| `voting_period` | 10 minutes | Length of the vote |
| `quorum` | 0.334 | Share of the staked VNA that must vote |
| `threshold` | 0.5 | Share of yes among the votes that are not abstain |
| `veto_threshold` | 0.334 | Share of `no_with_veto` that rejects the proposal and burns the deposit |
| `expedited_voting_period` | 5 minutes | Length of an expedited vote |
| `expedited_threshold` | 0.667 | Threshold of an expedited vote |
| `expedited_min_deposit` | 50 VNA | Deposit of an expedited proposal |

### Staking

```bash
curl -s $API/cosmos/staking/v1beta1/params
```

| Parameter | Testnet value | Meaning |
|---|---|---|
| `unbonding_time` | 21 days | Time before undelegated VNA is free to spend |
| `max_validators` | 100 | Size of the active validator set |
| `max_entries` | 7 | Unbonding or redelegation entries that can run at once between the same accounts |
| `historical_entries` | 10000 | Past headers that the chain keeps |
| `min_commission_rate` | 0 | Lowest commission a validator can set |
| `bond_denom` | `uvna` | Staked coin. 1 VNA is 1,000,000 uvna. |

### Slashing

```bash
curl -s $API/cosmos/slashing/v1beta1/params
```

| Parameter | Testnet value | Meaning |
|---|---|---|
| `signed_blocks_window` | 100 blocks | Window in which missed blocks are counted, about 10 minutes |
| `min_signed_per_window` | 0.5 | A validator that signs less than this share of the window is jailed |
| `downtime_jail_duration` | 10 minutes | Time before a jailed validator can unjail |
| `slash_fraction_downtime` | 0.01 | Share of stake removed for downtime |
| `slash_fraction_double_sign` | 0.05 | Share of stake removed for signing two blocks at one height |

### Mint

```bash
curl -s $API/cosmos/mint/v1beta1/params
curl -s $API/cosmos/mint/v1beta1/inflation
```

| Parameter | Testnet value | Meaning |
|---|---|---|
| `inflation_min` | 7% per year | Lowest inflation |
| `inflation_max` | 20% per year | Highest inflation |
| `inflation_rate_change` | 0.13 | Fastest change of inflation in a year |
| `goal_bonded` | 67% | Share of the supply that the inflation aims to have staked |
| `blocks_per_year` | 6,311,520 | Used to turn the yearly inflation and yield into per-block amounts. Testnet blocks take about 6 seconds, so a real year has fewer blocks. |
| `mint_denom` | `uvna` | Minted coin |

### Distribution and community pool

```bash
curl -s $API/cosmos/distribution/v1beta1/params
curl -s $API/cosmos/protocolpool/v1/params
curl -s $API/cosmos/protocolpool/v1/continuous_funds
```

| Parameter | Testnet value | Meaning |
|---|---|---|
| `community_tax` | 2% | Share of rewards and fees that goes to the community pool |
| `withdraw_addr_enabled` | true | A delegator can send rewards to another address |
| `enabled_distribution_denoms` | `uvna` | Coins that continuous funds can receive |
| `distribution_frequency` | 1 block | How often the continuous funds are paid |

The continuous fund list is empty on testnet and devnet.

### Block limits

```bash
curl -s $API/cosmos/consensus/v1/params
```

| Parameter | Testnet value | Unit | Meaning |
|---|---|---|---|
| `block.max_gas` | 100,000,000 | gas | Most gas in one block. Set by the v0.10.7 upgrade. |
| `block.max_bytes` | 22,020,096 | bytes | Largest block |

### Minimum gas price

This is not a network parameter. Each node operator sets `minimum-gas-prices` in `app.toml`, and the node refuses a transaction that offers less. The public testnet node uses 0.0025uvna:

```bash
curl -s $API/cosmos/base/node/v1beta1/config
```
