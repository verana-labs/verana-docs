---
title: "Declare service endpoints"
description: "What the agent publishes in the DID Document and how to add entries of your own."
sidebar_position: 32
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Declare service endpoints

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

The DID Document of your service says where to reach it and what it presents. The agent writes its own entries. You add the others.

## Goal

Your DID Document lists the endpoints your users need.

## Prerequisites

- An [admin session](./101-admin-access.md) of a member of the group, or a delegate that may register verifiable services.

## Steps

### 1. Know what the agent maintains

It publishes the trusted channel (`DIDCommMessaging`), a presentation per published credential and schema, the administration interface (`VsAgentAdminAPI`), onboarding offers, status lists and, when they are on, the OpenID4VC endpoints. See [public endpoints](../../reference/vs-agent/public-endpoints.md).

### 2. Add your own entry

For example a web portal of your service:

```http
POST $AGENT/v5/services/$VS_ID/settings/entries
Authorization: Bearer $TOKEN

{
  "type": "LinkedDomains",
  "serviceEndpoint": "https://acme.example"
}
```

`serviceEndpoint` is a URL or an object, as your type defines. The agent refuses a type it maintains itself.

### 3. List and remove

```http
GET $AGENT/v5/services/$VS_ID/settings/entries
Authorization: Bearer $TOKEN
```

```http
DELETE $AGENT/v5/services/$VS_ID/settings/entries/$ENTRY_ID
Authorization: Bearer $TOKEN
```

## Verify

```bash
curl -s https://agent.example.com/.well-known/did.json
```

Your entry is in the document. The agent sends a resolver trigger after each change.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `invalid-content` | The type is one the agent maintains | Use your own type |
| `not-allowed` | Your session cannot configure | Sign in as a member or a delegate with `RegisterVerifiableService` |

## Next

- [Find ecosystems](./40-find-ecosystems.md)
