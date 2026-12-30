---
title: Block rewards and fees
description: Where newly minted VNA and transaction fees go on the Verana network, who receives a share, and what trust deposit holders get.
sidebar_position: 3
---

# Block rewards and fees

Every block creates new VNA. The network splits it, together with the transaction fees, between the community pool and the validators with their delegators. Trust deposit holders get a share only when governance funds it.

The figures on this page are for node v0.10.8 with the testnet values of 28 December 2026. Devnet has the same parameters. See [network parameters](./parameters.md) for the queries.

## The flow

```mermaid
flowchart TD
  M[Newly minted VNA] --> F[Fee collector]
  T[Transaction fees] --> F
  F -->|2%, community tax| E[Community pool intake]
  F -->|98%, by voting power| V[Validators]
  V -->|commission| O[Validator operator]
  V -->|the rest, by stake| D[Delegators]
  E -->|continuous funds, set by governance| Y[Yield pool of the trust deposit]
  E -->|everything else| C[Community pool]
  Y -->|up to the yield cap| H[Trust deposit holders]
  Y -->|excess| C
```

1. The mint module creates the VNA of the block. The amount is the inflation rate times the total supply, divided by `blocks_per_year` (6,311,520).
2. The distribution module takes the new VNA and the fees of the previous block together.
3. It sends 2% to the community pool intake.
4. It shares the other 98% among the bonded validators in proportion to their voting power. Each validator keeps its commission. The rest belongs to its delegators, in proportion to their stake.
5. The intake pays the continuous funds that governance has created, and the rest stays in the community pool.
6. The trust deposit module moves what arrived in its yield pool to the deposit holders, within the yield cap.

Inflation moves between 7% and 20% a year. It rises while less than 67% of the supply is staked, and falls above that.

## Worked example: 100 VNA minted

Testnet has three validators with 1000, 990 and 990 VNA bonded, each with 10% commission. There are no continuous funds.

| Share | VNA | Who receives it |
|---|---|---|
| Community pool | 2.00 | The pool, spent only by governance |
| Validator with 1000 VNA bonded | 32.89 | 3.29 to the operator as commission, 29.60 to its delegators |
| Each validator with 990 VNA bonded | 32.56 | 3.26 commission, 29.30 to its delegators |
| Trust deposit holders | 0 | Nothing is funded |

On the live chain one block mints about 0.025 VNA, so the same proportions apply in much smaller amounts.

Rewards and commission accumulate in the distribution module. They reach your account only when you withdraw them:

```bash
veranad tx distribution withdraw-all-rewards --from <key> \
  --chain-id vna-testnet-1 --node https://rpc.testnet.verana.network \
  --gas auto --gas-adjustment 1.5 --gas-prices 0.0025uvna
```

## Trust deposit holders

The yield of the trust deposit comes from a separate account, the yield pool (`yield_intermediate_pool`). It is meant to be filled by a continuous fund of the community pool, which governance creates with `MsgCreateContinuousFund`. It is an ordinary account, so any other transfer to it is distributed under the same rules. **Testnet and devnet have no continuous fund today, so trust deposit holders receive no yield.**

If governance creates one, three rules apply.

**The fund takes a share of the community pool intake, not of the block reward.** The intake is the 2% community tax. A fund of 50% therefore receives 1 VNA for every 100 VNA of rewards and fees.

**The yield is capped.** Each block, the module moves at most `deposit pool × trust_deposit_max_yield_rate ÷ blocks_per_year`, which is a yearly rate of 20% on the pool. It moves less if the yield pool holds less.

**The excess goes back.** When the module pays, whatever is left in the yield pool returns to the community pool in the same block.

For example, with a 50% fund and one block that mints 0.024949 VNA, 249 uvna reach the yield pool:

| Total trust deposits | Cap per block | Paid to deposit holders | Returned to the community pool |
|---|---|---|---|
| 1,000 VNA | 31 uvna | 31 uvna | 218 uvna |
| 10,000 VNA | 316 uvna | 249 uvna | 0 |

The payment raises `trust_deposit_share_value`, so every holder gains in proportion to their shares. A corporation then claims its yield with `MsgReclaimTrustDepositYield`.

While the total of all deposits is small (under about 32 VNA with these values), the cap is below 1 uvna per block: nothing is paid, and anything in the yield pool stays there. Testnet is at this level today.

The parameter `trust_deposit_block_reward_share` (0.20) is stored on chain, but the node does not use it to split rewards.

## Transaction fees

Transaction fees are paid in VNA, from the sender or from a fee granter. They join the newly minted VNA in the next block and are split the same way. No part of a fee is burned.

Trust fees, the price of an onboarding process or of a credential session, are a different thing. They move between corporations and trust deposits and never enter the block reward.

## Check it yourself

```bash
export API=https://api.testnet.verana.network
curl -s $API/cosmos/mint/v1beta1/inflation
curl -s $API/cosmos/distribution/v1beta1/params
curl -s $API/cosmos/protocolpool/v1/community_pool
curl -s $API/cosmos/protocolpool/v1/continuous_funds
curl -s $API/td/v1/params
```

The split of one block is in its events. Look for `mint`, `commission`, `rewards` and `yield_distribution`:

```bash
veranad query block-results <height> --node https://rpc.testnet.verana.network
```
