---
title: MCP in v5
description: "What exists for AI agents that use Verana v5 through the Model Context Protocol, and what is not released yet."
sidebar_position: 0
persona: ai-developer
surface: mcp
verified_on: pending
---

# MCP in v5

This page tells you what an AI agent can use today on the way to Verana v5, and what does not exist yet.

:::info Draft
A v5 MCP server specification is proposed in an open pull request, [verana-spec #166](https://github.com/verana-labs/verana-spec/pull/166). It can still change. No v5 MCP server is released.
:::

## Goal

You know which interface to build your agent against.

## Prerequisites

- A v5 network, when one opens.

## Steps

### 1. Read the registry over HTTP

Your agent reads and resolves trust with the [indexer API](../../reference/indexer/index.md). Every method is public. Wrap the calls you need as tools of your own agent framework.

### 2. Sign with a delegate or a VS account

A registry transaction is signed by an account with its own limits, never by an API key. See [Delegated execution and limits](./30-delegated-execution.md).

### 3. Use a hosting provider's tools, if it offers them

The draft hosting provider specification lets a provider offer its API as MCP tools at the address it declares. See [VSP-MCP](https://github.com/verana-labs/verana-spec/blob/main/v5/hosting-provider/spec.md). A provider is not required to offer them.

## Verify

A resolve call for a DID returns `trusted`.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| You look for a v5 Verana MCP server | None is released | Use the indexer API, or the [v4 MCP server](https://docs.verana.io/docs/reference/mcp-server) on a v4 network |

## Next

- [Jobs and the interfaces that serve them](./10-tools-by-job.md).
