---
title: Trust resolution and Proof-of-Trust
description: "The recursive verification of a DID, where it ends, what fails, and where it runs."
sidebar_position: 6
---

# Trust resolution and Proof-of-Trust

Trust resolution turns a DID into a decision. Given the DID of a service, it verifies the credentials the service presents, checks on the registry that each issuer was accredited to issue them, and does the same for each issuer in turn, until it reaches an ecosystem DID. If every step of the identity chain holds, the service is trusted and a Proof-of-Trust can be shown. If one fails, the service is not.

```mermaid
flowchart TB
  A[Resolve the DID<br/>fetch the DID Document] --> B[Fetch the linked presentations]
  B --> C[Verify each credential's proof]
  C --> D[Resolve its schema credential<br/>verify it, check the schema exists on the registry]
  D --> E[Determine issuance time<br/>W3C: the anchored digest]
  E --> F[Check the issuer's accreditation<br/>on the registry, at that time]
  F --> G{Issuer is an ecosystem DID?}
  G -->|no| H[Recurse: the issuer must itself<br/>be a Verifiable Service]
  H --> B
  G -->|yes| T[Trust root reached]
```

## The steps, in words

1. Resolve the DID and read its DID Document: the linked presentations and the endpoints.
2. Verify each presented credential cryptographically: a signature for W3C, a proof for AnonCreds, the issuer-signed token and the key binding for SD-JWT.
3. Resolve the schema credential each credential references, verify it, and confirm that an ecosystem DID issued it and that it binds to a schema that exists on the registry.
4. For W3C credentials, recompute the digest and find it on the registry: its block time is the issuance time.
5. Check on the registry that the issuer held an active issuer accreditation for that schema, at the issuance time for W3C credentials, now for the others.
6. Every issuer met along the way must itself be a Verifiable Service: resolve it and repeat. The recursion ends at the ecosystem DID, which issued the schema credential and is the trust root of that chain.
7. A failure in the identity chain (Service, Organization or Persona) makes the DID untrusted. Each other credential the DID presents gets its own mark and does not change the verdict.

## What the result says

A trusted verdict means: this DID presents a valid Service credential, and either it or the issuer of that Service credential presents exactly one valid Organization or Persona credential, and every link back to an ECS ecosystem the resolver trusts holds. The verdict carries the moment it was evaluated and, when the credentials or accreditations involved expire, the earliest of those expiries. Past that moment the verdict no longer holds; this is not a cache going stale.

Beyond the verdict, resolution yields the claims of the identity credentials, the other credentials the service presents with their own verdicts, the accreditations the DID holds, and the endpoints it declares. That is the material of a Proof-of-Trust.

## Where it runs

Resolution is deterministic and anyone can run it from public data. In practice three places do:

- **The indexer** resolves every DID it finds and keeps the verdicts current, re-evaluating when a transaction touches the DID or when the service asks it to. Wallets, the frontend and the graph read its answers.
- **The VS Agent** resolves peers in its onboarding, issuance and verification flows, caching positive answers briefly and never negative ones. It accepts other DIDComm connections without this check, so your backend checks them.
- **A wallet** resolves through an indexer, public or self-hosted, and shows the result.

The registry itself never resolves anything. It stores the facts resolution relies on.

## Where next

- [The three connection flows](./connection-flows.md): when resolution happens.
- Reference: the indexer's [resolve endpoint](../../reference/indexer-api/index.md).
- Try it live: the Proof-of-Trust cards on the [playground](https://playground.testnet.verana.network) are live resolutions.
- Specification: Verifiable Trust v4, `TR`; Indexer v4, trust evaluation lifecycle.
