---
title: "Observe and back up"
description: "Monitor an installation and protect its data and keys."
sidebar_position: 103
persona: operator
surface: admin-api
verified_on: pending
---

# Observe and back up

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

## Goal

You notice problems early, and you can restore after a loss.

## Prerequisites

- A [deployed](./11-deploy.md) agent.

## Steps

### 1. Probe health

`GET /v5/health/live` and `GET /v5/health/ready` answer on each internal listener, without authentication. Use `live` to restart, `ready` to send traffic.

### 2. Collect metrics

Set `METRICS_LISTEN`. The counters per tenant cover flows, tasks, messages, transactions, blocked flows by reason, admission checks and indexer calls. The draft does not fix metric names or formats.

### 3. Read logs

One line per request, with tenant, call name, status and duration. No body, token or claim. Set the level with `LOG_LEVEL`. At start, look for lines about void ecosystem entries and indexers with another trusted list.

### 4. Back up

Back up the store and the key store together. A backup restores every tenant with its keys. The agent refuses to start when the two do not belong together. Protect `KEY_ENCRYPTION_KEY` apart from the backup: without it, the key store is useless.

### 5. Know the export

The export of a tenant is a ZIP archive with records and documents, and without keys. It moves a service to another installation. It is not a backup. With multi tenant, the export is a call of the [tenant management interface](./106-multi-tenant.md). With single tenant, set `EXPORT_DESTINATION` to an `https` URL and restart. The agent writes the archive there one time, and logs the outcome. When the service [moves](./105-rotate-identifier.md#move), set it after the rotation.

## Verify

Restore your backup to a separate environment and check that the agent starts and `ready` answers `200`.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `ready` answers `503` | A store, a key or the registry catch-up is not ready | Read the logs |
| Start fails after a restore | Store and key store do not match | Restore a matching pair |

## Next

- [Rotate the identifier](./105-rotate-identifier.md)
