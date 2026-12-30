---
title: "Rotate the identifier"
description: "Move your service to a new identifier without losing its credentials."
sidebar_position: 105
persona: operator
surface: admin-api
verified_on: pending
---

# Rotate the identifier

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

You rotate when you change host, move to another installation or need a new identifier. The agent keeps the old identifier working for a transition window. Think of mail forwarding after a move.

Inside one installation, follow the steps below. To move to another installation, see [move to another installation](#move).

## Goal

Your service entry names the new identifier, and the service stays trusted.

## Prerequisites

- A host for the new identifier.
- Funds: reserving a new identifier costs the creation fee, and the agent issues your credentials again.

## Steps

### 1. Create the next identifier

With multi tenant, the software that manages tenants [calls the agent](./106-multi-tenant.md):

```http
PUT $TENANCY/v5/tenants/acme/next-identifier

{ "host": "agent.acme.example" }
```

With single tenant, add the new origin to `IDENTIFIER_ORIGINS` and restart. The agent serves the new DID Document on that host and writes the identifier to its log.

### 2. Reserve and rotate on the registry

Your corporation reserves the next identifier on the service entry, then rotates the entry to it. The rotation needs a proposal of the group of your corporation: no delegate can sign it. Read it from the service:

```http
GET $AGENT/v5/services/$VS_ID
Authorization: Bearer $TOKEN
```

`nextVid` is the value to reserve. You choose the transition window on the rotation, up to the network maximum, which is also the default. A window of 0 ends the old identifier at once. See [register a verifiable service](../ecosystems/14-register-a-verifiable-service.md).

### 3. Let the agent do the rest

It serves the new host, issues again what you issued, asks again for what you hold, publishes again your AnonCreds schemas and tells your peers. Follow the flows, because some may be `BLOCKED`.

### 4. Move the administration clients

The address of the administration interface changes with the host. Sign in again at the new address.

## Move to another installation {#move}

A service moves by a rotation to the identifier of a tenant prepared in the new installation. It works like a next identifier, across two installations. You need a delegate that may update verifiable services, and a proposal of the group of your corporation.

### 1. Prepare the tenant in the new installation

With multi tenant, the software that manages tenants [prepares it](./106-multi-tenant.md), on a new host. With single tenant, deploy with `PUBLIC_URL` and `CORPORATION_ID`. The agent writes the identifier and the VS account to its log. Note both.

### 2. Reserve its identifier

Your delegate reserves the identifier on the service entry. This pays the creation fee.

```bash
veranad tx vs update-verifiable-service "$CORP" "$VS_ID" \
  --reserved-vid "$NEW_DID" \
  --from "$DELEGATE" --fee-granter "$CORP" \
  --gas auto --gas-adjustment 1.5 --gas-prices 0.25uvna \
  --chain-id "$CHAIN_ID" --node "$NODE"
```

The new tenant then reads the credentials that the service publishes, checks them, and publishes them in its own DID Document. Wait until that document shows them.

### 3. Rotate and change the VS account in one proposal

Build both messages. The first rotates the entry. The second names the VS account of the new tenant, with its message types and budgets. Choose the limits you want: see [register a verifiable service](../ecosystems/14-register-a-verifiable-service.md).

```bash
veranad tx vs rotate-verifiable-identifier "$VS_ID" "$NEW_DID" \
  --from "$CORP" --generate-only --chain-id "$CHAIN_ID" --node "$NODE" \
  | jq '.body.messages[0]' > rotate.json

veranad tx vs update-verifiable-service "$CORP" "$VS_ID" \
  --vs-account "$NEW_VS_ACCOUNT" \
  --vs-account-msg-types record-credential-issuance --vs-account-msg-types record-credential-presentation \
  --vs-account-msg-types validate-onboarding --vs-account-msg-types revoke-digest \
  --vs-account-msg-types trigger-resolver \
  --vs-account-spend-limit 1000000000uvna --vs-account-period 720h \
  --vs-account-fee-spend-limit 50000000uvna \
  --from "$CORP" --generate-only --chain-id "$CHAIN_ID" --node "$NODE" \
  | jq '.body.messages[0]' > account.json
```

Put `rotate.json` and `account.json` in the `messages` of one proposal, then submit, vote and execute it with the [proposal flow](../ecosystems/11-delegates-and-proposals.md). The registry executes the two together. The former identifier stays valid for the transition window.

### 4. Activate the new tenant

With multi tenant, the software that manages tenants calls `activate` with the `vsId`. With single tenant, the agent activates by itself when the entry names its identifier and its VS account. It then issues its own Service credential again, when the service had issued it to itself and you set no new claims. It asks the issuers for the other credentials.

### 5. Export from the former installation

Export after the rotation, so that the archive is complete. With multi tenant:

```http
POST $OLD_TENANCY/v5/tenants/acme/export

{ "destination": "https://storage.example/upload-once" }
```

With single tenant, set `EXPORT_DESTINATION` to that URL and restart. The archive holds no keys.

During the transition window, the former installation starts no exchange and issues no credential. Keep it running until the window ends. Do not close the tenant before then: closing destroys its keys, and its identifier stops resolving.

### 6. Import and confirm

Give the new installation a URL that answers a `GET` with the archive. With multi tenant:

```http
POST $TENANCY/v5/tenants/acme/import

{ "source": "https://storage.example/archive" }
```

With single tenant, set `IMPORT_SOURCE` to that URL and restart. The agent verifies the archive and applies nothing yet. An account that may configure reads what the import will do, then confirms it:

```http
GET $AGENT/v5/services/$VS_ID/import
Authorization: Bearer $TOKEN
```

```http
POST $AGENT/v5/services/$VS_ID/import/confirm
Authorization: Bearer $TOKEN
```

The new tenant takes the held credentials, the issued credentials and the settings you have not set. It offers again what the service issued. Flows that were not finished stay in the former installation.

## What others must do

- A holder that takes no new credential holds one that fails after the window.
- Your application offers again the credentials you issued over OpenID4VCI. The agent does not.
- An issuer under your AnonCreds schema issues again within the window.

## Verify

`vid` of the service shows the new identifier, and [the service is trusted](./23-check-trusted.md).

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| Flows blocked with `IDENTIFIER` | The rotation is in progress | Wait, or check the entry |
| The agent refuses to start | An origin of an identifier it needs is missing | Keep the origin in the variables until the window ends |
| The new identifier is one the agent does not hold | The entry rotated to another identifier | Check the reserved value |

## Next

- [Run many tenants](./106-multi-tenant.md)
