---
title: "Find an ecosystem to join"
description: "Choose the ecosystem, the credential schema and the way in for your service."
sidebar_position: 40
persona: vs-builder
surface: indexer
verified_on: pending
---

# Find an ecosystem to join

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

An ecosystem owns credential schemas and decides who may issue and verify them. To act under a schema, your service needs the right accreditation, or the schema must be open.

## Goal

You know the schema id, the role you want and how to get it.

## Prerequisites

- A [trusted service](./23-check-trusted.md).

## Steps

### 1. Find the schema

Search the indexer for ecosystems and their schemas. See the [indexer reference](../../reference/indexer/index.md) and [discovery](../../understand/discovery/index.md).

### 2. Read its modes

Each schema states how to join for issuers, verifiers and holders.

| Mode | For | How you join |
|---|---|---|
| `OPEN` | Issuers, verifiers | No accreditation needed. You may [create your own](./41-join-open-schema.md) |
| `CREDENTIAL` | Verifiers only | Your service holds a credential of a schema that this schema lists. You may [create your own accreditation](./41-join-open-schema.md) |
| `ECOSYSTEM_ONBOARDING_PROCESS` | Issuers, verifiers | [Onboarding](./42-join-onboarding-process.md) with the ecosystem |
| `GRANTOR_ONBOARDING_PROCESS` | Issuers, verifiers | [Onboarding](./42-join-onboarding-process.md) with a grantor |
| `ISSUER_ONBOARDING_PROCESS` | Holders | [Onboarding](./42-join-onboarding-process.md) with an issuer |
| `NO_ONBOARDING_PROCESS` | Holders | Nothing to do |

### 3. Accept the governance framework

Your corporation accepts the governance framework of the ecosystem before it acts there. See [join an ecosystem](../ecosystems/35-join-an-ecosystem.md).

## Verify

You have the schema id, the role and, for onboarding, the accreditation of the validator.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| A flow is blocked with `EGF_ACCEPTANCE` | The framework was not accepted | Step 3 |
| A flow is blocked with `BARRED` | A sanction applies to your corporation or participation | See [sanctions](../ecosystems/45-sanctions.md) |

## Next

- [Join an open schema](./41-join-open-schema.md) or [an onboarding process](./42-join-onboarding-process.md)
