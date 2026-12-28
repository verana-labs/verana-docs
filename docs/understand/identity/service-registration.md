---
title: Service registration
description: "Register an identifier once, let everything else reference it, and rotate it without losing your accreditations."
sidebar_position: 2
---

# Service registration

Each identifier that a corporation, an ecosystem or an accreditation uses is registered on the [registry](../network/verifiable-public-registry.md) once. That record is the verifiable service entry. Corporations, ecosystems, accreditations and credential records all point to the entry, not to the identifier text.

Think of a company number. Contracts refer to the company, and the company can change its trading name without signing every contract again.

```mermaid
flowchart TB
  VS["Verifiable service entry: one identifier"]
  CO["Corporation"] -->|owns| VS
  CO -->|presents itself through| VS
  EC["Ecosystem"] -->|uses as its identity| VS
  AC["Accreditation entries"] --> VS
  DI["Credential digests"] --> VS
  VS -.->|optional| ACC["VS account: signs its registry transactions"]
```

## Registered once, owned by one

- An identifier belongs to one entry at a time. An entry belongs to one corporation for good.
- Registration costs a non-refundable creation fee.
- Entries are never removed.
- Registration is a declaration. The registry does not check that you control the identifier. Trust comes from the credentials the service presents.
- A corporation that is [barred](../ecosystems/sanctions.md) cannot register a new entry.

An entry can exist with no accreditation at all. A company's own identifier is often like that.

## The VS account and its budget

Software that runs a service needs a key to sign registry transactions. You do not give it your corporation's keys. You name a VS account on the entry and decide what it may do.

You choose:

- which actions it may sign, for example recording an issued credential or validating an applicant;
- how much it may spend on those actions, in total or per period;
- how much of its transaction fees the corporation pays, per period.

Only the VS account can record credential exchanges for the entry. An entry without one cannot record them. One account can serve several entries of the same corporation, never entries of two corporations.

A [delegate](../ecosystems/corporations-and-delegates.md) or the corporation itself can set, change or clear the account. A limit you do not set is not there, so set a budget.

## Reserving the next identifier

An identifier can stop being usable. A key leaks, or you move to a new domain. So an entry can reserve its next identifier in advance. The reserved string belongs to your entry, has no standing yet, and no one else can take it. Reserving it costs a creation fee. You can release it later.

## Rotation

Rotation swaps the current identifier and the reserved one. Only the corporation can do it, through a proposal. A delegate cannot.

```mermaid
sequenceDiagram
  participant C as Corporation
  participant R as Registry
  participant V as Verifiers
  C->>R: reserve the next identifier
  C->>R: rotate, choosing a transition window
  R-->>V: the change is announced
  Note over V: during the window, older credentials with the former identifier still count
  Note over V: after the window, only the new identifier counts
```

The transition window is the time during which the former identifier is still accepted for credentials that were issued under it. You can set it up to a maximum fixed by the network, which is also the default. Set it to zero when a key was compromised.

What changes and what stays:

- Accreditations, fees and deposits stay where they are. Nothing is validated again.
- Credentials that name the former identifier are issued again during the window.
- Keep the former identity document reachable until the window ends, so that old signatures can still be checked.
- An accreditation can still be revoked if the ecosystem's rules tie it to a specific identifier.

## Moving an ecosystem to another entry

An ecosystem uses one of its corporation's entries as its identity. It can move to another entry of the same corporation. This works like a rotation, with a transition window. The ecosystem then signs its schema credentials again under the new identifier.

## Next

- [Verifiable services](./verifiable-services.md)
- How to do it: [Register a verifiable service](../../build/ecosystems/14-register-a-verifiable-service.md).
- Specification: [VPR, Verifiable Service module](https://verana-labs.github.io/verifiable-trust-vpr-spec/#verifiable-service-module).
