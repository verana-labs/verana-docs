---
title: Essential credential schemas
description: "Attributes, rules and configuration of the Service, Organization, Persona, User Agent and Badge schemas."
sidebar_position: 1
---

# Essential credential schemas

The JSON schemas are fixed by the [Verifiable Trust specification](https://verana-labs.github.io/verifiable-trust-spec/#ecs-essential-credential-schemas). For the concept, see [the overview](../../understand/identity/essential-credential-schemas.md).

## Configuration on the registry

| Schema | Subject | Presentation | Format | Anchoring |
| --- | --- | --- | --- | --- |
| Service | `SERVICE` | `PUBLIC` | `W3C_JSONLD` | `DIGEST` |
| Organization | `SERVICE` | `PUBLIC` | `W3C_JSONLD` | `REVOCABLE_DIGEST` |
| Persona | `SERVICE` | `PUBLIC` | `W3C_JSONLD` | `REVOCABLE_DIGEST` |
| User Agent | `SERVICE` | `ON_REQUEST` | `ANONCREDS` | `NO_DIGEST` |
| Badge | `PERSON` | none | `ANONCREDS` | `NO_DIGEST` |

| Schema | Issuer mode | Holder mode | Other |
| --- | --- | --- | --- |
| Service | `OPEN` | `NO_ONBOARDING_PROCESS` | |
| Organization | onboarding, never `OPEN` | `NO_ONBOARDING_PROCESS` | |
| Persona | onboarding, never `OPEN` | `NO_ONBOARDING_PROCESS` | |
| User Agent | onboarding, never `OPEN` | `NO_ONBOARDING_PROCESS` | verifier mode `OPEN`; no validity period; verification fees 0 |
| Badge | `OPEN` | `NO_ONBOARDING_PROCESS` | no presentation validity period at launch (ecosystem decision) |

"Onboarding" is `ECOSYSTEM_ONBOARDING_PROCESS` or `GRANTOR_ONBOARDING_PROCESS`, as the ecosystem chooses.

## Publication in a DID Document

| Credential | Fragment of the `LinkedVerifiablePresentation` entry |
| --- | --- |
| Service | `#vpr-schemas-service-vtc-vp` |
| Organization | `#vpr-schemas-org-vtc-vp` |
| Persona | `#vpr-schemas-persona-vtc-vp` |

User Agent and Badge credentials are never published in a DID Document. An ecosystem publishes its schema credentials with the fragments `#vpr-schemas-{service,org,persona,ua,badge}-vtjsc-vp`.

## Validity rules

- A service presents exactly one Service credential.
- If the service issued it itself, it also presents exactly one Organization or Persona credential. Otherwise the issuer presents exactly one, the service presents none, and both belong to the same corporation.
- Organization and Persona credentials must carry `validUntil`.
- A verifier trusts an essential schema only from a whitelisted ecosystem.

## Schema digests

A verifier recognizes an essential schema by removing its `$id`, canonicalizing it with JCS ([RFC 8785](https://www.rfc-editor.org/rfc/rfc8785)) and taking the SHA-384 digest. It compares the result with these reference values. You can recompute them from the published schema files linked in the table.

| Schema file | Digest |
| --- | --- |
| [service.json](https://verana-labs.github.io/verifiable-trust-spec/schemas/v5/service.json) | `sha384-XkqZT8arIWoMps2FXZXc1kRdpkRQu0qJk7XQIFyuqK5q0IM0LYPPZ5pow3o0Ml+4` |
| [org.json](https://verana-labs.github.io/verifiable-trust-spec/schemas/v5/org.json) | `sha384-2JBA971kAIN6wiTFx/fENgsXjiQPyPiB7ASW4vE4+DAAkzmOSUGH8duLFMmYR76+` |
| [persona.json](https://verana-labs.github.io/verifiable-trust-spec/schemas/v5/persona.json) | `sha384-fY8Gyw31Hoj2buHf1/Lcoyb3yiUpbcqq4Za9utCrrbkkqQh1TuOjUJdAKhpvLibN` |
| [ua.json](https://verana-labs.github.io/verifiable-trust-spec/schemas/v5/ua.json) | `sha384-rIWkh3zBD1Ak7CNGpAwZ/ONSmf+ywOYSF3H60ULc9/a1ZYKv6EqiQMJ2dm8dOfjm` |
| [badge.json](https://verana-labs.github.io/verifiable-trust-spec/schemas/v5/badge.json) | `sha384-r0nMakkDsSQ/BWKTVxiNFdw9ewPZ5gWjGqruVqfGE+u1pzOVSmARuDpBRjQI37ao` |

In the tables below, "URI" means an absolute URI. Lengths are in characters.

## Service

| Attribute | Required | Type and limits |
| --- | --- | --- |
| `id` | yes | URI, up to 2048: the DID of the service |
| `name` | yes | string, 1 to 512 |
| `type` | yes | string, 1 to 128 |
| `description` | yes | string, up to 4096 |
| `descriptionFormat` | no | `text/plain` (default) or `text/markdown` |
| `logoUri` | yes | URI, up to 4096 |
| `logoDigestSri` | yes | string, up to 256 |
| `minimumAgeRequired` | yes | integer, 0 to 255 |
| `termsAndConditionsUri` | yes | URI, up to 4096 |
| `termsAndConditionsDigestSri` | yes | string, up to 256 |
| `privacyPolicyUri` | yes | URI, up to 4096 |
| `privacyPolicyDigestSri` | yes | string, up to 256 |

## Organization

| Attribute | Required | Type and limits |
| --- | --- | --- |
| `id` | yes | URI, up to 2048: the DID of the organisation |
| `legalName` | yes | string, 1 to 500, no leading, trailing or double spaces |
| `logoUri` | yes | URI, up to 4096 |
| `logoDigestSri` | yes | string, up to 256 |
| `registrationAuthorityId` | yes | `RA` and 6 digits, not `RA777777`. `RA999999` means no register, `RA888888` a register that is not listed |
| `otherRegistrationAuthorityId` | if `RA888888` | string, 1 to 500; not allowed otherwise |
| `registrationAuthorityEntityId` | conditional | string, 1 to 500; the number given by the register, when it gives one; not allowed with `RA999999` |
| `otherRegistrations` | no | 1 to 10 distinct registrations, each with `registrationAuthorityId` (not `RA999999` or `RA777777`), `registrationAuthorityEntityId`, and `otherRegistrationAuthorityId` when needed; not allowed with `RA999999` |
| `legalJurisdiction` | yes | country code, with an optional subdivision, for example `FR` or `US-DE` |
| `entityCategory` | no | `GENERAL` (default), `BRANCH`, `FUND`, `SOLE_PROPRIETOR`, `RESIDENT_GOVERNMENT_ENTITY`, `INTERNATIONAL_ORGANIZATION`; `BRANCH` excludes `RA999999` |
| `entityLegalFormCode` | no | 4 characters, ISO 20275 |
| `otherLegalForm` | if the code is `8888` or `9999` | string, 1 to 500; not allowed with any other code |
| `legalAddress` | yes | object: `firstAddressLine`, `city`, `country` (required), then `addressNumber`, `addressNumberWithinBuilding`, `mailRouting`, `additionalAddressLine` (1 to 3), `region`, `postalCode` |
| `lei` | no | 20 characters ending in two digits |
| `evidenceBasis` | yes | `AUTHORITATIVE_SOURCE`, `VERIFIED_AGAINST_SOURCE` or `OTHER_EVIDENCE`; `RA999999` requires `OTHER_EVIDENCE` |
| `onboardingSummaryDigestSri` | no | string, up to 256 |

## Persona

| Attribute | Required | Type and limits |
| --- | --- | --- |
| `id` | yes | URI, up to 2048: the DID of the persona |
| `name` | yes | string, 1 to 256 |
| `controllerCountryCode` | yes | country code, 2 letters |
| `controllerJurisdiction` | no | country code with optional subdivision; takes precedence over the country code |
| `description` | no | string, up to 16384 |
| `descriptionFormat` | no | `text/plain` (default) or `text/markdown` |
| `avatarUri` | no | URI, up to 4096 |
| `avatarDigestSri` | if `avatarUri` | string, up to 256 |
| `onboardingSummaryDigestSri` | no | string, up to 256 |

The country attributes do not prove a legal domicile.

## User Agent

| Attribute | Required | Type and limits |
| --- | --- | --- |
| `version` | yes | string, 1 to 64 |
| `build` | no | string, 1 to 128 |

There is no `id`: the issuer's DID identifies the software product line.

## Badge

| Attribute | Required | Type and limits |
| --- | --- | --- |
| `badgeNumber` | yes | string, 1 to 256, unique per issuer |
| `name` | yes | string, 1 to 256 |
| `photo` | no | `data:image/png` or `jpeg` in base64, up to 262144 |
| `title` | no | string, 1 to 128 |
| `department` | no | string, 1 to 128 |
| `email` | no | e-mail address with a lower-case domain, up to 254; the issuer verifies control |
| `phoneNumber` | no | E.164 number, up to 16; the issuer verifies control |
| `birthDate` | no | integer `YYYYMMDD` |
| `biometricPattern` | no | base64, up to 262144 |
| `biometricPatternScheme` | if `biometricPattern` | string, 1 to 128 |

Badge attributes are facts, not authorizations. E-mail and phone are only as reliable as the issuer. Disclose as little as needed.
