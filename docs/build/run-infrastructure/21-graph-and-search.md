---
title: Run the graph and search
description: "The trust graph service against an indexer, and the search UI in front of it."
sidebar_position: 21
persona: operator
surface: docker, helm
verified_on: pending (testnet v4)
---

# Run the graph and search

The graph is a read-only discovery index over an indexer: on first start it snapshots every indexed DID, then follows the indexer's change stream; restarts resume from the last applied block. The search UI is a thin web client over the graph and the indexer's resolve endpoint.

## The graph

| Variable | Meaning |
|---|---|
| `DATABASE_URL` | PostgreSQL connection string (required) |
| `INDEXER_BASE_URL` | The indexer to follow, without `/v4` (required). The WebSocket URL is derived from it |
| `PORT` | HTTP and WebSocket port (default `3100`) |
| `FETCH_VP_BODIES` | Fetch linked presentations for the credential claims in search results (default `true`) |
| `FETCH_GF_DOC_BODIES` | Fetch governance documents for full-text search (default `false`) |
| `TRUST_REFRESH_INTERVAL_MS` | Resolve DIDs again when their trust evaluation has expired, even on a quiet chain. The default `0` turns it off; the Helm chart sets `300000` |

With Docker:

```bash
docker run -d --name verana-graph --env-file .env -p 3100:3100 veranalabs/verana-graph:v1.0.0
```

The service runs its database migrations when it starts. With Helm, create the database password secret, then install the chart:

```bash
kubectl create namespace verana
kubectl -n verana create secret generic graph-db --from-literal=password="$(openssl rand -base64 24)"
helm upgrade --install graph oci://registry-1.docker.io/veranalabs/verana-graph-chart \
  --version v1.0.0 --namespace verana -f values-graph.yaml
```

Start from `values-graph.yaml` in [verana-deploy-examples](https://github.com/verana-labs/verana-deploy-examples/tree/main/graph/helm). The chart runs its own PostgreSQL unless you set `database.enabled: false`.

Verify with the health check, then a search. `lastAppliedBlock` in the health answer should follow the indexer's height.

```bash
curl -s http://localhost:3100/health
curl -s -X POST http://localhost:3100/v4/graph/search -H 'content-type: application/json' -d '{"surface":"Ecosystem","limit":3}' | jq
```

## The search UI

```bash
docker run -d -p 3000:3000 \
  -e GRAPH_BASE_URL=https://graph.testnet.verana.network \
  -e RESOLVER_BASE_URL=https://idx.testnet.verana.network \
  -e NETWORK_LABEL=Testnet \
  veranalabs/verana-search:v0.4.0
```

Set all three variables: without them the image points at devnet. Check it with `curl -s http://localhost:3000/api/health`.

The Helm chart is `oci://registry-1.docker.io/veranalabs/verana-search-chart`, version `v0.4.0`; `values-search.yaml` is in the same [verana-deploy-examples](https://github.com/verana-labs/verana-deploy-examples/tree/main/graph/helm) folder. The source is [verana-search](https://github.com/verana-labs/verana-search).

## Next

- [Run the frontend](./frontend.md).
- Reference: [Graph API](../../reference/graph-api/index.md). Specification: Graph v4.
