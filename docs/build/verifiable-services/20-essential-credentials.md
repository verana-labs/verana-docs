---
title: "Get your essential credentials"
description: "Present an Organization or Persona credential and a Service credential."
sidebar_position: 20
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Get your essential credentials

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

A trusted service presents exactly one Service credential in its DID Document. When the service issued that credential itself, it also presents exactly one Organization or Persona credential. An everyday picture: the Organization credential says who the company is, the Service credential says what this shop front is.

## Goal

Both credentials are published by your agent.

## Prerequisites

- A [registered service](./19-register-the-service.md) and an [admin session](./101-admin-access.md).
- Your corporation accepted the [governance framework](../ecosystems/35-join-an-ecosystem.md) of the ecosystem that owns these schemas.
- The identifier and schema ids of an Organization or Persona issuer in a trusted ecosystem.

## Steps

### 1. Request the Organization or Persona credential

Ask an issuer of the ecosystem. Upload supporting files first when the issuer asks for them.

```http
POST $AGENT/v5/flows/issuances/requests
Authorization: Bearer $TOKEN

{
  "vsId": "812",
  "issuer": "did:webvh:QmEexampleScid:issuer.example",
  "schemaId": "vpr:verana:vna-testnet:cs:2",
  "claims": {
    "legalName": "Acme GmbH",
    "registrationAuthorityId": "RA000000",
    "registrationAuthorityEntityId": "HRB 12345",
    "legalJurisdiction": "DE",
    "legalAddress": { "firstAddressLine": "Main Street 1", "city": "Berlin", "country": "DE" },
    "logoUri": "https://acme.example/logo.png",
    "logoDigestSri": "sha384-...",
    "evidenceBasis": "VERIFIED_AGAINST_SOURCE"
  }
}
```

The claims above are the required claims of the Organization schema, plus the number of the company in its register, which is required when the register gives one. The values are placeholders. The agent sets `id` itself. See [essential credential schemas](../../reference/credentials/essential-credential-schemas.md) for the form of each value.

The answer is an issuance flow. When the issuer asks for more, a task `ISSUANCE_INFORMATION` opens. When the offer arrives, a task `ISSUANCE_OFFER` opens: [accept it](./50-receive-credential.md).

Organization and Persona schemas never have open issuance, so an accredited issuer must issue them.

### 2. Set the Service credential claims

The agent then issues the Service credential to itself, records the issuance, publishes it and sends a resolver trigger.

```http
PUT $AGENT/v5/services/$VS_ID/settings/service-credential
Authorization: Bearer $TOKEN

{
  "claims": {
    "name": "Acme supplier portal",
    "type": "WEB_PORTAL",
    "description": "Onboarding and orders for Acme suppliers.",
    "logoUri": "https://acme.example/logo.png",
    "logoDigestSri": "sha384-...",
    "minimumAgeRequired": 0,
    "termsAndConditionsUri": "https://acme.example/terms",
    "termsAndConditionsDigestSri": "sha384-...",
    "privacyPolicyUri": "https://acme.example/privacy",
    "privacyPolicyDigestSri": "sha384-..."
  }
}
```

The `DigestSri` values are Subresource Integrity digests of the files the URLs point to.

### 3. Or take the Service credential from another of your services

A service of the same corporation can issue the Service credential to this one. This service then presents no Organization or Persona credential: the issuer presents it. The agent refuses a Service credential from a service of another corporation.

## Verify

```http
GET $AGENT/v5/services/$VS_ID
Authorization: Bearer $TOKEN
```

`serviceCredential` shows an `exchangeId`, not `blocked`. `identityCredential` is set, and `published` lists the entries. Then [check that you are trusted](./23-check-trusted.md).

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `serviceCredential` is `{ "blocked": "CLAIMS" }` | No claims set yet | Step 2 |
| Blocked with `EGF_ACCEPTANCE` | Governance framework not accepted | Accept it; the agent retries |
| The call answers `invalid-content` | A claim fails the schema | Fix the path in `violations` |
| The credential is `PENDING_VALIDITY` | Its `validFrom` is in the future | Wait; the agent publishes it then |

## Next

- [Check that you are trusted](./23-check-trusted.md)
