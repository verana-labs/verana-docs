---
title: Define a credential schema
description: "Create a schema with its declaration, follow the JSON Schema rules the chain enforces, then update or archive it."
sidebar_position: 30
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-30
---

# Define a credential schema

A credential schema is a JSON Schema plus a **declaration**: who the subject is, the credential format, how each role is onboarded, how it is priced, presented and anchored. Think of a form and the rules for who may fill it in.

## Goal

A supplier credential schema, and an open supplier declaration schema.

## Prerequisites

- An [ecosystem](./20-create-ecosystem.md), and a delegate with the schema types.
- The schema file, saved as `supplier-credential.schema.json` (`examples/v5/ecosystems/` in the docs repository):

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "title": "SupplierCredential",
  "description": "A supplier approved by the Example Trade Council",
  "type": "object",
  "properties": {
    "credentialSubject": {
      "type": "object",
      "properties": {
        "id": { "type": "string", "format": "uri" },
        "legalName": { "type": "string", "maxLength": 256 },
        "countryCode": { "type": "string", "pattern": "^[A-Z]{2}$" },
        "supplierCategory": { "type": "string", "enum": ["goods", "services"] }
      },
      "required": ["id", "legalName", "countryCode", "supplierCategory"]
    }
  },
  "required": ["credentialSubject"]
}
```

## Steps

### 1. Check the JSON Schema rules

The chain refuses a schema that:

- has no `$schema` of draft 2020-12;
- has a nested string `$id` or `$schema` (the root `$id` is overwritten with `vpr:verana:<vpr-id>:cs:<id>`);
- has a `$ref` that does not start with `#`;
- uses `definitions`, `dependencies`, `$recursiveRef`, `$recursiveAnchor`, duplicate anchors or reference loops;
- uses `multipleOf` with a non-integer, or a regular expression outside the limits of the [VT spec](https://verana-labs.github.io/verifiable-trust-spec/);
- is larger than `credential_schema_schema_max_size` (8192 bytes here).

### 2. Choose the declaration

The positional arguments, in order, are:

| Argument | Values |
|---|---|
| issuer mode | `1` OPEN, `2` ecosystem onboarding process, `3` grantor onboarding process |
| verifier mode | the same, plus `4` CREDENTIAL |
| holder mode | `1` issuer onboarding process, `2` no onboarding process |
| pricing asset type | `2` COIN, `3` FIAT |
| pricing asset | a denom, or an ISO-4217 code |
| digest algorithm | `sha384` or `sha512` |
| subject kind | `1` SERVICE, `2` PERSON |
| credential format | `1` W3C JSON-LD, `2` AnonCreds, `3` SD-JWT, `4` mdoc |

Flags: `--presentation-mode` (`1` PUBLIC, `2` ON_REQUEST, `3` ON_APPROVAL; SERVICE only), `--credential-anchoring` (`1` NO_DIGEST, `2` DIGEST, `3` REVOCABLE_DIGEST), `--presentation-validity-period`, `--verifier-credential-schema-ids` (only with verifier mode 4, and only SERVICE, PUBLIC, non-archived schemas), and five validity periods in days (`'{"value":365}'`, or `'{}'` for never; at most 3650).

Rules that bind the choices: PUBLIC needs W3C JSON-LD; mdoc needs PERSON; AnonCreds needs NO_DIGEST, W3C needs DIGEST or REVOCABLE_DIGEST; a PERSON schema needs no holder onboarding; a PUBLIC schema has presentation validity 0.

### 3. Create the schema

```bash
PERIODS=(
  --issuer-grantor-accreditation-validity-period '{"value":365}'
  --verifier-grantor-accreditation-validity-period '{}'
  --issuer-accreditation-validity-period '{"value":365}'
  --verifier-accreditation-validity-period '{"value":180}'
  --holder-accreditation-validity-period '{"value":365}'
)

veranad tx cs create-credential-schema "$ECOSYSTEM" "$(cat supplier-credential.schema.json)" \
  3 1 1 2 uvna sha384 1 1 \
  --presentation-mode 1 --credential-anchoring 3 "${PERIODS[@]}" \
  --corporation "$CORP" --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

Issuers join through a grantor, verifiers are open, holders are onboarded by their issuer. It is priced in `uvna`, published as a public W3C credential and revocable by digest.

The event `create_credential_schema` carries the `schema_id`. For the open declaration schema used later, run the same command with modes `1 1 2` and `--credential-anchoring 2`.

### 4. Update

Only the five validity periods, the presentation validity period and the CREDENTIAL verifier list can change. Everything else is fixed; publish a new schema to change it.

```bash
veranad tx cs update 1 "${PERIODS[@]}" --corporation "$CORP" \
  --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

All five periods are mandatory on every update.

### 5. Archive and unarchive

```bash
veranad tx cs archive 1 true  --corporation "$CORP" --from trade-ops --fee-granter "$CORP" "${TX[@]}"
veranad tx cs archive 1 false --corporation "$CORP" --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

Archiving is informational. It hides the schema from active listings. The one thing it blocks: a new or updated schema cannot name an archived schema in `verifier_credential_schema_ids`.

Then [publish its VTJSC](./21-ecosystem-anchor.md).

## Verify

```bash
veranad query cs get-schema 1 "${Q[@]}"
veranad query cs render-json-schema 1 "${Q[@]}"
```

```json
{
  "schema": {
    "id": "1",
    "ecosystem_id": "1",
    "issuer_onboarding_mode": "ISSUER_ONBOARDING_MODE_GRANTOR_ONBOARDING_PROCESS",
    "verifier_onboarding_mode": "VERIFIER_ONBOARDING_MODE_OPEN",
    "holder_onboarding_mode": "HOLDER_ONBOARDING_MODE_ISSUER_ONBOARDING_PROCESS",
    "pricing_asset_type": "COIN",
    "pricing_asset": "uvna",
    "digest_algorithm": "sha384"
  }
}
```

The stored schema has sorted keys and the VPR `$id`. An accreditation validity period of 0 is left out of the answer; a presentation validity period of 0 reads `0s`.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `missing required field: $schema: invalid JSON schema` (cs 1103) | no `$schema` | add it |
| `/properties/x/$ref: $ref must start with #` | external reference | inline it |
| `only the root of the schema may have a string $id` | nested `$id` | remove it |
| `/definitions: deprecated in draft 2020-12` | old keyword | use `$defs` |
| `multipleOf is not an integer` | decimal `multipleOf` | use integers |
| `regular expression outside the limit ...` | unsupported regex | simplify it |
| `verifier_accreditation_validity_period exceeds 3650 days` (cs 1105) | period too long | lower it |
| `a PUBLIC schema must use credential_format W3C_JSONLD` | wrong format | use format 1 |
| `presentation_validity_period must be 0 for a PUBLIC schema` (cs 1105) | non-zero period | remove the flag |
| `credential schema 1 is archived: invalid verifier credential schemas` (cs 1106) | naming an archived schema | unarchive it |
| `credential schema 1 is not archived: ... already in the target archive state` (cs 1108) | unarchiving twice | nothing to do |

## In the frontend

The draft describes a new schema wizard with five steps: schema, declaration, onboarding, validity and review. It includes templates for the essential credential schemas and fixes the pricing asset to the native token.

## Next

- [Root accreditation and grantors](./31-root-accreditation-and-grantors.md).
- Spec: [Create Credential Schema](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-cs-msg-1-create-credential-schema).
- Understand: [credential schemas](../../understand/ecosystems/credential-schemas.md).
