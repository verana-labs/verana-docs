---
title: Sanctions
description: "Slash a participation, exclude it, revoke an accreditation and repay a debt, with a computed example."
sidebar_position: 45
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-30
---

# Sanctions

The ecosystem has three tools. **Slash** takes trust units away and records a debt. **Exclude** withdraws trust until the ecosystem lifts it. **Revoke** removes one accreditation. Your governance framework says when each applies.

## Goal

The council slashes half of the supplier's issuer participation, excludes it, sees the debt repaid and lifts the exclusion.

## Prerequisites

- A validated participation. A participation is one service, in one schema, in one role, and it has its own deposit.
- The slash deletes the issuer entry that the other guides use, so run this guide after them.
- A delegate with `slash-participation-trust-deposit`, `set-participation-exclusion` and `revoke-accreditation`.

## Steps

### 1. Read the participation

```bash
veranad query td get-participation-trust-deposit "$SUPPLIER_VS" 1 issuer "${Q[@]}"
```

After the earlier guides (one onboarding, one renewal and one issuance), it shows 0.1015 trust units, with a cost of 10.15 (USD minor units).

### 2. Slash

Arguments: corporation, `vs_id`, `schema_id`, role, fraction (greater than 0, at most 1).

```bash
veranad tx ac slash-participation-trust-deposit "$CORP" "$SUPPLIER_VS" 1 issuer 0.5 --exclude \
  --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

The ecosystem controller or an ancestor validator of the participation can slash. Only the controller may `--exclude`. A slash:

- removes `tu x fraction` trust units: 0.05075;
- records a debt at the mint-time cost, `fiat_cost x removed / tu`: 5.075 minor units;
- deletes the validated entries of the participation (all of them when the controller slashes, the validator's branch otherwise);
- bars the corporation from the ecosystem while the debt is unpaid or the exclusion stands.

The debt is fixed in fiat. It does not fall with the value of trust units. While it stands, the bar and the debt are visible:

```bash
veranad query td get-ecosystem-bar "$ECOSYSTEM" "$SUPPLIER_ID" "${Q[@]}"
veranad query td get-participation-trust-deposit "$SUPPLIER_VS" 1 issuer "${Q[@]}"
```

```json
{ "ecosystem_bar": { "ecosystem_id": "1", "corporation_id": "5", "participations": [ { "vs_id": "7", "schema_id": "1", "role": "ISSUER" } ] } }
```

The deposit shows `unrepaid_fiat` 5.075, `slash_count` 1 and `excluded` true.

### 3. Repay

The sanctioned corporation repays in full, at the current rate. Its delegate needs `repay-slash`. With the [sponsorship](./13-sponsor-a-corporation.md) of these guides the council pays it, because that sponsorship covers `repay-slash`:

```bash
veranad tx td repay-slash "$SUPPLIER" --vs-id "$SUPPLIER_VS" --schema-id 1 --role issuer \
  --from supplier-ops --fee-granter "$SUPPLIER" "${TX[@]}"
```

The amount is the fiat debt divided by the current price, rounded up. With 1000000 `uvna` for one minor unit: 5.075 x 1000000 = `5075000uvna`, 5.075 VNA. The trust units and their cost return, `slash_count` stays 1. Repayment does not lift an exclusion.

### 4. Lift or set an exclusion

```bash
veranad tx ac set-participation-exclusion "$CORP" "$SUPPLIER_VS" 1 issuer false \
  --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

Only the controller does this. `true` excludes without slashing. An excluded participation stays in the registry but is not active, and what it issued resolves as untrusted while the exclusion stands.

### 5. Revoke an accreditation

```bash
veranad tx ac revoke "$CORP" <accreditation-id> --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

The ecosystem controller, an active validator above it, or its owner can revoke. It applies to a validated entry, which is then deleted. A request that was never validated is [withdrawn](./35-join-an-ecosystem.md) by its applicant instead.

A **network slash** is a different sanction. It is decided by the council through a governance proposal and is not an ecosystem action.

## Verify

```bash
veranad query td get-ecosystem-bar "$ECOSYSTEM" "$SUPPLIER_ID" "${Q[@]}"
veranad query td get-participation-trust-deposit "$SUPPLIER_VS" 1 issuer "${Q[@]}"
```

After steps 3 and 4 the bar is gone, so the first query answers `not found`. The deposit shows `unrepaid_fiat` 0 and no `excluded` field. Lists of sanctions are indexer functions (`IDX-TD-QRY` in the [indexer specification](../../reference/specifications.md)).

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `percent 1.5 ... must be greater than 0 and at most 1` (ac 1170) | bad fraction | use a fraction above 0, at most 1 |
| proposal result `only the controller of ecosystem 1 excludes` | a grantor used `--exclude` | drop the flag |
| `corporation has barred participations in the ecosystem` (td 1110) | debt or exclusion stands | repay, or lift the exclusion |
| `vs_id and schema_id must be set: invalid participation` (td 1118) | incomplete repay target | pass all three flags |
| `corporation 6 may not revoke accreditation 6: not authorized` (ac 1171) | not the owner, a validator above it or the controller | use one of them |

## In the frontend

The draft describes slash, exclude, revoke and repay actions on an accreditation, and a sanctions tab on the ecosystem page.

## Next

- [Identity schemas for your sector](./60-identity-schemas-for-your-sector.md).
- Spec: [Slash Participation Trust Deposit](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-ac-msg-12-slash-participation-trust-deposit), [Repay Slash](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-td-msg-6-repay-slash).
- Understand: [sanctions](../../understand/ecosystems/sanctions.md).
