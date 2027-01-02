---
title: Identity schemas for your sector
description: "Publish organisation or person schemas for a sector or a country, and reuse the essential credential schemas where they fit."
sidebar_position: 60
persona: ecosystem-builder
surface: cli
verified_on: pending
---

# Identity schemas for your sector

The essential credential schemas answer two questions: what is this service, and who operates it. A sector or a country has more: is this company registered with the chamber, is this person a licensed professional. Those are ordinary ecosystems with ordinary schemas. What makes them identity schemas is who is accredited to issue them and what verifiers accept.

## Goal

Choose between reusing the essential schemas and publishing your own, and set up an identity ecosystem.

## Prerequisites

- The [ecosystem guides](./index.md) up to [root accreditation](./31-root-accreditation-and-grantors.md).

## Steps

### 1. Know the essential credential schemas

The VT specification defines five: Service, Organization, Persona, UserAgent and Badge. An ecosystem that serves as the essential credential schema ecosystem provides at least one of them, and at most one per kind. Resolvers recognise each by the digest of its schema (computed without the `$id`), so an essential schema must be exactly the published one. The specification also fixes the declaration of each:

| Kind | Issuer mode | Holder mode | Subject, presentation, format, anchoring |
|---|---|---|---|
| Service | OPEN | no onboarding | SERVICE, PUBLIC, W3C, DIGEST |
| Organization, Persona | not OPEN | no onboarding | SERVICE, PUBLIC, W3C, REVOCABLE_DIGEST (must carry `validUntil`) |
| UserAgent | not OPEN | no onboarding | SERVICE, ON_REQUEST, AnonCreds, NO_DIGEST; verifier OPEN, validity 0, verification fees 0 |
| Badge | OPEN | no onboarding | PERSON, AnonCreds, NO_DIGEST |

Get the schema files and their reference digests from the [VT specification](https://verana-labs.github.io/verifiable-trust-spec/#ecs-essential-credential-schemas).

### 2. Publish your own schemas

For a business registry credential, a professional licence or a citizen credential:

1. The authority creates the [ecosystem](./20-create-ecosystem.md).
2. It defines the [schema](./30-credential-schemas.md). Choose SERVICE for a company's service, PERSON for a person, and the presentation and anchoring to match the privacy you need.
3. It [accredits](./31-root-accreditation-and-grantors.md) issuers: itself, or regional offices as grantors and local offices as issuers.
4. Verifiers often join in open mode and request the credential.
5. Publish the [VTJSCs](./21-ecosystem-anchor.md).

A business registry accredited in the essential schema ecosystem can also issue Organization credentials in its country.

## Verify

Read your schema with `veranad query cs get-schema <schema-id> "${Q[@]}"` and compare its declaration with the table above.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| a resolver does not treat your schema as essential | the schema differs from the published one, or the declaration does not match | use the published schema and declaration |

## In the frontend

The draft describes schema templates for the essential credential schemas in the new schema wizard.

## Next

- Understand: [essential credential schemas](../../understand/identity/essential-credential-schemas.md).
- Spec: [essential credential schemas](https://verana-labs.github.io/verifiable-trust-spec/#ecs-essential-credential-schemas).
