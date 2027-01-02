---
title: "Decide on trust"
description: "Read the checks of a presentation and decide in your application."
sidebar_position: 72
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Decide on trust

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

The agent checks each presentation. Your application decides what to do with it, like a shop that checks an ID card and then decides whether to sell.

## Goal

Your application acts only on presentations that passed.

## Prerequisites

- A [presentation request](./70-verify.md) with an answer.

## Steps

### 1. Read the outcome

```http
GET $AGENT/v5/presentations/received/$PRESENTATION_ID
Authorization: Bearer $TOKEN
```

| `outcome` | Meaning |
|---|---|
| `PRESENTED` | Passed every check |
| `INVALID` | Failed a check. No claims are returned |
| `NO_LONGER_AVAILABLE` | The holder reports the credential can no longer be presented |
| `NO_ANSWER` | No answer for the schema |

### 2. Read the checks

`checks` lists each result: `SIGNATURE`, `ISSUER_AUTHORIZED_AT_ISSUANCE`, `ISSUER_VERIFIED`, `NOT_REVOKED`, `WITHIN_VALIDITY`, `HOLDER_BINDING`, `ANCHORED`, `VTJSC`, `SCHEMA_CONFORMANCE`, `HOLDER_ENTRY`.

### 3. Apply your own rule

Accept on `PRESENTED`. Add your own business rules on the claims, for example "the supplier tier must be gold".

### 4. Watch for change

`state` of a received credential is read at each call. `REVOKED` and `EXPIRED` come with `since`. Read it again before an important action.

### 5. Keep evidence

```http
GET $AGENT/v5/presentations/$PRESENTATION_ID/evidence
Authorization: Bearer $TOKEN
```

The agent keeps the presentation and the claims for `presentationRetention` of your policy, by default `31536000s`, then removes them.

## Verify

An answer with `outcome` `PRESENTED` shows a passing result for each check.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `ISSUER_VERIFIED` fails | The issuer is not a verifiable service | Reject, or ask the issuer |
| Claims are missing | The retention period passed, or the outcome is `INVALID` | Request again |

## Next

- [Fees, budgets and records](./80-fees-budgets-records.md)
