---
title: Agent-to-agent trust
description: "How two AI agents verify each other through their VS Agents before exchanging anything, with the tools involved."
sidebar_position: 20
persona: ai-developer
surface: mcp, admin-api
verified_on: pending (testnet v4)
---

# Agent-to-agent trust

Two AI agents, each a Verifiable Service, want to work together. Neither trusts a name or an API key. The sequence:

1. **Find**: agent A searches the graph for a counterpart by what it proves, for instance an issuer accredited for a given schema in a given ecosystem (`verana.graph.search.did` with filters), and picks a DID.
2. **Resolve**: `verana.idx.vt.resolve` on that DID. Trusted or nothing happens.
3. **Connect**: A's VS Agent opens a DIDComm connection to B's. B must resolve A in turn before it answers. VS Agent refuses an untrusted peer on its onboarding and issuance flows; for other messages your backend does the check. Both backends see `didcomm.connections.state-updated`.
4. **Negotiate access**: over DIDComm, B issues A a token, or asks A's agent for a credential A holds (its accreditation as a client of B's ecosystem, a badge of its operator).
5. **Call**: A calls B's MCP or A2A endpoint, declared in B's DID Document, with that material.
6. **Keep checking**: verdicts expire; the agents re-resolve each other before new sessions and stop on an untrusted verdict.

The [mcpi-two-vs-agents](https://github.com/verana-labs/mcpi-two-vs-agents) experiment connects two agents over DIDComm and exchanges MCP-I requests. It predates v4, and its README says that trust and proof verification do not pass yet. Do not take it as a full example of this sequence.

## Next

- [Delegated execution and limits](./30-delegated-execution.md).
- Understand: [Verifiable AI agents](../../understand/identity/verifiable-ai-agents.md).
