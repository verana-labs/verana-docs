---
title: "Fees, budgets and records"
description: "Who pays, how you cap spending, and what the registry records."
sidebar_position: 80
persona: operator
surface: admin-api
verified_on: pending
---

# Fees, budgets and records

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

Your VS account signs, and your corporation pays the trust fees and deposits. The VS account pays its own network fees unless your corporation contributes to them. You cap what it may spend, like a company card with a limit.

## Goal

Your service can pay what it must, and no more than you allow.

## Prerequisites

- A [registered service](./19-register-the-service.md). Read [the fee model](../ecosystems/41-fee-model.md).

## Steps

### 1. Set the limits on the service entry

| Term | What it limits |
|---|---|
| Spend limit | Trust fees and deposits the VS account may cause per cycle |
| Fee spend limit | Network fees that your corporation pays for the account |
| Period | Length of a cycle of the spend limit. The network fee contribution follows a period set for the whole network |

Set them when you register or update the service entry. Without a spend limit, the spending of the VS account is not bounded.

### 2. Know when a record is needed

| Exchange | Record needed when |
|---|---|
| Issuance | Fees are above 0, or the credential is anchored |
| Presentation | Fees are above 0, the schema has a presentation validity period, or anchoring is asked |

With no record needed, the agent sends nothing and reports the step as `SKIPPED`.

### 3. Trust the fee ceiling

The agent asks an indexer whether the registry will accept a message before it sends it. It takes the fees from that answer, and sets `max_trust_fees` on each record. A higher fee aborts the transaction.

### 4. Keep digests in mind

A schema with a revocable digest stores a digest entry until the credential expires. That is what [revocation](./62-revoke.md) acts on.

## Verify

The VS account settings show the account the entry names:

```http
GET $AGENT/v5/services/$VS_ID/settings/vs-account
Authorization: Bearer $TOKEN
```

To replace the account, create the next one, then name it in the service entry:

```http
POST $AGENT/v5/services/$VS_ID/settings/vs-account/next
Authorization: Bearer $TOKEN
```

## Troubleshooting

| Block | Cause | Fix |
|---|---|---|
| `BUDGET` | The cycle budget is used up | Raise the limit, or wait for `block.data.nextCycleAt` |
| `FUNDS` | The funding account cannot cover fees and deposit | Fund the account named in `block.data.account` |
| `FEES` | Network fees cannot be paid | Check `block.data.payer` |
| `EXCHANGE_RATE` | No valid rate | Wait; the agent retries |

## Next

- [Events and webhook](./100-events.md)
