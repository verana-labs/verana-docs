---
title: Environments
description: "Where you can use v5 today."
sidebar_position: 4
---

# Environments

There is no public v5 network yet. You have no public v5 endpoint to use.

v5 is a fresh network with a new genesis. Nothing moves over from v4: no data, identifiers or accounts. The v4 networks are described in the v4 documentation.

```mermaid
flowchart LR
  A["Today: local nodes"] --> B["When a v5 network opens:<br/>public endpoints listed here"]
```

## What a v5 network starts with

A new network needs these from its first block:

- a council of at least three member corporations;
- version 1 of the network governance framework;
- an exchange rate between the main fiat currency and VNA;
- a gas price and a coin supply;
- its registry identifier, which is built into the identifiers of its schemas.

A network started anew is a different registry. Wallets and services choose which registries they trust, and how to reach them.

## Run it yourself

You can run your own node and indexer. See [Run the infrastructure](../../build/run-infrastructure/index.md).

## Where next

- [Who runs what](./who-runs-what.md)
- [Versions and roadmap](./versions-and-roadmap.md)
