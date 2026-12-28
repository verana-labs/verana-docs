---
title: Store and revoke digests
description: "Anchor the digest of a document or a credential, check it, and revoke it."
sidebar_position: 42
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-28
---

# Store and revoke digests

A digest is a fingerprint of a file. Storing it proves the file existed at that time and who anchored it. Revoking it tells everyone not to trust it any more. The file itself never goes on chain.

## Goal

The supplier anchors a document digest and revokes it, and the council's grantor revokes a credential digest.

## Prerequisites

- A [registered service](./14-register-a-verifiable-service.md) with a VS account that has `store-digest` and `revoke-digest`, or a delegate with them.
- For step 3, a delegate with `revoke-digest`: one of the supplier, and one of the chamber for its example. That example uses `CREDENTIAL_DIGEST` from [step 2 of the fee model](./41-fee-model.md#2-record-the-issuance).
- A digest of 48 bytes (SHA-384) or 64 bytes (SHA-512), in base64 or hex.

## Steps

### 1. Store

```bash
DIGEST=$(openssl dgst -sha384 -binary audit-report.pdf | openssl base64 -A)

veranad tx di store-digest "$SUPPLIER" "$SUPPLIER_VS" "$DIGEST" \
  --from supplier-vs --fee-granter "$SUPPLIER" "${TX[@]}"
```

`--expires <time>` deletes the entry later. Storing the same digest again changes nothing. The corporation pays the digest creation fee set by the network.

Under a schema with DIGEST or REVOCABLE_DIGEST anchoring you do not store credential digests yourself: [recording the issuance](./41-fee-model.md) anchors them. Under REVOCABLE_DIGEST it creates the stored entry, with the credential's expiry. Under DIGEST the digest is only recorded by the transaction, with no stored entry to read or revoke.

### 2. Check

```bash
veranad query di get-digest "$DIGEST" "${Q[@]}"
```

```json
{ "digest": { "digest": "We+gse...XIBa", "vs_id": "7", "created": "2026-12-28T06:07:25Z" } }
```

A revoked digest carries `revoked` with the time. A credential digest also carries `schema_id` and `expires`.

### 3. Revoke

```bash
veranad tx di revoke-digest "$SUPPLIER" "$DIGEST" \
  --from supplier-ops --fee-granter "$SUPPLIER" "${TX[@]}"
```

Who can revoke:

| Digest | Who |
|---|---|
| stored directly | only the owner (delegate or VS account) |
| credential, anchored by an issuance | the owner, an active validator above the issuer, or the ecosystem controller |

A VS account that acts for a validator passes `--accreditation-id <its entry>`. In the example, the chamber revokes the digest of a credential whose [issuance](./41-fee-model.md) the supplier recorded:

```bash
veranad tx di revoke-digest "$CHAMBER" "$CREDENTIAL_DIGEST" \
  --from chamber-ops --fee-granter "$CHAMBER" "${TX[@]}"
```

Revoking an already revoked digest does nothing.

## Verify

Run `get-digest` again: `revoked` is set. Lists of digests are indexer functions (`IDX-DI-QRY` in the [indexer specification](../../reference/specifications.md)).

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `got 3 bytes: digest must be 48 or 64 bytes` (di 1101) | wrong size | use SHA-384 or SHA-512 |
| `corporation may not revoke the digest` (di 1106) | you have no authority over it | use the owner or an authority |
| `digest not found` (di 1102) | nothing stored under it | check the digest |

## In the frontend

The draft describes revoking a digest from the credentials tab of a schema.

## Next

- [Sanctions](./45-sanctions.md).
- Spec: [Digests module](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-di-msg-1-store-digest).
