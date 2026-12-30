---
title: Root accreditation and grantors
description: "Open the trust tree of a schema, set its fees, and accredit grantors through an onboarding process."
sidebar_position: 31
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-30
---

# Root accreditation and grantors

Each schema has a tree of accreditations. The ecosystem controller creates the **root**. Grantors sit below it and accredit issuers or verifiers, like a head office that certifies regional offices, which certify shops.

## Goal

A root accreditation with fees for each schema, and a chamber of commerce as issuer grantor.

## Prerequisites

- A [schema](./30-credential-schemas.md).
- A second corporation, [the chamber](./12-the-other-parties.md), with `CHAMBER` and `CHAMBER_ID` set. Its policy account holds more than 105 VNA.

## Steps

### 1. Create the root accreditation

Arguments: corporation, schema id, the service entry, then validation, issuance and verification fees, in base units of the schema's pricing asset.

```bash
veranad tx ac create-root "$CORP" 1 "$ES_VS" 100000000 2000000 3000000 \
  --from trade-ops --fee-granter "$CORP" "${TX[@]}"
veranad tx ac create-root "$CORP" 2 "$ES_VS" 0 0 0 \
  --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

Only the ecosystem controller can create a root. `--effective-from` and `--effective-until` bound it; by default it starts now and has no end. Two roots of one schema may not overlap, and at most two exist (the current one and its successor).

```bash
# accreditation_id of each event, for schema 1 and schema 2
ROOT=1
OPEN_ROOT=2
```

To close a root later, set its end:

```bash
veranad tx ac set-effective-until "$CORP" <root-id> 2028-12-31T00:00:00Z \
  --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

An entry you self-create under a root that ends needs an `--effective-until` within it.

### 2. The chamber registers its service and accepts the framework

```bash
veranad tx vs register-verifiable-service "$CHAMBER" did:web:accredit.chamber.example.com \
  --vs-account "$(veranad keys show chamber-vs -a)" \
  --vs-account-msg-types validate-onboarding --vs-account-fee-spend-limit 20000000uvna \
  --from chamber-ops --fee-granter "$CHAMBER" "${TX[@]}"
```

```bash
# vs_id from the event
CHAMBER_VS=9
```

```bash
veranad tx gf accept-gf-version "$CHAMBER" 2 --ecosystem-id "$ECOSYSTEM" \
  --from chamber-ops --fee-granter "$CHAMBER" "${TX[@]}"
```

Use the active version of the ecosystem framework.

### 3. The chamber starts its onboarding process

```bash
veranad tx ac start-onboarding "$CHAMBER" issuer-grantor "$ROOT" "$CHAMBER_VS" \
  --validation-fees 100000000 --issuance-fees 1000000 --verification-fees 1500000 \
  --from chamber-ops --fee-granter "$CHAMBER" "${TX[@]}"
```

The fee flags are what the chamber asks for itself; the validator sets the agreed ones. The chamber pays the root's validation fees (100 VNA) plus the trust deposit surcharge (5%) into escrow. The event carries the new `accreditation_id`:

```text
onboarding_fees     100000000uvna
onboarding_deposit  5000000uvna
accreditation_id    3
```

```bash
GRANTOR=3
```

The council validates it in [validate applicants](./40-validate-applicants.md):

```bash
veranad tx ac validate-onboarding "$CORP" "$GRANTOR" 0 0 \
  --validation-fees 100000000 --issuance-fees 1000000 --verification-fees 1500000 \
  --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

## Verify

```bash
veranad query ac get "$GRANTOR" "${Q[@]}"
veranad query ac list "$CHAMBER_VS" "${Q[@]}"
```

```json
{
  "accreditation": {
    "id": "3",
    "schema_id": "1",
    "role": "ISSUER_GRANTOR",
    "vs_id": "9",
    "validator_accreditation_id": "1",
    "onboarding_state": "VALIDATED",
    "validation_fees": "100000000",
    "issuance_fees": "1000000",
    "verification_fees": "1500000"
  }
}
```

The whole tree of a schema is an indexer function (`IDX-AC-QRY` in the [indexer specification](../../reference/specifications.md)).

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `effective window overlaps another entry` (ac 1143) | a root already covers the time, or a pending request exists | end the first one, or wait |
| `corporation 6 must accept version 2 of the governance framework of ecosystem 1` (gf 1112) | framework not accepted | run `accept-gf-version` |
| `ISSUER under a ECOSYSTEM validator of schema 1: role not allowed by the schema's onboarding mode under this validator` (ac 1111) | grantor mode: issuers go under a grantor | choose the right validator and role |

## In the frontend

The draft describes creating the root on the schema's accreditations tab, showing the tree and a detail card per accreditation with the actions on it.

## Next

- [Join an ecosystem](./35-join-an-ecosystem.md).
- Spec: [Create Root Accreditation](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-ac-msg-7-create-root-accreditation).
- Understand: [accreditation tree](../../understand/ecosystems/accreditation-tree.md).
