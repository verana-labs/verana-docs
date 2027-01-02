---
title: Ecosystems and governance frameworks
description: "What an ecosystem is, who controls it, and who must accept which framework."
sidebar_position: 1
---

# Ecosystems and governance frameworks

An ecosystem is a domain of trust with an owner. A certification body that certifies quality systems is one. A brand that names its authorised repairers is another. On the registry, one corporation controls the ecosystem. The ecosystem has an identifier, a governance framework, credential schemas and the accreditations under them.

```mermaid
flowchart TB
  C["Controlling corporation"] -->|controls| E["Ecosystem"]
  E --> ID["Registered identifier"]
  E --> GF["Governance framework<br/>versions and documents"]
  E --> S1["Credential schema A"]
  E --> S2["Credential schema B"]
  S1 --> T["Accreditations"]
```

## The controller

The controlling corporation creates the ecosystem, publishes its framework, defines schemas and creates the root accreditation of each schema. It decides through its own group. The network council plays no part in an ecosystem's decisions.

One corporation can control several ecosystems. It can also take part in ecosystems that others control. An ecosystem can be archived. Archiving only hides it from lists of active entries. It blocks nothing.

## The three levels of frameworks

A governance framework is a set of written rules. There are three levels.

| Framework | Written by | Who must accept it | When |
|---|---|---|---|
| Network | the council | every corporation | when the corporation is created, then each new version |
| Ecosystem | the controlling corporation | every other corporation that acts in the ecosystem | before its first act there, then each new version |
| Corporation | the corporation itself | each of its delegates | before the delegate uses its authorisation, then each new version |

The network framework binds everyone. Each ecosystem writes its own rules inside those limits.

A corporation does not accept its own framework, and the controller accepts nothing in its own ecosystem. A service account that runs a corporation's software does not accept the corporation framework either.

## Versions and grace period

The registry holds each framework as numbered versions. Each version has documents, one per language, with their address and a digest, so nobody can change a published text unnoticed. A new version is prepared first and then activated.

Activation opens a grace period. During it, parties that accepted an earlier version keep acting. After it, a party that has not accepted the new version is blocked until it does. The network sets a minimum grace period, 30 days by default.

```mermaid
sequenceDiagram
  participant E as Ecosystem controller
  participant R as Registry
  participant P as Participant
  E->>R: add the documents of version 2
  E->>R: activate version 2 with a grace period
  Note over R,P: version 1 acceptance still works
  P->>R: accept version 2
  Note over R,P: after the grace period, only version 2 counts
```

Two exits stay open even if you have not accepted an ecosystem framework. You can withdraw a pending request and get your money back. You can revoke your own accreditation and leave. Both still need your acceptance of the network framework.

## Where next

- [Credential schemas](./credential-schemas.md)
- [Network governance](../network/network-governance.md)
- Build: [Create an ecosystem](../../build/ecosystems/20-create-ecosystem.md)
- Specification: [Governance framework acceptance checks](https://verana-labs.github.io/verifiable-trust-vpr-spec/#gf-check-governance-framework-acceptance-checks)
