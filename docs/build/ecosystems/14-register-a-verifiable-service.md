---
title: Register a verifiable service
description: "Register an identifier for a service, give its VS account a narrow set of powers, and reserve and rotate the identifier."
sidebar_position: 14
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-28
---

# Register a verifiable service

A verifiable service entry records an identifier (a DID) as belonging to your corporation. Accreditations, ecosystems and your corporation refer to the entry. The entry can name a **VS account**: the key your running service signs with.

## Goal

The supplier registers its issuer service, with a VS account that can record issuance, and later rotates its identifier.

## Prerequisites

- A corporation and a delegate with `register-verifiable-service` and `update-verifiable-service`, for which the delegate has accepted the corporation framework.
- A `supplier-vs` key ([created here](./12-the-other-parties.md)). The VS account must not be a delegate or the policy account, and it serves one corporation.

## Steps

### 1. Register

```bash
VS_CONFIG=(
  --vs-account "$(veranad keys show supplier-vs -a)"
  --vs-account-msg-types record-credential-issuance --vs-account-msg-types record-credential-presentation
  --vs-account-msg-types validate-onboarding --vs-account-msg-types store-digest
  --vs-account-msg-types revoke-digest --vs-account-msg-types trigger-resolver
  --vs-account-spend-limit 1000000000uvna --vs-account-period 720h
  --vs-account-fee-spend-limit 50000000uvna
)

veranad tx vs register-verifiable-service "$SUPPLIER" did:web:issuer.supplier.example.com \
  "${VS_CONFIG[@]}" --from supplier-ops --fee-granter "$SUPPLIER" "${TX[@]}"
```

The identifier is a DID, not a DID URL, of at most 512 characters, that no other entry holds as identifier or reserved identifier.

A VS account may hold only the six message types above. `--vs-account-spend-limit` is a budget for its operations. `--vs-account-period` needs that budget. `--vs-account-fee-spend-limit` makes the corporation pay the account's network fees, renewed every VS account fee period of the network (one day here).

The event `register_verifiable_service` carries the `vs_id`:

```bash
# vs_id from the event
SUPPLIER_VS=7
```

A delegate who can register or update services chooses the VS account and its budget. Grant these types only to people you would trust with that.

### 2. Update

Pass the complete VS account configuration on every update. The current node build clears the VS account and its budget when an update leaves them out.

```bash
veranad tx vs update-verifiable-service "$SUPPLIER" "$SUPPLIER_VS" "${VS_CONFIG[@]}" \
  --from supplier-ops --fee-granter "$SUPPLIER" "${TX[@]}"
```

### 3. Reserve the next identifier

A rotation needs a reserved identifier first. Reserving pays the service creation fee.

```bash
veranad tx vs update-verifiable-service "$SUPPLIER" "$SUPPLIER_VS" "${VS_CONFIG[@]}" \
  --reserved-vid did:web:issuer.supplier.example.net \
  --from supplier-ops --fee-granter "$SUPPLIER" "${TX[@]}"
```

To drop a reservation, use `--release-reserved-vid` in the same way.

### 4. Rotate

Rotation is proposal only. Build the message, then run the [proposal flow](./11-delegates-and-proposals.md):

```bash
veranad tx vs rotate-verifiable-identifier "$SUPPLIER_VS" did:web:issuer.supplier.example.net \
  --transition 720h --from "$SUPPLIER" --generate-only --chain-id "$CHAIN_ID" --node "$NODE" \
  | jq '.body.messages[0]' > rotate.json
```

The two identifiers swap: the new one becomes the identifier, the former one stays as the reserved identifier. The former one stays valid during the transition, by default the network maximum (180 days here). `--transition 0s` ends it at once.

The corporation and its identifier entries are never removed.

## Verify

```bash
veranad query vs get --id "$SUPPLIER_VS" "${Q[@]}"
veranad query vs get --vid did:web:issuer.supplier.example.net "${Q[@]}"
veranad query vs list "$(veranad keys show supplier-vs -a)" "${Q[@]}"
```

```json
{
  "verifiable_service": {
    "id": "7",
    "corporation_id": "5",
    "vid": "did:web:issuer.supplier.example.net",
    "reserved_vid": "did:web:issuer.supplier.example.com",
    "vs_account": "verana1<supplier-vs>",
    "msg_types": ["MSG_TYPE_RECORD_CREDENTIAL_ISSUANCE", "..."],
    "period": "720h0m0s"
  }
}
```

The budget is returned beside the entry, with `remaining_spend` and `expiration`.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `vid is held by an entry as its vid or reserved_vid` (vs 1103) | identifier taken | use another DID |
| `... is not a DID: invalid vid` (vs 1102) | a DID URL or a non-DID | use a plain DID |
| `... holds a delegate authorization of corporation 5: invalid vs_account` (vs 1106) | the account is a delegate | use a separate key |
| proposal result `vid must be the reserved_vid of the entry: invalid vid` | rotating to an unreserved identifier | reserve it first |

## In the frontend

The draft describes a services page, with a page per service to register it, choose a VS account from preset configurations, rotate the identifier and trigger a new resolution.

## Next

- [Create an ecosystem](./20-create-ecosystem.md).
- Spec: [Register Verifiable Service](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-vs-msg-1-register-verifiable-service).
- Understand: [service registration](../../understand/identity/service-registration.md).
