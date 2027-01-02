---
title: "Check that you are trusted"
description: "Confirm that the registry and the indexer see your service as a verifiable service."
sidebar_position: 23
persona: vs-builder
surface: indexer
verified_on: pending
---

# Check that you are trusted

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

## Goal

An indexer resolves your identifier as a trusted verifiable service.

## Prerequisites

- Your [essential credentials](./20-essential-credentials.md) are published.

## Steps

### 1. Read the DID Document

```bash
curl -s https://agent.example.com/.well-known/did.json
```

Look for one `LinkedVerifiablePresentation` entry with the fragment `#vpr-schemas-service-vtc-vp`, and one with `#vpr-schemas-org-vtc-vp` or `#vpr-schemas-persona-vtc-vp` when you issued the Service credential yourself. Look for a `DIDCommMessaging` entry.

### 2. Read what the agent reports

```http
GET $AGENT/v5/services/$VS_ID
Authorization: Bearer $TOKEN
```

`resolver` is `null` when the agent could send its resolver triggers. If it shows a block, clear its reason.

### 3. Resolve on an indexer

Ask an indexer that applies your trusted ecosystem list. See [trust resolution](../../understand/identity/trust-resolution.md) and the [indexer reference](../../reference/indexer/index.md).

## Verify

The indexer returns your identifier as trusted, with your organization or persona as controller.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| No Service credential entry | It is blocked or not issued | Read `serviceCredential` of the service |
| Two Service or identity entries | The service presents more than one | A service presents exactly one of each |
| The indexer says not yet valid | The indexer is behind your clock | The agent sends a new resolver trigger |
| Not trusted, entries look right | The issuer is not authorized, or your list does not name its ecosystem | Check the issuer and the list |

## Next

- [Trusted channels and peers](./31-channels-and-peers.md)
