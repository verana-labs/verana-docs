---
title: Run the frontend
description: "The container environment variables of the draft v5 frontend."
sidebar_position: 22
persona: operator
surface: docker
verified_on: pending
---

# Run the frontend

This guide lists what the draft v5 frontend needs when you run its container.

:::info Draft
This page follows the draft [Verana Frontend v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/verana-frontend/spec.md). No v5 frontend release exists yet, so there is no image, chart or command to run.
:::

The frontend is the web console of a corporation. It signs with the user's wallet, talks to the chain over RPC and reads from the [indexer](./20-indexer.md). One image serves any network, because all configuration is read when the container starts. The container refuses to start, naming the variable, when a required one is missing.

## Goal

You know the variables you will set for your network.

## Prerequisites

- A v5 network: its chain id, an RPC endpoint, an [indexer](./20-indexer.md) and a block explorer.

## Steps

### 1. Set the required variables

| Variable | Meaning |
|---|---|
| `NEXT_PUBLIC_VERANA_CHAIN_ID` | Chain id |
| `NEXT_PUBLIC_VERANA_CHAIN_NAME` | Chain name shown in the interface |
| `NEXT_PUBLIC_VERANA_RPC_ENDPOINT` | Chain RPC endpoint |
| `NEXT_PUBLIC_VERANA_INDEXER_BASE_URL` | Indexer base URL. REST paths are under `{base}/v5`, the WebSocket uses the same host |
| `NEXT_PUBLIC_VERANA_EXPLORER_URL` | Explorer base URL, for `{base}/tx/{hash}` and `{base}/account/{address}` |

### 2. Set the optional variables you need

| Variable | Default | Meaning |
|---|---|---|
| `NEXT_PUBLIC_VERANA_NETWORK_TYPE` | `testnet` | `mainnet`, `testnet` or `devnet`. Anything but `mainnet` is labelled as a test network |
| `NEXT_PUBLIC_VERANA_REST_ENDPOINT` | | REST endpoint given to wallets that need one |
| `NEXT_PUBLIC_VERANA_VISUALIZER_URL` | | Visualizer, for deep links |
| `NEXT_PUBLIC_VERANA_GRAPH_URL` | | [Graph](./21-graph-and-search.md), shown in the status group |
| `NEXT_PUBLIC_VERANA_FAUCET_URL` | | Faucet origin, for Get VNA. Leave unset without a faucet |
| `NEXT_PUBLIC_VERANA_SIGN_DIRECT_MODE` | Amino | `true` prefers direct signing |
| `NEXT_PUBLIC_GAS_ADJUSTMENT` | `1.3` | Multiplier on simulated gas |
| `NEXT_PUBLIC_FEE_MARGIN` | `0` | Margin added to the fee, as a fraction |
| `NEXT_PUBLIC_SESSION_LIFETIME_SECONDS` | `86400` | How long a session is kept |
| `NEXT_PUBLIC_LOW_BALANCE_WARN_UVNA` | `0` | Low balance warning; `0` shows none |
| `NEXT_PUBLIC_SHOW_ACCREDITATION_EXPIRE_BEFORE_DAYS` | `30` | Days before the end at which an accreditation is flagged |
| `NEXT_PUBLIC_VERANA_CHAIN_PROVIDER_PROJECT_ID`, `_RELAY_URL`, `_METADATA_NAME`, `_METADATA_DESCRIPTION`, `_METADATA_URL`, `_METADATA_ICONS` | | WalletConnect settings. Without a project id, WalletConnect wallets are not offered |
| `NEXT_PUBLIC_OBS_OFFER_URL` | | Pins the deployment to one onboarding offer |
| `NEXT_PUBLIC_PROVIDER_ECOSYSTEMS` | | Ecosystems whose provider credentials you accept. Unset shows no provider |
| `NEXT_PUBLIC_APP_VERSION` | build version | Version shown |

Every `NEXT_PUBLIC_` value reaches the browser. Never put a secret in one.

## Verify

The console shows the name and chain id of your network.

## Troubleshooting

| Symptom | Cause |
|---|---|
| The container exits naming a variable | A required variable is missing |
| Get VNA is not shown | `NEXT_PUBLIC_VERANA_FAUCET_URL` is unset |

## Next

- [Run the indexer](./20-indexer.md).
- The [v4 frontend guide](https://docs.verana.io/docs/build/run-infrastructure/frontend) applies to v4 networks.
