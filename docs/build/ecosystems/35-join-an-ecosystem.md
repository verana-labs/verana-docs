---
title: Join an ecosystem
description: "Join as issuer or verifier: self-create under an open schema, or run an onboarding process, renew it or withdraw it."
sidebar_position: 35
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-28
---

# Join an ecosystem

You join a schema in a role: issuer, verifier, a grantor, or holder. Open roles need no entry. The others need an onboarding process with a validator.

## Goal

The supplier company becomes an issuer under the chamber, and self-creates an entry under the open schema.

## Prerequisites

- A corporation with its delegate and a [registered service](./14-register-a-verifiable-service.md) (`SUPPLIER_VS` here). The delegate has `accept-governance-framework-version`, `start-onboarding`, `renew-onboarding`, `withdraw-onboarding-request` and `self-create-accreditation`.
- The ids of the validator entry (`GRANTOR`) and of the schema.

## Steps

### 1. Accept the ecosystem framework

```bash
veranad tx gf accept-gf-version "$SUPPLIER" 2 --ecosystem-id "$ECOSYSTEM" \
  --from supplier-ops --fee-granter "$SUPPLIER" "${TX[@]}"
```

### 2. Open role: nothing to do, or self-create

Under an OPEN schema your service issues or verifies with its service entry alone. Create an entry when you want to bound it with a window or, as an issuer, to set the `--verification-fees` or `--validation-fees` you charge:

```bash
veranad tx ac self-create "$SUPPLIER" issuer "$OPEN_ROOT" "$SUPPLIER_VS" \
  --from supplier-ops --fee-granter "$SUPPLIER" "${TX[@]}"
```

The role is `issuer` under an OPEN issuer mode, `verifier` under OPEN or CREDENTIAL verifier mode. The validator is the root. `--effective-until` is required when the root ends, and may not be after it.

### 3. Onboarding: start

For grantor or ecosystem modes, apply to a validator entry:

```bash
veranad tx ac start-onboarding "$SUPPLIER" issuer "$GRANTOR" "$SUPPLIER_VS" \
  --from supplier-ops --fee-granter "$SUPPLIER" "${TX[@]}"
```

You pay the validator entry's validation fees plus the trust deposit surcharge into escrow (105 VNA here). With a [sponsor](./13-sponsor-a-corporation.md) that covers the type, the sponsor pays.

```bash
# accreditation_id from the start_onboarding event
ENTRY=5
```

A holder starts the same way, with role `holder` under an issuer entry.

Then connect to the validator's service and run the onboarding exchange (see [step 2 of validate applicants](./40-validate-applicants.md)).

The entry is now `PENDING`. To continue, go to [validate applicants](./40-validate-applicants.md). Steps 4 and 5 are for later.

### 4. Renew a validated entry

Once the validator has validated the entry, and before the onboarding expires, renew with the same validator:

```bash
veranad tx ac renew-onboarding "$SUPPLIER" "$ENTRY" \
  --from supplier-ops --fee-granter "$SUPPLIER" "${TX[@]}"
```

It works on a validated entry that you did not create yourself. You pay the validation fees again. The entry stays in its current window while the renewal is pending. The validator must validate it before that window ends. Otherwise withdraw the renewal and start a new process.

### 5. Withdraw a pending request

If you change your mind before the validator decides:

```bash
veranad tx ac withdraw-onboarding-request "$SUPPLIER" "$ENTRY" \
  --from supplier-ops --fee-granter "$SUPPLIER" "${TX[@]}"
```

It works on a pending request only. The escrow is refunded to the account that paid it. An entry that was never validated is deleted, and you start again with step 3. A pending renewal returns to validated.

## Verify

```bash
veranad query ac get "$ENTRY" "${Q[@]}"
```

The entry is `PENDING` until the validator validates it. After that it reads:

```json
{
  "accreditation": {
    "id": "5",
    "role": "ISSUER",
    "validator_accreditation_id": "3",
    "onboarding_state": "VALIDATED",
    "effective_from": "2026-12-28T06:06:31Z",
    "effective_until": "2027-12-28T06:06:31Z",
    "onboarding_exp": "2027-12-28T06:06:31Z"
  }
}
```

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `corporation 5 must accept version 2 of the governance framework of ecosystem 1` (gf 1112) | framework not accepted | step 1 |
| `the schema does not allow self-creation for this role` (ac 1149) | the role needs onboarding | start an onboarding process |
| `effective_until is required under a validator that expires` (ac 1142) | root has an end | pass `--effective-until` |
| `accreditation 5 is PENDING: wrong onboarding state` (ac 1115) | renewing a pending entry | wait for validation |
| `accreditation 3 is not an entry of corporation 5: not authorized` (ac 1171) | another corporation's entry | use your own |
| `corporation has barred participations in the ecosystem` (td 1110) | a sanction is unrepaid or an exclusion stands | see [sanctions](./45-sanctions.md) |

## In the frontend

The draft describes a join flow: ecosystem and framework acceptance, schema and role, service, validator with its offer and terms, then the result. For an open role you declare instead.

## Next

- [Validate applicants](./40-validate-applicants.md).
- Spec: [Start Onboarding](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-ac-msg-1-start-onboarding), [Self Create Accreditation](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-ac-msg-14-self-create-accreditation).
- Understand: [onboarding processes](../../understand/ecosystems/onboarding-processes.md).
