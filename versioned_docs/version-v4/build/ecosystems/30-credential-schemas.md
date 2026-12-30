---
title: Define a credential schema
description: "Author the JSON schema, choose the onboarding modes, validity periods, pricing asset and digest algorithm, and understand what is immutable."
sidebar_position: 30
persona: ecosystem-builder
surface: frontend
verified_on: 2026-10-14 (testnet v0.10.6, frontend 0.18)
---

# Define a credential schema

## Author the JSON schema

A credential schema's shape is a JSON Schema (draft 2020-12) whose `credentialSubject` lists the claims. Give it a `title` (it becomes the credential's name in wallets) and a `description`. Use `VPR_CHAIN_ID` and `VPR_CREDENTIAL_SCHEMA_ID` as placeholders in `$id`; the registry replaces them.

```json
{
  "$id": "vpr:verana:VPR_CHAIN_ID:cs:VPR_CREDENTIAL_SCHEMA_ID",
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "title": "MembershipCredential",
  "description": "Membership of the Example Association.",
  "type": "object",
  "properties": {
    "credentialSubject": {
      "type": "object",
      "properties": {
        "id": { "type": "string", "format": "uri" },
        "memberName": { "type": "string", "minLength": 1, "maxLength": 256 },
        "memberId": { "type": "string", "minLength": 1, "maxLength": 64 },
        "since": { "type": "string", "format": "date" }
      },
      "required": ["memberName", "memberId", "since"]
    }
  }
}
```

The [five Essential Credential Schemas](../../reference/credentials/essential-credential-schemas.md) are good models. Keep `id` as a property only when the subject is a DID (a service, an organisation); credentials for people carry no subject DID.

## Choose the policy

| Setting | Options | Think about |
|---|---|---|
| Issuer onboarding mode | open, ecosystem onboarding process, grantor onboarding process | Who may issue. Open is right when anyone may describe themselves; validation when the ecosystem vouches. |
| Verifier onboarding mode | same | Who may ask people for this credential. Open is common for low-sensitivity credentials. |
| Holder onboarding mode | issuer onboarding process, permissionless | Issuer onboarding process gives each holder an entry the issuer can revoke; required for credentials issued to services. Permissionless for credentials issued to people. |
| Validity periods | days per role, zero for none | How often grantors, issuers, verifiers and holders must renew |
| Pricing asset | native coin (the frontend sets it), trust unit, fiat | The unit of every fee on this schema. The frontend creates schemas priced in VNA, and keeps the fee-bearing actions of schemas priced in another asset disabled, with a notice. |
| Digest algorithm | sha384 or sha512 | Used to anchor public credentials |

Everything except the validity periods is immutable; the frontend warns before you sign.

## Steps

Ecosystem page, **New Schema**. The wizard has four steps: **Schema**, paste the JSON schema (validated in the browser, bounded by the network's size limit); **Onboarding**, the three onboarding modes and the digest algorithm; **Validity**, the validity periods in days; **Review**, then **Confirm** and sign. The anchor publishes the schema credential, type metadata and AnonCreds schema within a block or two.

<Screenshot name="schemas/create-form" alt="The Create New Credential Schema form" />

The schema then appears in the ecosystem's **Credential Schemas** tab with its modes and figures, and opens on its own page with the JSON schema and its activity.

<Screenshot name="ecosystems/detail-with-schema" alt="The ecosystem page with its first credential schema" />

<Screenshot name="schemas/detail" alt="A credential schema page" />

## Verify

```bash
curl -s https://idx.testnet.verana.network/v4/credential-schema/get/<id> | jq '.schema | {id, ecosystem_id, issuer_onboarding_mode, verifier_onboarding_mode, holder_onboarding_mode, pricing_asset_type, pricing_asset, digest_algorithm}'
curl -s https://idx.testnet.verana.network/v4/credential-schema/js/<id> | jq .title
```

## Archive a schema

Archive a schema that you no longer want people to use. You can unarchive it at any time. Only the corporation that controls the ecosystem can do it, with an operator authorized for `MsgArchiveCredentialSchema`.

In the Frontend, open the schema page from the ecosystem's **Credential Schemas** tab. In the **Overview** tab, on the **Mutable Configuration** card, click **Archive**, confirm and sign. The schema is marked **ARCHIVED**, and the same button becomes **Unarchive**. To see archived schemas in the ecosystem's list again, tick **Show Archived**.

With the command line, `true` archives and `false` unarchives:

```bash
veranad tx cs archive <schema-id> true \
  --corporation <corporation-policy-address> --from <operator-key> \
  --chain-id vna-testnet-1 --node https://rpc.testnet.verana.network \
  --gas auto --gas-adjustment 1.5 --gas-prices 0.0025uvna
```

Check the result. `archived` holds the time of archiving, or `null`:

```bash
curl -s https://api.testnet.verana.network/cs/v1/get/<schema-id> | jq .schema.archived
```

### What archiving does not block

Archiving is a label. The chain records the time and lists can hide the schema, but no other message checks it. On an archived schema the chain still accepts new root participants, onboarding processes, self-created participants, validations, sessions and validity updates. Participants that already exist stay as they are.

To stop issuance or verification, [revoke the participants](./41-revoke-slash-repay.md) or set their end date.

Some software treats it as more than a label:

- The indexer (v3.2.0) does not load an archived schema when it resolves trust. A service that presents a credential of an archived schema can stop being shown as trusted.
- VS Agent 2.1.0 stops offering an archived schema over OpenID4VC, and also the schemas of an archived ecosystem. An agent checks this when it builds its list of credential types, for example when it starts. Until then, a running agent can go on offering the schema.

Archiving an ecosystem does not archive its schemas. Each schema keeps its own state, so archive them one by one if you want them hidden.

## Next

- [Root participants and grantors](./31-root-participants-grantors.md).
- Specification: VPR v4, `MOD-CS-MSG-1`, `MOD-CS-MSG-2`; Frontend v4, `VFE-PAGE-ES-4`.
