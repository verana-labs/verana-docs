---
title: "Request presentations"
description: "Ask a service, a user agent or a wallet to present credentials."
sidebar_position: 70
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Request presentations

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

## Goal

You receive presentations that the agent has checked and recorded.

## Prerequisites

- A verifier [accreditation](./40-find-ecosystems.md) or an open verifier mode.
- A VS account with `RecordCredentialPresentation` when a record is needed.

## Steps

### 1. Ask a service over the trusted channel

```http
POST $AGENT/v5/flows/presentations/requests
Authorization: Bearer $TOKEN

{
  "vsId": "812",
  "peer": "did:webvh:QmU8exampleScid:agent.acme.example",
  "requests": [
    { "schemaId": "vpr:verana:vna-testnet:cs:17", "anchored": false }
  ],
  "purpose": "Check the supplier before the first order"
}
```

You cannot request a `PUBLIC` schema: read it in the DID Document of the holder. `anchored` must be `true` for a schema with a presentation validity period, and `false` for a User Agent schema. `claims` limits disclosure where the format allows. A W3C credential is presented whole.

### 2. Ask a user agent with an invitation

Through the application interface, the agent can create the invitation for you:

```http
POST $APP/v5/tenants/default/flows/presentations/requests
Authorization: Bearer $APP_KEY

{
  "vsId": "812",
  "peer": { "invitation": { "goalCode": "verify" } },
  "requests": [
    { "schemaId": "vpr:verana:vna-testnet:cs:30", "anchored": false, "claims": ["givenName"] }
  ]
}
```

### 3. Ask an OpenID4VP wallet

[Switch OpenID4VC on](./61-issue-openid4vc-anoncreds.md) first, then use `"peer": { "wallet": {} }`. The agent sends a signed request with a DCQL query. Show `link.url` of the flow.

### 4. Set how long requests stay open

`requestValidity` of the [policy](./60-issue.md) sets it. The default is `604800s`.

## Verify

```http
GET $AGENT/v5/services/$VS_ID/presentations/received?schemaId=vpr:verana:vna-testnet:cs:17
Authorization: Bearer $TOKEN
```

Then [read the result](./72-trust-decision.md).

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| Flow `DECLINED`, or a result `NO_ANSWER` for a schema | The holder declined, has nothing, or you may not request | The holder gives the same answer for all three |
| `invalid-content` | A claim or a mode is not allowed | Check the schema |
| Flow `BLOCKED` | See [blocked flows](./102-tasks-and-blocked-flows.md) | Clear the reason |

## Next

- [Decide on trust](./72-trust-decision.md)
