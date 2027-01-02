---
title: The calls your wallet makes
description: "Resolve a service, check an issuer or a verifier, confirm a recorded exchange, and cache results with v5 indexer calls."
sidebar_position: 10
persona: wallet-vendor
surface: indexer
verified_on: pending
---

# The calls your wallet makes

Everything your wallet reads comes from a v5 indexer. This guide gives the call for each moment. `$INDEXER` is the base URL of an indexer in your list.

:::info Draft
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5). No stable v5 indexer release and no public v5 network exist yet.
:::

## Goal

Your wallet knows, before the user acts, who it talks to and whether that party may do what it asks.

## Prerequisites

- [Integrate Verana in a personal wallet](./00-integrate.md).

## Steps

### 1. Resolve the service

Call this on every new connection, offer and request.

```bash
curl -X POST "$INDEXER/v5/verifiable-trust/resolve" \
  -H 'Content-Type: application/json' \
  -d '{ "did": "<service DID>", "corporation": true, "presentations": true, "credentialClaims": true }'
```

Read `trusted`, `failure`, `expiresAtTime` and `evaluatedAtTime`. The credentials of the service, with their `claims`, give what to display. See [Resolve](../../reference/indexer/verifiable-trust.md#resolve).

### 2. Check an issuer before you accept a credential

[TRQP Authorize](../../reference/indexer/trqp.md#trqp-authorize) answers in one call whether the issuer is authorized now:

```bash
curl -X POST "$INDEXER/v5/trqp/v2/authorization" \
  -H 'Content-Type: application/json' \
  -d '{ "authority_id": "<ecosystem DID>", "entity_id": "<issuer DID>",
        "action": "issue", "resource": "vpr:verana:<vpr id>:cs:<schema id>" }'
```

It covers the accreditation, the bars and the governance framework acceptance. Also resolve the issuer's DID: it must be a Verifiable Service.

Then check the credential itself:

- Verify the issuer's signature, the schema credential and that the credential conforms to its JSON Schema.
- SD-JWT or mdoc credential with a status reference: check it against the status list that the issuer's DID Document declares ([TR-11](https://verana-labs.github.io/verifiable-trust-spec/#tr-trust-resolution)). Refuse the credential if the status is not valid or cannot be checked.
- Anchored schema: compute the digest and call [List Digest Anchorings](../../reference/indexer/digests.md#list-digest-anchorings) with `digest` and `schema_id`. Only an anchoring under the issuer's own verifiable service entry counts; take the earliest one. With no such anchoring the issuer did not record the credential: refuse it. Under revocable anchoring, the digest entry must not be revoked and its expiry must equal the credential's.

### 3. Confirm the recorded exchange

An issuance is recorded when the schema is anchored or fees are due. A presentation is recorded when fees are due, the schema has a presentation validity period or the verifier asked for anchoring. You can compute the fees with [Find Beneficiaries](../../reference/indexer/accreditations.md#find-beneficiaries). Subscribe to the [indexer events](../../reference/indexer/streams.md#indexer-events) with your `exchange_ids`, then read the record:

```bash
curl "$INDEXER/v5/exchange-record/get/<exchange_id>"
```

Check the schema, the signer, the issuer reference and, for your wallet, that `vua_issuer_accreditation_id` is your vendor's entry. An exchange with no record when one is required is refused.

### 4. Check a verifier before you present

Resolve the verifier and call TRQP Authorize with `"action": "verify"`. In the open verifier mode no accreditation is needed, but a barred verifier is not authorized. The credential mode also requires the verifier to publish a credential of a listed schema. Where your verification needs a recorded presentation, also read `verana.gf_accepted` in the answer. Use [Get Exchange References](../../reference/indexer/exchange-records.md#get-exchange-references) to know which issuer and verifier references the record must carry, and confirm the record as in step 3 before you send the presentation.

A wallet acting as verifier can only ask for presentations that need no recorded exchange: open verifier mode, zero fees, no presentation validity period and no anchoring.

### 5. Cache results

Never use a result past its `expiresAtTime`: resolve again. Trust can end earlier, for example when an issuer stops being trusted. To learn of changes, subscribe to the [resolver change stream](../../reference/indexer/streams.md#resolver-change-stream) for the DIDs you care about, with `includeIssuers`. Show the evaluation time with a cached result.

## Verify

Resolve a service you know and read `trusted: true`. Resolve a DID that is not registered and get HTTP 404.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `authorized` is `false` with no `message` | The registry state fails a condition | Read the `verana` object |
| HTTP 404 on Resolve | No entry ever held the DID | Treat it as not trusted |
| `trusted` is `null` on a credential | The indexer cannot tell whether it was anchored | Do not rely on it |
| HTTP 503 | The indexer is starting or stopped | Retry after `Retry-After`, or use another indexer |

## Self-hosting

You can run your own indexer against a node, so that you depend on no one else's. See [Run the indexer](../run-infrastructure/20-indexer.md).

## Next

- [Render the Proof-of-Trust](./20-proof-of-trust.md).
- Reference: [Indexer API](../../reference/indexer/index.md).
