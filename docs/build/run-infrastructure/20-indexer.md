---
title: Run the indexer
description: "Requirements, configuration, storage, initial sync and trust whitelist of the v5 indexer."
sidebar_position: 20
persona: operator
surface: docker, helm
verified_on: pending
---

# Run the indexer

The indexer reads a Verana chain from its genesis, keeps its state and history in PostgreSQL, resolves DIDs, evaluates trust and serves the [indexer API](../../reference/indexer/index.md). Run your own to depend on nobody else's.

:::info Unreleased
The v5 indexer is not released. The names and settings below come from the implementation under review and can change. No public v5 network exists yet.
:::

It runs two services: the **applier**, which reads blocks from the node and applies them, and the **api**, which serves REST and WebSocket. Both use PostgreSQL and Redis.

## Goal

An indexer that has synced a v5 chain and answers the API.

## Prerequisites

- A node that holds every block and its results from the genesis height: `min-retain-blocks = 0` in `app.toml` and `discard_abci_responses = false` in the `[storage]` section of `config.toml`. A node started from state sync cannot serve a sync from genesis.
- For values the indexer reads from the node at past blocks, an archive node (`pruning = "nothing"`) with its REST API.
- PostgreSQL and Redis.
- Node 22 or newer and pnpm 10 to build from source, or Docker, or Kubernetes with the chart in `charts/` of the [verana-indexer repository](https://github.com/verana-labs/verana-indexer).

## Steps

### 1. Configure

The indexer is configured by environment variables. `.env.example` lists them all with their defaults.

| Variable | Meaning | Default |
|---|---|---|
| `CHAIN_RPC` | CometBFT RPC of the node (`RPC_ENDPOINT` if unset) | the v4 testnet RPC in `.env.example`, so always set it |
| `NODE_REST_URL` | REST of the node, for fields read from the node | none; those fields are left out |
| `PREVIOUS_CHAIN_RPC` | RPC of the chain before an exported genesis | none |
| `GENESIS_FILE` | Genesis file read instead of the node's genesis | none |
| `VPR_ID` | `vpr_id` when the genesis carries none | chain id of the first segment |
| `ECS_WHITELIST` | The ecosystems trusted for essential credentials (see below) | empty |
| `BLOCK_INTERVAL_MS` | Expected block interval, announced to clients | `6000` |
| `PORT` | HTTP and WebSocket port | `3001` |
| `POSTGRES_HOST`, `POSTGRES_PORT`, `POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_DB` | Database | set your own |
| `TRANSPORTER`, `CACHER` | Redis URLs of the service bus and the cache | `redis://127.0.0.1:6379` in `.env.example` |
| `NAMESPACE` | Give each indexer on a shared Redis its own | `verana-indexer` in `.env.example` |
| `LOGLEVEL` | Log level | `info` |
| `CORS_ENABLED`, `CORS_ORIGINS` | CORS of the API | `true`, `*` |

### 2. Set the trust whitelist

`ECS_WHITELIST` holds the ecosystems whose essential credential schemas this indexer trusts, comma or space separated, each as `ID@TIME`: the `Ecosystem` id in the indexed network and the time you listed it.

```bash
ECS_WHITELIST="1@2027-01-15T09:30:00Z"
```

An entry with no valid time, or whose ecosystem does not exist at that time, is void. An id that is not a number stops the start. A change takes effect from the next block. With an empty list, no essential credential is trusted.

### 3. Run it

```bash
git clone https://github.com/verana-labs/verana-indexer.git
cd verana-indexer
git fetch origin pull/494/head:v5 && git checkout v5    # v5 is not merged yet
pnpm i
cp .env.example .env    # set CHAIN_RPC, NODE_REST_URL and the database
pnpm run build && pnpm run migrate && pnpm start
```

For a local stack, `docker/docker-compose-full.yml` runs the image with PostgreSQL and Redis:

```bash
docker build -f docker/Dockerfile -t verana-indexer:dev .
CHAIN_RPC=<node rpc> NODE_REST_URL=<node rest> \
  docker compose -f docker/docker-compose-full.yml --env-file docker/docker.env up -d
```

The compose file passes only some settings to the container, and `ECS_WHITELIST` is not one of them: add it to the `environment` of the `indexer` service. Change the database credentials of `docker/docker.env` before you use it anywhere else. On Kubernetes, set `chain.rpc` and `chain.restUrl` in the chart values; without `chain.rpc` the indexer follows the default above. Pass `ECS_WHITELIST` through the `extraEnv` value of the chart.

### 4. Wait for the first sync

The first start runs the database migrations and applies the chain from genesis. A long chain takes time. The API serves what is indexed so far.

## Verify

```bash
curl -s http://localhost:3001/v5/indexer/status
curl -s http://localhost:3001/v5/indexer/block-height
curl -s http://localhost:3001/v5/indexer/version
```

The block height follows the chain.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| Sync stops at the genesis height | The node does not hold the old blocks | Use a node with the settings above |
| Status shows `is_crawling` false with `stopped_reason` `fail-stop` | The chain emitted an event this release does not know | Upgrade the indexer |
| Fields are missing from responses | `NODE_REST_URL` is unset | Set it |
| DIDs on private addresses are not fetched | By design | For a local test network only, set `RESOLVER_ALLOW_PRIVATE=true` |

## Operations

- Watch the gap between the indexer's height and the chain's. Clients see old data when it grows.
- Back up PostgreSQL. Indexing again from genesis takes long.
- Run the indexer next to your node.

## Next

- [Run the graph and search](./21-graph-and-search.md).
- Reference: [Indexer API](../../reference/indexer/index.md).
