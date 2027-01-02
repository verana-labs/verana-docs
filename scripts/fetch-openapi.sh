#!/usr/bin/env bash
# Pull the OpenAPI documents the Reference section is generated from.
# v4: the release tag of each component repository.
# v5: the commit of each draft specification in verana-spec.
set -euo pipefail
cd "$(dirname "$0")/.."

# Raise a pin when a new release or draft is documented.
INDEXER_TAG=v3.2.0
NODE_TAG=v0.10.8
GRAPH_TAG=v1.0.0
VS_AGENT_TAG=v2.1.0
VS_AGENT_V5_COMMIT=ebb22f46e8c1f162e2a4b46a6c6cd8baf8ab55cb
HOSTING_PROVIDER_V5_COMMIT=0c907bf5f67b0b6dd153f8a8a8b25a787f8486dc

base=https://raw.githubusercontent.com/verana-labs
mkdir -p openapi/v5/vs-agent/schemas openapi/v5/hosting-provider/schemas

curl -sfL -o openapi/indexer.json        "$base/verana-indexer/$INDEXER_TAG/docs/api/openapi.json"
curl -sfL -o openapi/node.yml            "$base/verana-node/$NODE_TAG/docs/static/openapi.yml"
curl -sfL -o openapi/graph.json          "$base/verana-graph/$GRAPH_TAG/docs/api/openapi.json"
curl -sfL -o openapi/vs-agent-admin.json "$base/vs-agent/$VS_AGENT_TAG/docs/api/openapi.json"

for f in openapi.json schemas/admin.schema.json schemas/application.schema.json schemas/tenancy.schema.json; do
  curl -sfL -o "openapi/v5/vs-agent/$f" "$base/verana-spec/$VS_AGENT_V5_COMMIT/v5/vs-agent/$f"
done
for f in openapi.json schemas/api.schema.json; do
  curl -sfL -o "openapi/v5/hosting-provider/$f" "$base/verana-spec/$HOSTING_PROVIDER_V5_COMMIT/v5/hosting-provider/$f"
done
echo "fetched:"; find openapi -type f | sort
