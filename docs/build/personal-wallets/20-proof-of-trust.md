---
title: Render the Proof-of-Trust
description: "The states, the information to show and the exclusions a v5 wallet handles when it shows a trust result."
sidebar_position: 20
persona: wallet-vendor
surface: indexer
verified_on: pending
---

# Render the Proof-of-Trust

A Proof-of-Trust is what your wallet shows about a service before the user acts. This guide says what to put on the screen and which states to handle.

:::info Draft
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5). No stable v5 indexer release and no public v5 network exist yet.
:::

## Goal

The user sees whether the service is trusted and who operates it, before connecting, accepting or sharing.

## Prerequisites

- [The calls your wallet makes](./10-calls.md).

## Steps

### 1. Show one of these states

| State | When |
|---|---|
| Checking | The call is in progress |
| Trusted | `trusted` is `true` |
| Not trusted | `trusted` is `false`, with the reason |
| Could not check | The indexer did not answer, or the credential's anchoring is unknown |

Could not check is not a verdict against the service, but never treat it as trusted. Offer a retry.

### 2. Show who operates the service

Show these from the credentials of the DID, never from claims the service states elsewhere:

- **Service**: name, type, description, logo and minimum age, from the Service credential.
- **Operated by**: for an Organization credential, the legal name, registry identifier, legal address and country. For a Persona credential, the name and country.
- **Network**: the network name, with a label when it is not a production network.
- **Time**: when the result was evaluated, and when it expires.

When another service issued the Service credential, the Organization or Persona credential is the one that issuer presents (`presentedBy` in the Resolve result).

The indexer's registry objects also carry [resolved names](../../reference/indexer/index.md#trust-results): `service_name`, `controller_name` and `controller_kind`. They are `null` when no authorized issuer stands behind them. Never show a name without its `trusted` value.

### 3. Show what may happen

On an offer, say whether the service is authorized to issue this credential. On a request, say whether it is authorized to ask for it. If not, do not accept or share.

### 4. Explain a failure

`failure` gives the DID-level reason, and each credential gives its own. Exclusions (`exclusions` in a credential's `evidence`, returned with `"evidence": true`) mean that governance withdrew trust from the issuer, a validator above it or the holder. A slash debt alone does not invalidate credentials already issued. It does stop new acts: a barred party cannot issue or verify.

## Verify

Test each state: a trusted service, an unregistered DID, an indexer that is down, and a revoked accreditation.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| Names are `null` | No authorized issuer stands behind them | Show no name, only the DID and the state |
| A trusted service turns untrusted | An exclusion, expiry or rotation | Show the Proof-of-Trust again and ask for a fresh acceptance |

## Next

- [Test your wallet](./30-test-and-get-listed.md).
- Reference: [failure codes](../../reference/indexer/verifiable-trust.md#failure-codes).
