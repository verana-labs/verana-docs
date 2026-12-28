---
title: The accreditation tree
description: "Roles, the tree behind a schema, the states of an accreditation, and what happens when a branch ends."
sidebar_position: 3
---

# The accreditation tree

An accreditation is the registry's record that a service holds a role for a schema. It names the service, the schema, the role, the entry above it that validated it, and a time window. All accreditations of a schema form a tree.

```mermaid
flowchart TB
  R["Root: the ecosystem"] --> IG["Issuer grantor"]
  R --> VG["Verifier grantor"]
  R --> I0["Issuer validated by the ecosystem"]
  IG --> I1["Issuer"] --> H1["Holder"]
  VG --> V1["Verifier"]
```

The schema's modes decide which of these paths exist.

## Roles

| Role | What it allows |
|---|---|
| Ecosystem (root) | Represents the ecosystem for the schema. Validates grantors, or issuers and verifiers directly. Receives a fee on every paid exchange. |
| Issuer grantor, verifier grantor | Validates issuers or verifiers for the ecosystem. |
| Issuer | May issue credentials of the schema. |
| Verifier | May request presentations of credentials of the schema. |
| Holder | The relationship an issuer validated with a service. It limits the trust in the credentials issued to that service. |

A schema has at most one active root at a time, and may have one successor waiting.

## States

```mermaid
stateDiagram-v2
  [*] --> Pending: onboarding started
  [*] --> Future: root or self-created, starting later
  [*] --> Active: root or self-created, starting now
  Pending --> Active: validated
  Pending --> [*]: withdrawn
  Future --> Active: start date reached
  Future --> Revoked: revoked
  Active --> Expired: end date reached
  Active --> Revoked: revoked
  Expired --> [*]
  Revoked --> [*]
```

- **Pending.** The onboarding process runs. A first request gives no rights yet. An entry under renewal keeps its rights until its end date.
- **Future.** Validated, but the window has not started.
- **Active.** Inside its window, and neither the service in that role nor its corporation is barred. See [Sanctions](./sanctions.md).
- **Expired or revoked.** The entry is deleted from the registry. The history stays in the transactions, and indexers serve it.

An entry can be revoked by its owner, by the controlling ecosystem, or by an active validator above it in its branch.

## Several entries for one participation

A participation is one service, in one schema, in one role. It can hold several entries: with different validators, or one after another in time. Under the same validator it holds at most the current entry and one successor, and their windows do not overlap. The network also limits the total per participation, 8 by default.

A sanction applies to the participation, so it covers all its entries. See [Trust deposit and reputation](./trust-deposit-and-reputation.md).

## When an entry above ends

Entries below keep their own window. They are not deleted with the entry above. But some things stop:

- The entries it validated cannot be renewed, because their validator must still exist and be active.
- Validators higher up lose their power over entries below the missing link. The ecosystem controller keeps its power to revoke and slash them.
- Fees stop climbing at the missing link. The current root still receives its share.

Think of a distributor that loses its licence. Its resellers keep their signed contracts until the end date, but the distributor cannot renew them.

An exclusion is different. It also removes trust from everything below the excluded party. See [Sanctions](./sanctions.md).

## Where next

- [Onboarding processes](./onboarding-processes.md)
- Build: [Root accreditation and grantors](../../build/ecosystems/31-root-accreditation-and-grantors.md)
- Specification: [Accreditation](https://verana-labs.github.io/verifiable-trust-vpr-spec/#accreditation)
