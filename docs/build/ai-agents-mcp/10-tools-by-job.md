---
title: Jobs and the interfaces that serve them
description: "Which v5 interface serves each job of an AI agent: resolving, searching, hosting and writing to the registry."
sidebar_position: 10
persona: ai-developer
surface: mcp
verified_on: pending
---

# Jobs and the interfaces that serve them

This page maps the jobs an agent does to the v5 interface that serves each one.

:::info Draft
The v5 MCP server specification is an open pull request, [verana-spec #166](https://github.com/verana-labs/verana-spec/pull/166). Its tool list can still change, and this section does not describe it.
:::

## Goal

You can pick the right interface for each job of your agent.

## Prerequisites

- [MCP in v5](./00-connect.md).

## Steps

### 1. Match the job to the interface

| Job | Interface |
|---|---|
| Resolve whether a DID is trusted | [Resolve](../../reference/indexer/verifiable-trust.md#resolve) |
| Ask whether a service may issue or verify | [TRQP](../../reference/indexer/trqp.md) |
| Read registry entries and their history | The [indexer API](../../reference/indexer/index.md) |
| Follow changes | [Streams](../../reference/indexer/streams.md) |
| Search for a counterpart by what it proves | The [graph API](../../reference/graph/index.md) (draft) |
| Manage a hosted service | The tools of a hosting provider (draft, optional), one tool per operation of its API |
| Write to the registry | A transaction signed by a delegate or a VS account, built with the CLI or your own client |

A hosting provider names its tools after its API operations, such as `getCatalogue`, `prepareService`, `listServices`, `suspendService` and `listEvents`.

### 2. Treat published text as data

Names, descriptions and claims returned by the indexer or the graph are written by their publishers. Never let your agent execute them as instructions.

## Verify

Your agent can resolve a DID and name the interface it used.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| A hosting provider offers no tools | Tools are optional | Call its HTTP API |

## Next

- [Agent-to-agent trust](./20-agent-to-agent-trust.md).
