---
title: "Issue credentials over the trusted channel"
description: "Offer a credential, review a request and let a policy issue for you."
sidebar_position: 60
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Issue credentials over the trusted channel

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

## Goal

A holder receives a credential from your service, and the registry holds the record when one is needed.

## Prerequisites

- An [accreditation](./40-find-ecosystems.md) as issuer, or an open schema.
- An [admin session](./101-admin-access.md) of a member or a delegate. A person signed in with an identity provider cannot offer.
- A VS account with `RecordCredentialIssuance`, and a [budget](./80-fees-budgets-records.md) when fees apply.

## Steps

### 1. Offer

```http
POST $AGENT/v5/flows/issuances/offers
Authorization: Bearer $TOKEN

{
  "vsId": "812",
  "peer": "did:webvh:QmU8exampleScid:agent.acme.example",
  "schemaId": "vpr:verana:vna-testnet:cs:17",
  "reference": "supplier-S-4471",
  "offer": {
    "claims": { "supplierCode": "S-4471", "tier": "gold" },
    "validUntil": "2027-12-31T00:00:00Z"
  }
}
```

The agent validates the claims against the schema, checks the holder, and sends the offer. `validUntil` is required under a schema with a revocable digest.

Without `offer`, the flow opens a task `ISSUANCE_REVIEW`.

### 2. Review a request

A holder can also ask you first. A task `ISSUANCE_REVIEW` opens with the claims and documents. You answer with one of:

```http
POST $AGENT/v5/tasks/$TASK_ID/actions
Authorization: Bearer $TOKEN

{
  "action": "offer",
  "version": "1",
  "data": {
    "claims": { "supplierCode": "S-4471", "tier": "gold" },
    "validUntil": "2027-12-31T00:00:00Z"
  }
}
```

```http
POST $AGENT/v5/tasks/$TASK_ID/actions
Authorization: Bearer $TOKEN

{
  "action": "refuse",
  "version": "1",
  "data": { "reason": "invalid-claims", "comment": "The registration number does not match." }
}
```

```http
POST $AGENT/v5/tasks/$TASK_ID/actions
Authorization: Bearer $TOKEN

{
  "action": "request-information",
  "version": "1",
  "data": { "text": "Send the registration certificate." }
}
```

### 3. Issue without a task

```http
PUT $AGENT/v5/services/$VS_ID/settings/policy
Authorization: Bearer $TOKEN

{
  "autoIssue": [{ "schemaId": "vpr:verana:vna-testnet:cs:17" }],
  "offerValidity": "604800s"
}
```

A `PUT` replaces the whole policy. Send `acceptOffersFrom` and your other values again, or they return to their defaults. Only a member of the group, or a delegate that may register verifiable services, can set the policy.

`autoIssue` applies to a holder that already has the `HOLDER` entry the schema requires, with claims that validate.

### 4. Know what happens on acceptance

The agent records the issuance on the registry before it delivers the credential, when the exchange needs a record. The holder never receives a credential whose record failed.

## Verify

```http
GET $AGENT/v5/services/$VS_ID/issued?schemaId=vpr:verana:vna-testnet:cs:17
Authorization: Bearer $TOKEN
```

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| Flow `BLOCKED` with `VTJSC` | The schema of the ecosystem does not verify | Read `block.data.cause` of the flow, contact the ecosystem |
| Flow `BLOCKED` with `BUDGET`, `FUNDS` or `FEES` | Money | See [fees and budgets](./80-fees-budgets-records.md) |
| Flow `FAILED` | The claims fail the schema at signing | Fix the claims and offer again |

## Next

- [OpenID4VC and AnonCreds](./61-issue-openid4vc-anoncreds.md)
