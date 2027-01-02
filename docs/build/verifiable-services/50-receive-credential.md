---
title: "Receive and publish credentials"
description: "Request a credential, accept an offer and choose what the agent publishes."
sidebar_position: 50
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Receive and publish credentials

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

## Goal

Your service holds a credential, and presents it the way its schema declares.

## Prerequisites

- An [admin session](./101-admin-access.md).
- The identifier of the issuer and the schema id.

## Steps

### 1. Request

```http
POST $AGENT/v5/flows/issuances/requests
Authorization: Bearer $TOKEN

{
  "vsId": "812",
  "issuer": "did:webvh:QmEexampleScid:ecosystem.example",
  "schemaId": "vpr:verana:vna-testnet:cs:17",
  "reference": "supplier-credential-2026"
}
```

Add `claims`, `documentIds` or `credentialIds` when the issuer asks for them. `credentialIds` attaches credentials you hold as proofs. Give a `reference` so that sending the call again does not start a second flow.

### 2. Accept the offer

The agent opens `ISSUANCE_OFFER` unless your policy accepts this issuer and schema by itself.

```http
POST $AGENT/v5/tasks/$TASK_ID/actions
Authorization: Bearer $TOKEN

{
  "action": "accept",
  "version": "1"
}
```

To accept without a task, set the policy. Only a member of the group, or a delegate that may register verifiable services, can set it:

```http
PUT $AGENT/v5/services/$VS_ID/settings/policy
Authorization: Bearer $TOKEN

{
  "acceptOffersFrom": [
    {
      "issuer": "did:webvh:QmEexampleScid:ecosystem.example",
      "schemaIds": ["vpr:verana:vna-testnet:cs:17"]
    }
  ]
}
```

A `PUT` replaces the whole policy. A member you leave out takes its default.

### 3. Let the agent publish

The presentation mode of the schema decides what happens.

| Mode | What the agent does |
|---|---|
| `PUBLIC` | Publishes it in the DID Document once it is valid |
| `ON_REQUEST` | Answers a permitted verifier by itself |
| `ON_APPROVAL` | Opens a `PRESENTATION_APPROVAL` task for each request |

The agent keeps a replacement unpublished until it is valid, then replaces the old one in one step.

## Verify

```http
GET $AGENT/v5/services/$VS_ID/credentials?schemaId=vpr:verana:vna-testnet:cs:17
Authorization: Bearer $TOKEN
```

`state` is `VALID`. `presentation` says `PUBLISHED`, `ON_REQUEST`, `ON_APPROVAL`, `PENDING_REPLACEMENT` or `PENDING_VALIDITY`.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| Flow `DECLINED` | The offer expired or was declined | Request again |
| Flow `FAILED` | The credential failed the checks at reception | Read the timeline, contact the issuer |
| `state` is `ISSUER_NOT_RESOLVED` | The issuer does not resolve as a verifiable service | Ask the issuer to fix its entries |
| `invalid-content` on the request | You asked for a `PUBLIC` schema credential as a proof | The issuer reads it in your DID Document |

## Next

- [Issue credentials](./60-issue.md)
