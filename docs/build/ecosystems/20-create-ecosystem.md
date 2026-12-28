---
title: Create an ecosystem
description: "Create the ecosystem with its identifier service and governance framework, then version, archive and update it."
sidebar_position: 20
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-28
---

# Create an ecosystem

An ecosystem is a governance framework and the credential schemas under it. Its identity is a verifiable service entry of the controlling corporation.

## Goal

The trade council creates its trade ecosystem.

## Prerequisites

- A [delegate](./11-delegates-and-proposals.md) with the ecosystem types, and its acceptance of the corporation framework.
- Your ecosystem governance framework published, and its digest.

## Steps

### 1. Register the ecosystem's service

Register an entry for the DID that will represent the ecosystem, with a VS account that can trigger resolution. See [register a verifiable service](./14-register-a-verifiable-service.md):

```bash
veranad tx vs register-verifiable-service "$CORP" did:web:schemas.trade.example.com \
  --vs-account "$(veranad keys show trade-vs -a)" \
  --vs-account-msg-types trigger-resolver --vs-account-msg-types validate-onboarding \
  --vs-account-msg-types store-digest --vs-account-msg-types revoke-digest \
  --vs-account-fee-spend-limit 20000000uvna \
  --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

```bash
ES_VS=8   # vs_id of this entry
```

You may also use your corporation's own entry. Several ecosystems may share one identifier.

### 2. Create the ecosystem

```bash
SRI="sha384-$(openssl dgst -sha384 -binary egf-v1.pdf | openssl base64 -A)"

veranad tx ec create-ecosystem "$CORP" "$ES_VS" en https://trade.example.com/egf-v1.pdf "$SRI" \
  --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

The event `create_ecosystem` carries the `ecosystem_id`. The document becomes version 1 of the framework, active at once. The corporation pays the ecosystem and document creation fees.

```bash
ECOSYSTEM=1
```

### 3. Publish framework versions

Add and activate versions as in [guide 12](./12-corporation-governance.md), with `--ecosystem-id "$ECOSYSTEM"`. Every corporation that joined has to accept the new version.

### 4. Change the identifier, or archive

```bash
# point the ecosystem at another entry of your corporation
veranad tx ec update-ecosystem "$CORP" "$ECOSYSTEM" <vs-id> --from trade-ops --fee-granter "$CORP" "${TX[@]}"

# archive, then unarchive
veranad tx ec archive-ecosystem "$CORP" "$ECOSYSTEM" true  --from trade-ops --fee-granter "$CORP" "${TX[@]}"
veranad tx ec archive-ecosystem "$CORP" "$ECOSYSTEM" false --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

`--transition` on `update-ecosystem` sets how long the former identifier stays valid. Archiving is informational: indexers hide an archived ecosystem when asked for active entries only. It blocks nothing on chain.

## Verify

```bash
veranad query ec get-ecosystem "$ECOSYSTEM" --active-gf-only "${Q[@]}"
```

```json
{
  "ecosystem": {
    "id": "1",
    "vs_id": "8",
    "language": "en",
    "active_version": 2,
    "acceptance_deadline": "2027-01-27T06:04:40Z",
    "versions": [ { "version": 2, "documents": [ { "url": "https://trade.example.com/egf-v2.pdf" } ] } ]
  }
}
```

Lists of ecosystems are indexer functions (`IDX-ES-QRY` in the [indexer specification](../../reference/specifications.md)).

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `language must be BCP 47: invalid language tag` (ec 1107) | such as `english` | use `en` |
| `verifiable service 7 belongs to corporation 5: verifiable service is not owned by the corporation` (ec 1113) | another corporation's entry | use your own |
| `ecosystem already in target archive state` (ec 1105) | archiving twice | nothing to do |

## In the frontend

The draft describes creating an ecosystem from its identifier service, language and document, and an ecosystem page with tabs for overview, governance, credential schemas, participants, sanctions, activity and JSON.

## Next

- [Publish the ecosystem's DID Document](./21-ecosystem-anchor.md).
- Spec: [Create Ecosystem](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-es-msg-1-create-ecosystem).
