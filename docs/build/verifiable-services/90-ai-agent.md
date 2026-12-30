---
title: "Run an AI agent as a verifiable service"
description: "Give an AI agent an identity, a Service credential and checked conversations."
sidebar_position: 90
persona: ai-developer
surface: admin-api
verified_on: pending
---

# Run an AI agent as a verifiable service

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

An AI agent that talks to people or systems can run as a verifiable service. Its users can check who runs it before they share anything. See [verifiable AI agents](../../understand/identity/verifiable-ai-agents.md).

## Goal

Your AI application answers through the agent, with verified peers.

## Prerequisites

- A [trusted service](./23-check-trusted.md).
- `APP_LISTEN` set, and an [application key](./101-admin-access.md) for the application.

## Steps

### 1. Describe the agent in its Service credential

Set `type`, `name` and `description` as [essential credentials](./20-essential-credentials.md) shows.

### 2. Let users start a conversation

Create a reusable invitation and put it on your site:

```http
POST $APP/v5/tenants/default/invitations
Authorization: Bearer $APP_KEY

{ "reusable": true, "goal": "Talk to the Acme assistant" }
```

### 3. Receive and answer messages

Read the events, or [receive them on a webhook](./100-events.md). A basic message arrives as `didcomm.basic-messages.message-received`. Answer with:

```http
POST $APP/v5/tenants/default/didcomm/basic-messages
Authorization: Bearer $APP_KEY

{ "channelId": "c_01J8", "content": "Hello. How can I help?" }
```

### 4. Ask for proof when it matters

Before a sensitive action, request a presentation on the same channel. Send [the request](./70-verify.md) to the application interface, `POST $APP/v5/tenants/default/flows/presentations/requests`, with your application key and `"peer": { "channelId": "c_01J8" }`. The administration interface takes an identifier as `peer`, not a channel.

### 5. Keep the model out of the key path

The application holds an application key. It never holds the keys of the service. It cannot change sign-in settings. It acts on tasks bound to no registry message type only.

## Verify

A user agent connects, its channel is `VERIFIED`, and your reply arrives.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| Messages are dropped | The peer is not verified | Check the channel |
| `unauthenticated` | Wrong or missing key | Use a key of this tenant |

## Next

- [Events and webhook](./100-events.md)
