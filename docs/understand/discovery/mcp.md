---
title: MCP
description: "Where the Model Context Protocol fits in v5: agent endpoints and provider tools."
sidebar_position: 4
---

# MCP

The Model Context Protocol (MCP) lets an AI agent use tools. A v5 specification of a Verana MCP server is proposed in an open pull request, [verana-spec #166](https://github.com/verana-labs/verana-spec/pull/166). Two other things in v5 involve MCP.

```mermaid
flowchart TB
  AG["AI agent"] -->|resolve trust first| S["Verifiable service with an MCP endpoint"]
  AG -->|optional tools| P["Hosting provider (draft)"]
```

- A [verifiable service](../identity/verifiable-services.md) can declare an MCP endpoint in its identity document. A caller resolves the trust of the service before using it, and gets any access token over the trusted channel.
- The draft [hosting provider specification](https://github.com/verana-labs/verana-spec/blob/main/v5/hosting-provider/spec.md) lets a provider offer its operations as MCP tools. An agent never signs for your corporation through them.

## Next

- [Verifiable AI agents](../identity/verifiable-ai-agents.md)
- [AI agents and MCP](../../build/ai-agents-mcp/index.md)
