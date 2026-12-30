---
title: The participant tree and accreditation
description: "Roles, the tree of accreditations behind a schema, effective windows, and what an accreditation proves."
sidebar_position: 4
---

# The participant tree and accreditation

For every credential schema the registry keeps a tree. At the root sits the ecosystem. Below it, the parties the ecosystem has recognised: grantors that onboard others, issuers, verifiers, and for some schemas the holders. Each node is a participant entry, the registry's record of one accreditation: this corporation, with this DID, holds this role for this schema, validated by that parent, from this date to that date.

```mermaid
flowchart TB
  R[Ecosystem<br/>root participant] --> IG[Issuer grantor]
  R --> VG[Verifier grantor]
  R --> I0[Issuer<br/>validated by the ecosystem]
  IG --> I1[Issuer] --> H1[Holder]
  IG --> I2[Issuer]
  VG --> V1[Verifier]
  VG --> V2[Verifier]
```

## Roles

| Role | What the accreditation allows |
|---|---|
| Ecosystem | The root of the schema's tree: validates grantors, or issuers and verifiers directly, and sets the fees at the root. |
| Issuer grantor, verifier grantor | Ecosystem operators that validate issuers (or verifiers) on the ecosystem's behalf, each with their own branch of the tree and their own fees. |
| Issuer | May issue credentials of the schema. Wallets refuse offers from anyone else. |
| Verifier | May request presentation of credentials of the schema. Wallets refuse requests from anyone else. |
| Holder | Holds a credential of the schema. Present only when the schema's holder mode requires it; then the holder obtains its entry from an issuer through an onboarding process, and the issuer can revoke it. This is how a credential issued to a service is revoked. |

The audience word for a participant entry is an accreditation. The word participant is kept where the protocol uses it.

## What an entry carries

An accreditation is about a DID, owned by a corporation. It has an effective window, the dates between which it counts; before the start it is future, after the end it is expired. It can be revoked by a validator above it in the tree, by the corporation that controls the ecosystem, or by its owner. It can be slashed, by a validator above it or by the ecosystem, when its owner breaks the governance framework. It records the fees its holder charges those below it, and the onboarding state while an application is in progress. An entry is active when its window contains now and it is neither revoked nor slashed. Only active entries count.

## What an accreditation proves, and when

Trust resolution asks whether the issuer of a credential held an active issuer accreditation for the schema at the moment the credential was issued. For public W3C credentials that moment is objective, because the credential's digest was anchored on the registry. An accreditation that expires later does not undo what was issued during its window. A revocation or a slash does: the indexer no longer trusts identity credentials issued under a revoked or slashed accreditation. For private credentials (AnonCreds, SD-JWT) the check is made at the present time, and the wallet checked it at reception.

## Changing the tree

The root entry of a tree is created by the ecosystem's controller. Below it, entries are self-created when the mode is open, and obtained through an onboarding process otherwise. An entry obtained through an onboarding process is renewed before it expires, and its validator can set its end date. For a root or self-created entry, the owner sets the end date. A revoked or expired entry keeps its place in history: the indexer keeps it, and the graph keeps it as long as something references it.

## Where next

- [Onboarding processes](./onboarding-processes.md): how an entry goes from applied to validated.
- Build: [Join an ecosystem](../../build/verifiable-services/index.md); [Root participants and grantors](../../build/ecosystems/index.md).
- Try it live: the [Vesta story](https://playground.testnet.verana.network/usecases/vesta) on the playground shows accredited and unaccredited services side by side.
- Specification: VPR v4, Participant data model and the definition of an active participant.
