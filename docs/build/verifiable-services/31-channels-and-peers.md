---
title: "Trusted channels and peers"
description: "How your service opens channels, verifies peers, and invites them."
sidebar_position: 31
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Trusted channels and peers

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

A trusted channel is an encrypted connection between your service and a peer. Before your agent serves a peer, it verifies who the peer is. Think of a reception desk that checks a badge before it starts the conversation.

## Goal

You know what the agent does with peers, and your application can invite them.

## Prerequisites

- A [trusted service](./23-check-trusted.md).
- For invitations and channel lists: the application listener (`APP_LISTEN`) and an [application key](./101-admin-access.md).

## Steps

### 1. Let the agent verify

The agent opens a channel by resolving the identifier of the peer, and accepts a channel a peer opens on its `DIDCommMessaging` endpoint. It keeps one channel per peer and reuses it. A channel is `ESTABLISHED`, `NOT_CONNECTED` or `TERMINATED`.

The agent sends application messages only on an `ESTABLISHED` channel whose peer is `VERIFIED`.

### 2. Invite a peer

`$APP` is the address of the application listener. With single tenant, the tenant is `default`.

```http
POST $APP/v5/tenants/default/invitations
Authorization: Bearer $APP_KEY

{
  "reusable": false,
  "goal": "Verify your supplier credential",
  "goalCode": "verify"
}
```

Put `invitation` or `shortUrl` of the answer in a link or a QR code. A single-use invitation is accepted once.

### 3. Follow the channels

```http
GET $APP/v5/tenants/default/channels?state=ESTABLISHED&kind=USER_AGENT
Authorization: Bearer $APP_KEY
```

Each channel carries `verification.result`: `PENDING`, `VERIFIED` or `FAILED`.

### 4. Send a message

```http
POST $APP/v5/tenants/default/didcomm/basic-messages
Authorization: Bearer $APP_KEY

{
  "channelId": "c_01J8",
  "content": "Your credential is ready."
}
```

Basic messages and feature discovery are always served. Other message types are optional modules. List what your installation serves with `GET $APP/v5/tenants/default/didcomm/protocols`.

### 5. End a channel

```http
POST $APP/v5/tenants/default/channels/c_01J8/terminate
Authorization: Bearer $APP_KEY
```

The agent then rejects every message of that peer on this channel.

## Verify

The channel of your peer is `ESTABLISHED` and its verification is `VERIFIED`.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `state-conflict` on a send | The channel is not established or the peer is not verified | Read the channel |
| A peer fails verification | It is not a [trusted service or agent](../../understand/identity/connection-flows.md) | Ask the peer to fix its credentials |
| `not-found` on a module | The installation does not serve it | List the protocols |

## Next

- [Service endpoints](./32-endpoints.md)
