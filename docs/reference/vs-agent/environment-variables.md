---
title: "Environment variables"
description: "The variables a VS Agent v5 installation reads at start."
sidebar_position: 1
persona: operator
surface: admin-api
verified_on: pending
---

# Environment variables

:::info Draft
This page follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

The agent fails to start, with a log line naming the variable, when a required variable is missing or invalid. Settings of one tenant are not variables: set them through the administration interface.

| Variable | Required | Content |
|---|---|---|
| `VPR_CHAIN_ID` | Yes | Chain id of the registry |
| `VPR_RPC_URL` | Yes | RPC endpoint of a node |
| `VPR_INDEXER_URLS` | Yes | One or several indexer base URLs, in order of preference |
| `VPR_ECS_WHITELIST` | Yes | Ecosystems trusted for the essential schemas: id and `listed` time each |
| `DID_METHOD` | No | `webvh` (default) or `web` |
| `DATA_INTEGRITY_CRYPTOSUITE` | No | `eddsa-jcs-2022` (default), `mldsa44-jcs-2024` or `mldsa65-jcs-2024` |
| `TENANCY` | No | `single` (default) or `multi` |
| `TENANT_DOMAIN` | With `multi` | Domain of tenants prepared with a `name` |
| `TENANT_LIMIT` | With `multi` | Number of tenants accepted. Can change without a release |
| `PUBLIC_URL` | With `single` | `https` origin of the one tenant |
| `CORPORATION_ID` | With `single` | Corporation of the one tenant |
| `IDENTIFIER_ORIGINS` | No | `single` only: other origins holding an identifier, comma separated |
| `IMPORT_SOURCE` | No | `single` only: `https` URL of an archive to import |
| `EXPORT_DESTINATION` | No | `single` only: `https` URL for one `PUT`. The agent writes the archive of the tenant there one time, at the first start that names the URL |
| `ADMIN_BASE_PATH` | No | Path of the administration interface. Default `/` |
| `ADMIN_INTERFACE` | No | `open` (default) or `closed` (`single` only, needs `APP_LISTEN`) |
| `TENANCY_LISTEN` | With `multi` | Internal listener of tenant management |
| `APP_LISTEN` | No | Internal listener of the application interface. Unset: off |
| `KEY_VAULT_URL` | With `multi` | Vault that holds or encrypts every key |
| `KEY_ENCRYPTION_KEY` | With `single`, without a vault | Key that encrypts the key store. Never logged |
| `DOCUMENT_MAX_SIZE` | No | Bytes per flow document. Default 10 MiB |
| `DOCUMENT_MEDIA_TYPES` | No | Accepted media types. Default PDF, PNG, JPEG |
| `EVENT_RETENTION` | No | Retention of events, facts and acts. Default `2592000s`, minimum `604800s` |
| `ALLOW_PRIVATE_URLS` | No | `single` only: `true` allows private addresses. Default `false` |
| `MRTD_MASTER_LIST_CSCA_LOCATION` | No | CSCA master list for travel documents: path or `https` URL |
| `METRICS_LISTEN` | No | Listener of metrics. Unset: none |
| `LOG_LEVEL` | No | `error`, `warn`, `info` (default), `debug` |

No key or account phrase is given through a variable or a file, except `KEY_ENCRYPTION_KEY` with `TENANCY=single`.
