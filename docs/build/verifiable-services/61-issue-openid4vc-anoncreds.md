---
title: "Issue with OpenID4VC and AnonCreds"
description: "Serve wallets that speak OpenID4VCI and holders that use AnonCreds."
sidebar_position: 61
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Issue with OpenID4VC and AnonCreds

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

## Goal

You issue a `PERSON` credential to an OpenID4VC wallet, or an AnonCreds credential over the trusted channel.

## Prerequisites

- An application listener (`APP_LISTEN`) and an [application key](./101-admin-access.md).
- An issuer [accreditation](./40-find-ecosystems.md) or an open schema.
- To switch OpenID4VC on, an [admin session](./101-admin-access.md) of a member of the group, or of a delegate that may register verifiable services.

## Steps

### OpenID4VC

OpenID4VC covers `PERSON` schemas only, in the SD-JWT VC format `dc+sd-jwt`, and only exchanges that need no registry record. SD-JWT VC support is a deployment choice.

#### 1. Switch it on

```http
PUT $AGENT/v5/services/$VS_ID/settings/openid4vc
Authorization: Bearer $TOKEN

{
  "enabled": true,
  "schemaIds": ["vpr:verana:vna-testnet:cs:30"],
  "dpopRequired": true
}
```

#### 2. Offer to a wallet

```http
POST $APP/v5/tenants/default/flows/issuances/offers
Authorization: Bearer $APP_KEY

{
  "vsId": "812",
  "peer": { "wallet": {} },
  "schemaId": "vpr:verana:vna-testnet:cs:30",
  "offer": {
    "claims": { "givenName": "Ada", "familyName": "Lopez" },
    "validUntil": "2027-12-31T00:00:00Z"
  }
}
```

Show `link.url` of the flow as a QR code or a link. The offer uses the pre-authorized code grant. Do not log this URL.

### AnonCreds

AnonCreds is always supported. The agent creates credential definitions and revocation registries itself. It uses the AnonCreds schema that the ecosystem publishes.

To prepare a definition before the first issuance:

```http
POST $APP/v5/tenants/default/anoncreds/credential-definitions
Authorization: Bearer $APP_KEY

{ "schemaId": "vpr:verana:vna-testnet:cs:31" }
```

Here `cs:31` is a schema that declares AnonCreds. A schema has one format only.

Then [offer](./60-issue.md) as usual. The format comes from the schema.

## Verify

The flow reaches `COMPLETED`, and the credential shows in [issued credentials](./62-revoke.md).

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `invalid-content` on the settings | No SD-JWT VC support, no application interface, or a schema that is not allowed | Fix the deployment or the list |
| `invalid-content` for a definition | The schema does not declare AnonCreds | Use the format of the schema |
| `state-conflict` for a definition | The ecosystem publishes no AnonCreds schema yet | Wait for the ecosystem |

## Next

- [Revoke](./62-revoke.md)
