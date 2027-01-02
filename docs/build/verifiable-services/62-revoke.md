---
title: "Revoke issued credentials"
description: "Find what you issued and revoke it."
sidebar_position: 62
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Revoke issued credentials

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

## Goal

A credential you issued is `REVOKED`, and verifiers can see it.

## Prerequisites

- An [admin session](./101-admin-access.md) of a member or a delegate.
- A VS account with `RevokeDigest`, when the schema anchors a revocable digest.

## Steps

### 1. Find the credential

```http
GET $AGENT/v5/services/$VS_ID/issued?holder=did:webvh:QmU8exampleScid:agent.acme.example&state=VALID
Authorization: Bearer $TOKEN
```

### 2. Revoke

```http
POST $AGENT/v5/issued/$CREDENTIAL_ID/revoke
Authorization: Bearer $TOKEN

{ "reason": "The supplier contract ended." }
```

The agent uses each mechanism that applies: it revokes the digest on the registry, updates the status list, or both. A W3C credential can only be revoked through its digest, so the schema must anchor a revocable digest.

### 3. Wait for the transaction

While Revoke Digest waits, the credential carries `revocation`. The state becomes `REVOKED` when every mechanism is applied. The agent then tells the holder.

## Verify

```http
GET $AGENT/v5/issued/$CREDENTIAL_ID
Authorization: Bearer $TOKEN
```

`state` is `REVOKED` and `revokedAt` is set.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `not-allowed` | No mechanism applies to this credential | It cannot be revoked |
| `revocation.block` stays | The transaction cannot be sent | Clear the [blocked reason](./102-tasks-and-blocked-flows.md) |

## Next

- [Validate applicants](./63-validate-applicants.md)
