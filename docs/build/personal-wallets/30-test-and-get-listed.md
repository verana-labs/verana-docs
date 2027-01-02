---
title: Test your wallet
description: "The cases to test before you ship a v5 wallet integration."
sidebar_position: 30
persona: wallet-vendor
surface: indexer
verified_on: pending
---

# Test your wallet

This guide lists the cases a v5 wallet should pass. No public v5 network exists yet, so run them against a local or private network with its own node and indexer.

:::info Draft
This page follows the [Verifiable Trust v5 specification](https://verana-labs.github.io/verifiable-trust-spec/) and the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5). No stable v5 indexer release and no public v5 network exist yet.
:::

## Goal

Your wallet behaves correctly in every case below.

## Prerequisites

- A v5 node and indexer.
- At least one ecosystem with an issuer, a verifier and a User Agent schema.

## Steps

### 1. Run the trust cases

| Case | Expected |
|---|---|
| Accredited issuer offers a credential | Trusted, authorized, accepted after checks |
| Trusted service that is not accredited offers it, schema with an issuer onboarding process | Trusted, not authorized, accept blocked |
| DID that does not resolve as a Verifiable Service | Untrusted, no connection |
| Accredited verifier requests a credential | Trusted, authorized, shared after consent |
| Unaccredited verifier requests it, schema with a verifier onboarding process | Sharing blocked |
| Barred verifier | Not authorized |

### 2. Run the exchange cases

| Case | Expected |
|---|---|
| Fees due and the exchange is recorded with your vendor entry | Credential accepted |
| Fees due and no record, or a record without your vendor entry | Credential refused |
| Anchored schema with no anchoring | Credential refused |
| A User Agent credential request | Answered without a prompt, no record |

### 3. Run the change cases

Revoke an accreditation, exclude an issuer and rotate a service DID. Check that the wallet shows the new state.

## Verify

Every row behaves as expected.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| The indexer does not show a change | The service did not send Trigger Resolver after it changed its documents | Send it, then resolve again |

## Next

- The requirements: [Verifiable Trust v5](https://verana-labs.github.io/verifiable-trust-spec/).
