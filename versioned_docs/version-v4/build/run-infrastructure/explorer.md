---
title: Run the Ping.pub explorer
description: Browse blocks, transactions, validators and proposals on the public Verana explorer, or run your own copy and point it at any Verana node.
sidebar_position: 24
persona: operator
surface: cli
verified_on: pending
---

# Run the Ping.pub explorer

[Ping.pub](https://github.com/ping-pub/explorer) is a block explorer and web wallet for Cosmos SDK chains. It is a static web app that reads a node's REST API from your browser, with no database. Verana maintains a configured copy in [verana-labs/pingpub-explorer](https://github.com/verana-labs/pingpub-explorer).

The public instances are:

- [explorer.testnet.verana.network](https://explorer.testnet.verana.network)
- [explorer.devnet.verana.network](https://explorer.devnet.verana.network)

It shows the chain: dashboard, blocks, transactions, accounts, staking and validator uptime, governance proposals, supply and parameters. It has no pages for corporations, ecosystems, schemas or participants. For those, use the [Frontend](./frontend.md) or the [indexer](./20-indexer.md).

## Goal

The explorer runs on your computer and shows a Verana network.

## Prerequisites

- Docker.
- Git, if you want to change the networks.

## Steps

### 1. Run the released image

Release `v0.1.1` is published as `veranalabs/pingpub-explorer` on Docker Hub. The image is built for `linux/amd64` only, so name the platform on an ARM computer:

```bash
docker run --rm --platform linux/amd64 -p 8088:80 veranalabs/pingpub-explorer:v0.1.1
```

### 2. Choose the network with the host name

The app picks its network from the host name in your address bar:

| Open | What loads |
|---|---|
| `http://testnet.localhost:8088` | The files in `chains/testnet`: Verana Testnet |
| `http://localhost:8088` | The files in `chains/mainnet`: today this holds Verana Devnet |

A host name that contains `testnet` loads the testnet directory. Every other host name loads the mainnet directory. Keep this in mind when you choose a DNS name for your own instance.

### 3. Point it at another network

The chain files are built into the app, so you edit them and build your own image.

```bash
git clone --branch v0.1.1 https://github.com/verana-labs/pingpub-explorer
cd pingpub-explorer
```

A chain file is one JSON file in `chains/testnet` or `chains/mainnet`. This is the testnet file with a single endpoint of each kind:

```json
{
  "chain_name": "Verana Testnet",
  "chain_id": "vna-testnet-1",
  "status": "live",
  "api": [{ "provider": "verana", "address": "https://api.testnet.verana.network" }],
  "rpc": [{ "provider": "verana", "address": "https://rpc.testnet.verana.network" }],
  "sdk_version": "0.50.13",
  "coin_type": "118",
  "min_tx_fee": "8000",
  "assets": [{ "base": "uvna", "symbol": "VNA", "exponent": "6", "logo": "/logos/verana.png" }],
  "addr_prefix": "verana",
  "theme_color": "#161723",
  "logo": "/logos/verana.png"
}
```

Change `chain_name`, `chain_id`, `api` and `rpc` to your network. To use your own node, enable its REST API and allow requests from the browser. In `app.toml`:

```toml
[api]
enable = true
enabled-unsafe-cors = true
```

Restart the node. The REST API then listens on port 1317. A page served over HTTPS can only call HTTPS endpoints, so put a public node behind a TLS proxy.

### 4. Build and run your image

```bash
docker build -t verana-explorer .
docker run --rm -p 8088:80 verana-explorer
```

The repository also has a Helm chart in `charts/` for Kubernetes. Its `chainConfig` value has no effect on this release, because the chain files are built into the image.

## Verify

Open the address from step 2. The dashboard shows the chain id and a height that increases. Compare it with your node:

```bash
curl -s https://rpc.testnet.verana.network/status | jq -r .result.sync_info.latest_block_height
```

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `no matching manifest for linux/arm64` | The released image is `linux/amd64` only | Add `--platform linux/amd64` |
| You see devnet instead of testnet | The host name does not contain `testnet` | Open `http://testnet.localhost:8088` |
| The pages stay empty | The browser cannot reach the REST API, or the API refuses the request (CORS) | Open the `api` address in the browser, then check `enabled-unsafe-cors` |
| Your chain file change does not show | The files are read at build time | Build the image again |

## Next

- [Governance proposals and upgrades](./governance/10-proposals.md).
- [Join the testnet](./run-a-node/50-join-testnet.md) to run the node behind your explorer.
