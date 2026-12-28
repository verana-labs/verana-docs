---
title: Fees
description: The network gas price, the required fee, gas caps, creation fees, epochs and the distribution order.
---

# Fees

This page gives the fee rules of v5. For the reasons behind them, see [fees and distribution](../../understand/network/fees-and-distribution.md).

## Network gas price

The network has one price for a unit of gas, the parameter `network_gas_price`, in minor units of the main fiat currency. The node converts it to `uvna` with the genesis exchange rate:

```text
network_gas_price_native = network_gas_price × rate / 10^rate_scale
```

- The price in `uvna` is recomputed once per epoch, in the boundary block. It does not change within an epoch.
- From one epoch to the next it can at most double or halve. A larger move continues at the next boundaries.
- If no valid exchange rate is available at the boundary, the last stored rate is used.
- A change of `network_gas_price` by the council applies at the next boundary.
- Validators apply no minimum gas price of their own.

Read the current price:

```bash
veranad q td gas-price --node "$NODE" -o json
```

The answer contains `network_gas_price`, `network_gas_price_native`, the epoch, its end and the gas cap of each message type. The REST route is `/td/v1/gas-price`.

## Required fee

```text
required_fee = gas_limit × network_gas_price_native, rounded up to a whole number of uvna
```

- Fees are paid in `uvna` only. Another denom is refused with code 10.
- A declared fee below the required fee is refused with code 13.
- The declared fee is a maximum. The network takes the required fee and never the excess.
- The fee is taken before the messages run. A transaction whose messages fail still pays it. Unused gas is not refunded.
- A transaction whose fee cannot be taken is not included in a block, and nothing is charged.
- The whole fee goes to the distribution pool.

## Compute a fee

The steps below send 1 VNA. The numbers come from a local v5 chain with a price of 0.25 `uvna` per unit of gas. Your gas estimate and price can differ.

1. Read the price.

```bash
veranad q td gas-price --node "$NODE" -o json | jq -r .network_gas_price_native
# 0.250000000000000000
```

2. Simulate the transaction to estimate the gas.

```bash
veranad tx bank send "$FROM_ADDRESS" "$TO_ADDRESS" 1000000uvna \
  --from "$FROM_ADDRESS" --node "$NODE" --chain-id "$CHAIN_ID" --dry-run
# gas estimate: 69384
```

3. Add a margin and multiply by the price. A margin of 1.5 on 69384 gives about 104000 gas, and 104000 × 0.25 = 26000 `uvna`.

4. Sign and send with that gas and fee.

```bash
veranad tx bank send "$FROM_ADDRESS" "$TO_ADDRESS" 1000000uvna \
  --from "$FROM_ADDRESS" --node "$NODE" --chain-id "$CHAIN_ID" \
  --gas 104000 --fees 26000uvna
```

The account is charged 26000 `uvna` in fees, on top of the amount sent. The same transaction with `--gas 100000 --fees 50000uvna` is charged 25000 `uvna`, because the excess is not taken.

The command line can also do steps 2 and 3:

```bash
veranad tx bank send "$FROM_ADDRESS" "$TO_ADDRESS" 1000000uvna \
  --from "$FROM_ADDRESS" --node "$NODE" --chain-id "$CHAIN_ID" \
  --gas auto --gas-adjustment 1.5 --gas-prices 0.25uvna
```

A transaction that waits while the price rises at an epoch boundary is left out. Send it again, or sign a fee with a small margin.

## Gas cap for fee-granted transactions

A transaction is fee-granted when its fee payer is not its signer: a delegate or a VS account paid by its corporation, a sponsorship, or any other fee allowance. Its `gas_limit` must not exceed the sum of `max_gas_per_msg_type` over its messages. A message type without an entry counts 0, so it cannot be fee-granted. A transaction over the cap is refused with code 41 and nothing is charged. A transaction that the signer pays has no cap.

Simulate a fee-granted transaction with its fee granter set (`--fee-granter`). Drawing on an allowance costs gas, so an estimate without the granter is too low.

