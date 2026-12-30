#!/usr/bin/env bash
# Pull the OpenAPI documents the Reference section is generated from.
# Each source is the v4 release tag of its component repository.
set -euo pipefail
cd "$(dirname "$0")/.."

# Raise a pin when a new v4 release is documented.
INDEXER_TAG=v3.2.0
NODE_TAG=v0.10.8
GRAPH_TAG=v1.0.0
VS_AGENT_TAG=v2.1.0

base=https://raw.githubusercontent.com/verana-labs
mkdir -p openapi
curl -sfL -o openapi/indexer.json        "$base/verana-indexer/$INDEXER_TAG/docs/api/openapi.json"
curl -sfL -o openapi/node.yml            "$base/verana-node/$NODE_TAG/docs/static/openapi.yml"
curl -sfL -o openapi/graph.json          "$base/verana-graph/$GRAPH_TAG/docs/api/openapi.json"
curl -sfL -o openapi/vs-agent-admin.json "$base/vs-agent/$VS_AGENT_TAG/docs/api/openapi.json"
echo "fetched:"; ls -la openapi
