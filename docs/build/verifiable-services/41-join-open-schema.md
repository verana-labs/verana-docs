---
title: "Join an open schema"
description: "Create your own issuer or verifier accreditation when the schema allows it."
sidebar_position: 41
persona: vs-builder
surface: frontend
verified_on: pending
---

# Join an open schema

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

An open schema lets a service register itself, with no validator. You make this registry transaction with your corporation, not through the agent.

## Goal

An active accreditation of your service under the schema.

## Prerequisites

- A schema whose issuer mode is `OPEN`, or whose verifier mode is `OPEN` or `CREDENTIAL`.
- Under `CREDENTIAL`, your service holds a credential of one of the schemas that the schema lists.
- An active root accreditation of the ecosystem for that schema.
- The governance framework is [accepted](../ecosystems/35-join-an-ecosystem.md).

## Steps

### 1. Create the accreditation

Self Create Accreditation takes the role (`ISSUER` or `VERIFIER`), the validator accreditation (the root), the id of your service entry, and optionally the dates and the fees. Validation fees and verification fees are 0 for a verifier. Follow [join an ecosystem](../ecosystems/35-join-an-ecosystem.md).

This step is optional for an open role: a service can act under its service entry alone. An entry of its own lets you set your own fees and period.

### 2. Let the agent use it

Nothing to configure. The agent reads the change from the registry. A flow blocked with `NO_ACCREDITATION` retries by itself.

## Verify

The accreditation shows in the indexer for your service.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| The transaction fails | The role or mode does not allow self creation | Use [onboarding](./42-join-onboarding-process.md) |
| A flow stays blocked | The VS account lacks a message type | See [the VS account](./19-register-the-service.md) |

## Next

- [Issue](./60-issue.md) or [verify](./70-verify.md)
