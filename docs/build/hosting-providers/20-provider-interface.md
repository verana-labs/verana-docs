---
title: "The provider interface"
description: "Sign in, accept terms, create a hosted service and follow it, call by call."
sidebar_position: 20
persona: operator
surface: admin-api
verified_on: pending
---

# The provider interface

:::info Draft
This page follows the draft [hosting provider v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/hosting-provider/spec.md). No hosting provider software exists yet.
:::

## Goal

Your corporation is a customer of a provider and has an active hosted service.

## Prerequisites

- A [corporation](../ecosystems/10-create-corporation.md) that accepted the governance framework of the network.
- An account that is a member of its group, or a delegate with `RegisterVerifiableService`.
- The `uri` of the `VerifiableServiceHostingProvider` entry of a provider you trust, as `$PROVIDER` here.

## Steps

### 1. Verify the provider

Resolve its identifier, check trust, check its provider credential, then read the signed descriptor. Do not use any call before the signature verifies with a key of the entry.

```http
GET $PROVIDER/v5/provider
```

```http
GET $PROVIDER/v5/catalogue
```

### 2. Sign in {#sign-in}

```http
POST $PROVIDER/v5/auth/challenge

{ "account": "verana1...", "corporationId": "42" }
```

Compare `audience` of the answer with the `uri` you called. Sign `vsp-auth:<audience>:<corporationId>:<nonce>`.

The signature is over an ADR-036 sign document, which is what a wallet produces for `signArbitrary`. It is JSON with sorted keys and no white space, with `account_number` `"0"`, an empty `chain_id`, `fee` `{"amount":[],"gas":"0"}`, empty `memo`, `sequence` `"0"` and one message of type `sign/MsgSignData` whose value has `data` (base64 of the string) and `signer`. Hash it with SHA-256 and sign with the `secp256k1` key. `pubKey` is base64 of the 33 byte compressed key, `signature` base64 of the 64 bytes.

```http
POST $PROVIDER/v5/auth/token

{ "account": "verana1...", "nonce": "...", "pubKey": "...", "signature": "..." }
```

The token lives at most 12 hours. There is no renewal.

### 3. Accept the terms

Show the terms of the provider's Service credential, check their digest, then sign `vsp-terms:<audience>:<corporationId>:<termsAndConditionsDigestSri>:<acceptedAt>` the same way.

```http
PUT $PROVIDER/v5/customer/terms
Authorization: Bearer $TOKEN

{ "digestSri": "sha384-...", "acceptedAt": "2026-12-28T10:00:00Z", "pubKey": "...", "signature": "..." }
```

### 4. Prepare a service

```http
POST $PROVIDER/v5/services
Authorization: Bearer $TOKEN

{ "item": "wallet-standard", "reference": "0d3f9a52-6c1e-4b7a-9d55-2f0c8a3e7b11" }
```

The answer is `201` with the `id`. The `reference` makes a retry safe. Read the service until its state is `PREPARED`:

```http
GET $PROVIDER/v5/services/svc_8c41f0
Authorization: Bearer $TOKEN
```

### 5. Check the statement and register

Before you register, check the signature of `statement`, that `serviceId`, `did` and `vsAccount` are those of the service, that `corporationId` is yours, that it is not expired, that no entry holds the identifier, and that the VS account is the VS account of no other corporation and holds no delegate authorization of yours. Then register the service with [Register Verifiable Service](../ecosystems/14-register-a-verifiable-service.md), starting from the `recommended` settings. You pay the creation fee. Accept the governance framework of the ecosystem of the Service schema if you have not.

A prepared service waits at least 7 days. After `expiresAt` it is discarded.

### 6. Operate

The service becomes `ACTIVE` when the entry matches. Manage it at its own [administration interface](../verifiable-services/101-admin-access.md).

```http
POST $PROVIDER/v5/services/svc_8c41f0/suspend
Authorization: Bearer $TOKEN
```

```http
POST $PROVIDER/v5/services/svc_8c41f0/resume
Authorization: Bearer $TOKEN
```

```http
PATCH $PROVIDER/v5/services/svc_8c41f0
Authorization: Bearer $TOKEN

{ "item": "wallet-pro" }
```

```http
GET $PROVIDER/v5/events?after=000000000042&limit=50
Authorization: Bearer $TOKEN
```

### 7. Close or leave

```http
POST $PROVIDER/v5/services/svc_8c41f0/close
Authorization: Bearer $TOKEN
```

Closing is final. The identifier stops resolving and the credentials it issued cannot be verified. Clear the VS account on the service entry, with `veranad tx vs update-verifiable-service <corporation> <vs-id> --clear-vs-account`.

To move to another host and keep the service, reserve the identifier of the new host on your entry. Then put the rotation and the VS account update in one proposal. Wait for the transition window to end before you close the service here. A provider may also give you an [archive](../../reference/hosting-provider/index.md) of the data for the new host. Ask for it after the rotation and before you close. It may also offer a next identifier, to change the identifier without leaving.

You can close your customer account when no service is `ACTIVE` or `SUSPENDED` and nothing is owed. The provider then discards the services that never ran:

```http
POST $PROVIDER/v5/customer/close
Authorization: Bearer $TOKEN
```

## Verify

`GET $PROVIDER/v5/services/{id}` shows `ACTIVE`, and the DID Document of the service names the provider with a `HostingProvider` entry.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `PREPARED` with `ENTRY_MISMATCH` | The entry names another VS account | Set the one of the statement |
| `FAILED` | Another owner registered the identifier, or the preparation failed | Read `reasons`, then prepare a new service |
| `causes-hold` or `payment-required` | A cause holds | Read `reasons` |
| `state-conflict` on prepare | The account is `NEW` or `CLOSED` | Accept the terms |

## Next

- [Reference](../../reference/hosting-provider/index.md)
