---
title: "Events and webhook"
description: "Follow changes of your service and receive them on a webhook."
sidebar_position: 100
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Events and webhook

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

## Goal

Your application learns about new tasks, flows and messages without polling every object.

## Prerequisites

- An [admin session](./101-admin-access.md), or an application key.

## Steps

### 1. Set a webhook

```http
PUT $AGENT/v5/services/$VS_ID/settings/notifications
Authorization: Bearer $TOKEN

{
  "webhook": {
    "url": "https://app.example.com/hooks/verana",
    "secret": "use-a-random-secret-of-32-characters-or-more"
  },
  "events": ["task.opened", "flow.ended", "credential.expiring"],
  "expiryWarning": "2592000s"
}
```

On the administration interface, only a member of the group, or a delegate that may register verifiable services, sets notifications. The application sets them only when the administration interface is closed. Each event type is listed in the [event reference](../../reference/vs-agent/events.md).

### 2. Check each delivery

The agent sends a `POST` with the event as JSON and a `Verana-Signature` header: the HMAC-SHA256 of the body with your secret, in hexadecimal. Compute it yourself and compare.

```bash
printf '%s' "$BODY" | openssl dgst -sha256 -hmac "$SECRET" | awk '{print $NF}'
```

Answer `2xx`. The agent retries other answers with a growing delay for 24 hours. Drop a repeat by its `position`.

### 3. Or read the list

The application reads its events from the application interface, which also returns message events:

```http
GET $APP/v5/tenants/default/events?after=9002&limit=100
Authorization: Bearer $APP_KEY
```

Store `position` of the answer and give it as `after` next time. A call without `after` returns no event, only the position to start from. When `reset` is `true`, your position is too old: read the objects again.

A person reads `GET $AGENT/v5/events`. When the descriptor announces `eventStream`, the same path with `Accept: text/event-stream` stays open.

### 4. Read the object

An event is a notice. Read the object it names. Message events of the application carry their content in `data`.

## Verify

Cancel a test flow and see its `flow.ended` event.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| No delivery | The type is not in `events` | Add it |
| The `url` is refused | It resolves to a private address | Use a public host |
| Missing old events | Events are kept for `EVENT_RETENTION` | Read more often |

## Next

- [Sign-in and keys](./101-admin-access.md)