## Who pays

A fee granter pays the network fee when the transaction names it and its allowance accepts the draw.

- A corporation pays only for its own messages. When the fee granter is the policy account of a corporation, every message must act for that corporation. Otherwise the transaction is refused with code 1131, before any allowance is used.
- Messages of the group module count for a corporation when they target its group: proposal submission, vote, execution, withdrawal and leaving the group. The node sets no gas cap for leaving the group, so a fee grant does not cover that message until the council adds one.
- With an active sponsor that covers fees, the sponsor pays, after the allowance of the corporation accepts the draw. If the sponsor or its allowance cannot pay, the corporation pays.

See [corporations and delegates](../../understand/ecosystems/corporations-and-delegates.md) and [sponsored corporations](../../understand/ecosystems/sponsored-corporations.md).

## Creation fees

Creating some entries costs a fee set by the council in fiat. It is paid in `uvna`, at the rate of the block, to the distribution pool. It is not refunded and mints no trust units. A fee of 0 costs nothing and needs no exchange rate. A fee above 0 makes the message fail while the exchange rate is disabled or expired.

| Message | Fees | Who pays |
| --- | --- | --- |
| `MsgCreateCorporation` | `corporation_creation_fee`, `gf_document_creation_fee`, and `vs_creation_fee` when a `vid` is given | The signer, who must be able to pay the sum |
| `MsgCreateEcosystem` | `ecosystem_creation_fee`, `gf_document_creation_fee` | Funding account of the corporation |
| `MsgCreateCredentialSchema` | `credential_schema_creation_fee` | Funding account of the corporation |
| `MsgRegisterVerifiableService` | `vs_creation_fee` | Funding account of the corporation |
| `MsgUpdateVerifiableService` | `vs_creation_fee`, only when it reserves a new identifier | Funding account of the corporation |
| `MsgStoreDigest` | `digest_creation_fee`, only when it creates the entry. A digest anchored by an issuance is free | Funding account of the corporation |
| `MsgAddGovernanceFrameworkDocument` | `gf_document_creation_fee`, only when it creates a document. A replaced document is free | Funding account of the corporation, or the council account for the network framework |

The funding account of a corporation is the policy account of its active sponsor, when the sponsorship covers the message type and can pay. Otherwise it is the policy account of the corporation. The spend limit of a delegate and the budget of a VS account count the creation fee.

## Epochs

An epoch is one day by default. The length is set at genesis and never changes. Epochs are counted from the genesis time of the first genesis.

The first block after an epoch ends is its boundary block. After its transactions, the node does these steps for the ended epoch, in order:

1. It computes the signed block ratio of each validator.
2. It pays out the distribution pool.
3. It lowers the value of the trust unit by `tu_decay_rate`.
4. It applies a pending decay rate.
5. It recomputes the gas price in `uvna`.

If the chain misses boundaries, the node processes each one in turn. An epoch without blocks is not paid, and the pool carries over.

## Distribution order

The pool is paid out in this order:

1. **Validators.** Each validator receives `validator_node_budget`. The full amount is paid from `validator_target_uptime` signed blocks. Between `validator_min_uptime` and the target the payment grows linearly from zero. Below the minimum it is zero. A validator added or removed during the epoch is measured over the blocks of its membership, and its payment is pro-rated to that share.
2. **Council treasury.** `council_budget`, paid to the council account.
3. **Foundation treasury.** `foundation_budget`, paid to `foundation_account`.
4. **Bonded holders.** A capped yield, only while `bonding_enabled` is true. It is false at genesis. The current node build has no bonding mechanism, so this item pays nothing in either case.
5. **Burn.** The rest is burned.

Budgets are in fiat and converted at the current rate. Without a valid rate the payout of that epoch is skipped and the pool is kept. If the pool is too small, items are paid in order. No `uvna` is created after launch.

The parameters are on [network parameters](./parameters.md).
