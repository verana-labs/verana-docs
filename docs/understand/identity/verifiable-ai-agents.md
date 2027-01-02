---
title: Verifiable AI agents
description: "An AI agent is a verifiable service: proven identity first, then access to its tools."
sidebar_position: 9
---

# Verifiable AI agents

An AI agent acts fast, acts for someone and is easy to imitate. Verana treats it as a [verifiable service](./verifiable-services.md). No separate rules exist for agents.

```mermaid
sequenceDiagram
  participant A as Agent A
  participant B as Agent B
  A->>A: resolve the trust of B
  A->>B: open a trusted channel
  B->>B: resolve the trust of A
  A->>B: get an access token over the channel
  A->>B: call the MCP or A2A endpoint
```

## Identity before connection

An agent's identity document says what it is and who runs it. Another agent checks this before it connects. The accountable party is a verified organisation or persona, not a model name or an API key.

## Permissions for what it does

An agent that issues or verifies a credential must be allowed to by the schema, like any other service. Unless the schema is open for that role, this takes an [accreditation](../ecosystems/accreditation-tree.md), which a counterpart checks on the registry.

## Tools after trust

An agent can declare MCP and A2A endpoints in its identity document. A peer resolves trust first. When the endpoint needs a token, the peer gets it over the trusted channel. The tool protocol does not need to carry trust itself.

## Limits for the software

The account an agent signs registry transactions with is its [VS account](./service-registration.md). You choose which actions it may sign and how much it may spend.

## People behind the agent

A person can show a Badge to prove that they belong to an organisation, for example when an agent asks for a human to approve a step. The Badge states facts. Your service decides what that person may approve.

## Next

- [Verifiable services](./verifiable-services.md)
- [AI agents and MCP](../../build/ai-agents-mcp/index.md)
- Specification: [Verifiable Trust, service declaration](https://verana-labs.github.io/verifiable-trust-spec/#vs-svc-service-declaration).
