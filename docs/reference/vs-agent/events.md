---
title: "Events"
description: "Event types, webhook delivery and reading of VS Agent v5."
sidebar_position: 4
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Events

:::info Draft
This page follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

An event says what changed. Read the object it names for its content. The [application events](#application-events) are the exception: they carry their content in `data`.

## Read and receive

- `GET {base}/v5/events?after=&limit=` on the administration interface, and `GET /v5/tenants/{tenantId}/events` on the application interface. A call without `after` returns the position to start from. `reset` is `true` when `after` is no longer kept.
- Server-Sent Events on the same path when the descriptor announces `eventStream`.
- A webhook, set in the notification settings: `POST` with the event as JSON and a `Verana-Signature` header (HMAC-SHA256 of the body with the secret, hexadecimal). Non-`2xx` answers are retried with a growing delay for 24 hours. Deduplicate by `position`.

Fields: `position`, `at`, `vsId`, `type`, `target` (`kind`, `id`), `version`.

## Event types

`flow.created`, `flow.changed`, `flow.ended`, `task.opened`, `task.closed`, `credential.received`, `credential.state`, `credential.expiring`, `credential.issued`, `credential.revoked`, `credential.published`, `presentation.made`, `presentation.received`, `settings.changed`, `service.condition`, `service.identifier`, `service.key`, `service.account`, `service.import`.

## Application events

Only on the application interface.

| `type` | When |
|---|---|
| `channel.opened`, `channel.state` | A channel appears or changes |
| `invitation.accepted` | A peer accepts an invitation |
| `didcomm.basic-messages.message-received` | A basic message arrives |
| `didcomm.receipts.message-receipts-received` | Receipts arrive |
| `didcomm.reactions.message-reactions-received` | Reactions arrive |
| `didcomm.user-profile.profile-received`, `didcomm.user-profile.request-profile-received` | Profile messages |
| `didcomm.media-sharing.share-media-received`, `didcomm.media-sharing.request-media-received` | Media messages |
| `didcomm.calls.call-offer-received`, `didcomm.calls.call-accept-received`, `didcomm.calls.call-reject-received`, `didcomm.calls.call-end-received` | Calls |
| `didcomm.action-menu.menu-request-received`, `didcomm.action-menu.perform-received` | Action menu |
| `didcomm.question-answer.answer-received` | An answer arrives |
| `didcomm.mrtd.mrz-data-received`, `didcomm.mrtd.emrtd-data-received`, `didcomm.mrtd.problem-report-received` | Travel documents |
| `didcomm.discover-features.disclose-received` | A disclosure of features |

## Facts of tenant management

The software that manages tenants reads facts, not events: `GET /v5/facts`. Types: `tenant.prepared`, `tenant.failed`, `tenant.active`, `tenant.exported`, `tenant.imported`, `tenant.closed`, `tenant.next-identifier`, `tenant.identifier-discarded`, `tenant.rotated`, `tenant.vs-account`, `tenant.identifier-lost`, `tenant.identifier-restored`, `installation.health`, `installation.accepting`.
