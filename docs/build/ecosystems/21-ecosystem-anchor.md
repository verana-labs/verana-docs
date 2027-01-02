---
title: Publish the ecosystem's DID Document
description: "Issue a JSON Schema Credential for each schema, publish it from the ecosystem DID, and tell resolvers to read it again."
sidebar_position: 21
persona: ecosystem-builder
surface: cli
verified_on: pending
---

# Publish the ecosystem's DID Document

The VPR records that a schema exists. The ecosystem's DID proves who authored it. For each schema you issue a **Verifiable Trust JSON Schema Credential** (VTJSC) with the ecosystem DID and publish it in the DID Document.

## Goal

Resolvers can read your VTJSCs from the ecosystem DID Document.

## Prerequisites

- An [ecosystem](./20-create-ecosystem.md) and a [credential schema](./30-credential-schemas.md). Publish after each new schema.
- Control of the DID in the ecosystem's service entry, its signing key, and a tool that signs W3C credentials with a Data Integrity proof.

## Steps

### 1. Compute the schema digest

The digest covers the schema as the VPR stores it:

```bash
veranad query cs render-json-schema <schema-id> "${Q[@]}" | jq -rj .schema \
  | openssl dgst -sha384 -binary | openssl base64 -A
```

### 2. Issue the VTJSC

Issue a credential with these parts, signed with the ecosystem DID:

```json
{
  "@context": ["https://www.w3.org/ns/credentials/v2"],
  "id": "https://schemas.trade.example.com/vtjsc-supplier.json",
  "type": ["VerifiableCredential", "JsonSchemaCredential", "VerifiableTrustJsonSchemaCredential"],
  "issuer": "did:web:schemas.trade.example.com",
  "credentialSchema": {
    "id": "https://www.w3.org/ns/credentials/json-schema/v2.json",
    "type": "JsonSchema",
    "digestSRI": "sha384-S57yQDg1MTzF56Oi9DbSQ14u7jBy0RDdx0YbeV7shwhCS88G8SCXeFq82PafhCrW"
  },
  "credentialSubject": {
    "id": "vpr:verana:<vpr-id>:cs:1",
    "type": "JsonSchema",
    "jsonSchema": { "$ref": "vpr:verana:<vpr-id>:cs:1" },
    "digestSRI": "sha384-<digest from step 1>"
  }
}
```

Add a `DataIntegrityProof` with a `cryptosuite` that the VT specification lists, such as `eddsa-jcs-2022`, and `proofPurpose` `assertionMethod`. Its key is listed under `assertionMethod` in the DID Document. `<vpr-id>` comes from `query gf params`. Do not reuse the `id` of one VTJSC for another schema.

### 3. Publish it as a linked presentation

Put the VTJSC in a signed Verifiable Presentation and link it from the DID Document:

```json
{
  "id": "did:web:schemas.trade.example.com#vpr-schemas-supplier-vtjsc-vp",
  "type": "LinkedVerifiablePresentation",
  "serviceEndpoint": ["https://schemas.trade.example.com/schemas-supplier-vtjsc-vp.json"]
}
```

The fragment starts with `#vpr-schemas-` and ends with `-vtjsc-vp`.

### 4. Trigger the resolver

After any change of the DID Document or of a presentation it links, you must submit TriggerResolver:

```bash
veranad tx ac trigger-resolver "$CORP" --vs-id "$ES_VS" \
  --from trade-vs --fee-granter "$CORP" "${TX[@]}"
```

A delegate with `trigger-resolver` can also send it. It changes nothing on chain: it emits an event that indexers and resolvers consume.

## Verify

The `trigger_resolver` event carries the `vs_id` and the `vid`. Fetch your DID Document and the presentation over HTTPS and check the digest of step 1 matches.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `exactly one of vs_id and id must be set` | both or neither given | pass `--vs-id` |
| `corporation 4 does not own service 7: not authorized` (ac 1171) | another corporation's entry | use your own |

## In the frontend

The draft describes a trigger action on the service page. It does not describe publishing the DID Document: your agent or web host does that.

## Next

- [Credential schemas](./30-credential-schemas.md).
- Spec: [VTJSC](https://verana-labs.github.io/verifiable-trust-spec/#vt-json-schema-cred-w3c-verifiable-trust-json-schema-credential), [Ecosystem DID Document](https://verana-labs.github.io/verifiable-trust-spec/#vt-ecosystem-diddoc-ecosystem-did-document), [Trigger Resolver](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-ac-msg-15-trigger-resolver).
