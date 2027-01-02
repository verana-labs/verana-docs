---
title: Trust registry queries
description: "The TRQP profile of Verana: ask whether a service is authorized, or whether a corporation recognizes an ecosystem."
sidebar_position: 3
---

# Trust registry queries

Many systems already speak the Trust Registry Query Protocol (TRQP), a standard from the Trust over IP foundation. A Verana [indexer](./indexing.md) answers it, so such systems can use Verana without learning its data model. The v5 profile has two questions.

```mermaid
flowchart TB
  Q["Your system"] --> A{"Authorize: does this ecosystem authorize this service to do this on this schema?"}
  Q --> R{"Recognize: does this corporation recognize this ecosystem as authoritative?"}
  A --> YN["Yes or no, with where the answer comes from"]
  R --> YN
```

## Authorize

You name an ecosystem, a service, an action and a credential schema. The actions are issue, verify, grant issuers, grant verifiers and govern. You can ask about a past time.

The answer follows the rules of the schema. Where anyone may issue, it checks that nobody barred the service and that the governance framework was accepted. Where onboarding is required, it checks for an active [accreditation](../ecosystems/accreditation-tree.md), no excluded validator above it, and the acceptance of the governance framework.

## Recognize

You ask whether a corporation recognizes an ecosystem. In this version the answer is yes only when the corporation controls that ecosystem. Recognition between two ecosystems, or between peers, is not covered.

## Good to know

- You name ecosystems and services by their current identifier. A former identifier no longer matches, even during a transition window.
- A well-formed question is answered yes or no. One outside the profile gets a no, with a message.
- It is read-only and public.

It does not replace [trust resolution](../identity/trust-resolution.md): a yes about an action is not a check of the whole service.

## Next

- [Indexer reference](../../reference/indexer/index.md)
- Standard: [TRQP](https://trustoverip.github.io/tswg-trust-registry-protocol/approved/).
