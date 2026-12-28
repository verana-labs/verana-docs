---
title: Run the indexer
description: "PostgreSQL, Redis, configuration, initial sync, the trust resolution module, the Helm chart."
sidebar_position: 20
persona: operator
surface: docker, helm
verified_on: pending (testnet v4)
---

# Run the indexer

The indexer replays the chain, resolves DIDs, evaluates trust and serves the REST and WebSocket API, the resolve endpoint and TRQP. Anyone who wants to depend on nobody runs one against their own node. It is a set of Node services on the Moleculer framework, with PostgreSQL for data and Redis for queues, cache and the service bus.

## Prerequisites

- A Verana node's RPC and REST endpoints, yours or the public ones, with the transaction indexer enabled.
- PostgreSQL with room for the chain's history, and Redis. The chart runs PostgreSQL 14 and Redis beside the indexer by default, or connects to your own.
- Docker, or Kubernetes with the chart from the [verana-indexer repository](https://github.com/verana-labs/verana-indexer/tree/v3.2.0/charts).

## Configuration

| Variable | Meaning |
|---|---|
| `CHAIN_ID`, `RPC_ENDPOINT`, `LCD_ENDPOINT` | The network and the node to replay. `LCD_ENDPOINT` is the node's REST API |
| `POSTGRES_HOST`, `POSTGRES_PORT`, `POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_DB` | The database |
| `TRANSPORTER`, `CACHER`, `QUEUE_JOB_REDIS` | Redis URLs for the service bus, the cache and the job queues |
| `ECS_ECOSYSTEM_DIDS` | Comma-separated DIDs of the ecosystems allowed to define an Essential Credential Schema. Empty means any ecosystem qualifies, so set it when other people rely on the `trusted` answer |
| `DB_STORAGE_MAX_MB` | The indexer stops crawling when the database passes this size (default `20480`) |
| `LOGLEVEL` | Verbosity |

The image ships with defaults that point at the public testnet and at a local database and Redis. Override them for your deployment. The repository's [`.env.example`](https://github.com/verana-labs/verana-indexer/blob/v3.2.0/.env.example) lists the tuning variables (pool sizes, timeouts, retry policy).

The indexer empties its Redis database on a fresh start and on reindex. Give it a Redis database that no other application uses.

## Run

With Docker, put the variables above in a `.env` file:

```bash
docker run -d --name verana-indexer --env-file .env -p 3001:3001 veranalabs/verana-indexer:v3.2.0
```

With Helm, start from the values file in [verana-deploy-examples](https://github.com/verana-labs/verana-deploy-examples/tree/main/indexer/helm). In it, set `ECS_ECOSYSTEM_DIDS` to the ECS ecosystem DID of your network, from [Environments and endpoints](./environments/10-environments.md). The value in the file is not a DID of the current networks, and with it the indexer accepts no essential credential:

```bash
kubectl create namespace verana
kubectl -n verana create secret generic indexer-db --from-literal=password="$(openssl rand -base64 24)"
helm upgrade --install idx oci://registry-1.docker.io/veranalabs/verana-indexer-chart \
  --version v3.2.0 --namespace verana -f values.yaml
```

Chart options you are likely to need:

| Value | Use |
|---|---|
| `extraEnv` | `CHAIN_ID`, `RPC_ENDPOINT`, `LCD_ENDPOINT`, `ECS_ECOSYSTEM_DIDS`. The chart has no values of its own for these |
| `database.enabled`, `redis.enabled` | Set to `false` to use an external PostgreSQL or Redis, with its `host`, `port` and password settings. TLS connections to them are not supported |
| `ingress.type` | `ingress` (default) for ingress-nginx, `gateway` for a Gateway API `HTTPRoute` (then set `ingress.gateway.name`) |
| `reindex.enabled` | Set to `true` for one upgrade to replay all stored blocks again, then back to `false` |

The first start migrates the database and replays the chain from block 1. On a chain with history this takes hours. The API serves what is indexed so far.

## Verify

```bash
curl -s http://localhost:3001/v4/indexer/status | jq
curl -s http://localhost:3001/v4/indexer/block-height | jq
curl -s -X POST http://localhost:3001/v4/verifiable-trust/resolve -H 'content-type: application/json' -d '{"did":"<a known trusted DID>"}' | jq .trusted
```

`status` reports `is_running` and `is_crawling`, and answers HTTP 503 when the indexer has stopped. `block-height` gives the last indexed block: compare it with your node's height.

## Operations

- Monitor the gap between the indexer's height and the chain's. Downstream components see stale data when it grows.
- Back up PostgreSQL: recomputing is slow.
- Run it next to your own node to avoid trusting a third-party RPC.

## Next

- [Run the graph and search](./21-graph-and-search.md).
- Reference: [Indexer API](../../reference/indexer-api/index.md). Specification: Indexer v4.
