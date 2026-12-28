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
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/pull/161). No v5 release exists yet.
:::

You rotate when you change host or need a new identifier. The agent keeps the old identifier working for a transition window. Think of mail forwarding after a move.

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
