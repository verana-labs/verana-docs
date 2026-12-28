---
title: The ecosystem builder's path
description: "The order of operations from a corporation to the first accredited issuer, and the decisions to take before you start."
sidebar_position: 0
persona: ecosystem-builder
surface: cli
verified_on: pending
---

# The ecosystem builder's path

An ecosystem is a governance decision before it is a registry entry. This page gives the order of operations and the homework.

```mermaid
flowchart LR
  A[1. Corporation<br/>members, policy, delegates] --> B[2. Ecosystem service<br/>a verifiable service entry and its DID]
  B --> C[3. Ecosystem<br/>governance framework v1]
  C --> D[4. Credential schemas<br/>shape and declaration]
  D --> E[5. Root accreditation<br/>and grantors]
  E --> F[6. Applicants<br/>onboarding processes]
  F --> G[7. Fees, sanctions<br/>and monitoring]
```

## Decide before you start

- **Corporation governance framework.** How your organisation decides and who may sign for it. A corporation cannot be created without one. Publish it at a stable URL (`https` or `ipfs`).
- **Ecosystem governance framework.** Mission, the credentials you govern, who may join in which role and on what evidence, fees, obligations, the sanction schedule and how disputes are handled. Publish it at a stable URL. You register its digest.
- **Schemas.** For each credential: the claims as a JSON Schema and the declaration (who the subject is, the format, the onboarding modes, how it is presented and anchored). Almost all of the declaration is fixed at creation.
- **Tree.** Do you validate every issuer yourself, or accredit grantors who do it for a region or a sector? Are issuer and verifier roles open?
- **Money.** Free, validation fees, or fees per issuance and presentation. A schema is priced in one asset.

## In order

0. [Set up the CLI](./05-get-started.md).
1. [Create a corporation](./10-create-corporation.md). Then set up [delegates](./11-delegates-and-proposals.md) and your [governance acceptances](./12-corporation-governance.md).
2. [Register the verifiable service](./14-register-a-verifiable-service.md) whose identifier will be the ecosystem's.
3. [Create the ecosystem](./20-create-ecosystem.md).
4. [Define credential schemas](./30-credential-schemas.md), and [publish each in the ecosystem DID Document](./21-ecosystem-anchor.md).
5. [Create the root accreditation and grantors](./31-root-accreditation-and-grantors.md).
6. Applicants [join](./35-join-an-ecosystem.md) and you [validate them](./40-validate-applicants.md).
7. [Design the fee model](./41-fee-model.md), and know your [sanctions](./45-sanctions.md).

## Next

- Understand: [ecosystems and governance frameworks](../../understand/ecosystems/ecosystems-and-governance-frameworks.md).
