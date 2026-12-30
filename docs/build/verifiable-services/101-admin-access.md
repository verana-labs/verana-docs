---
title: "Sign-in and application keys"
description: "Sign in to the administration interface and give your application a key."
sidebar_position: 101
persona: operator
surface: admin-api
verified_on: pending
---

# Sign-in and application keys

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

People sign in to the administration interface with a wallet of your corporation, or with your identity provider. Applications use a key.

## Goal

You hold a session token, and your application has its own key.

## Prerequisites

- An account that is a member of the group of your corporation, or a delegate of it.

## Steps

### 1. Read the descriptor

```http
GET $AGENT/v5/descriptor
```

It tells the `audience`, and which ways of signing in are on. `$AGENT` is the `VsAgentAdminAPI` entry of the DID Document.

### 2. Ask for a challenge

```http
POST $AGENT/v5/auth/challenge

{
  "account": "verana1...",
  "corporationId": "42"
}
```

The answer carries `nonce`, `expiresAt` and `audience`.

### 3. Sign and get a token

Sign the string `vs-agent-auth:<audience>:<corporationId>:<nonce>` with your wallet, in the form of [off-chain signing of the hosting provider interface](../hosting-providers/20-provider-interface.md#sign-in).

```http
POST $AGENT/v5/auth/token

{
  "account": "verana1...",
  "pubKey": "...",
  "signature": "...",
  "nonce": "..."
}
```

Use the token as `Authorization: Bearer`. It lives at most 12 hours and cannot be renewed. It opens this one address only.

The agent admits a member of the group, or a delegate whose authorization is valid and accepts the governance framework of your corporation.

### 4. Add your identity provider, if you want

```http
PUT $AGENT/v5/services/$VS_ID/settings/sign-in
Authorization: Bearer $TOKEN

{
  "wallet": true,
  "identityProvider": {
    "issuer": "https://login.example.com",
    "audience": "vs-agent",
    "allowedOrigins": ["https://ops.example.com"]
  }
}
```

`requiredClaims`, not shown here, names the claims a token must carry. Without it, the agent accepts every valid token of this issuer and audience. A person signed in this way cannot configure the service, offer or revoke credentials, list the issued ones, abandon a flow, or act on tasks tied to a registry message. You cannot switch off the last way in.

### 5. Create an application key

```http
POST $AGENT/v5/services/$VS_ID/settings/application-keys
Authorization: Bearer $TOKEN

{ "label": "supplier-portal" }
```

The answer shows `key` once. A service holds at most two keys, so you can replace one without a gap. Delete an old key with `DELETE $AGENT/v5/services/$VS_ID/settings/application-keys/$KEY_ID`.

## Verify

```http
GET $AGENT/v5/auth/session
Authorization: Bearer $TOKEN
```

`access.configure` is `true` when you can change settings.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `not-admitted` | The account is no longer a member or usable delegate | Check the group and the authorization |
| `signature-invalid` | Wrong string, or the nonce was used | Ask a new challenge |
| `sign-in-off` | That way in is switched off | Use the other |
| `unavailable` | No indexer answers | The agent admits nobody until one does |

## Next

- [Tasks and blocked flows](./102-tasks-and-blocked-flows.md)
