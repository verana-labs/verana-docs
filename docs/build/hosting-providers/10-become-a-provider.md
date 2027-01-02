---
title: "Become a hosting provider"
description: "What a provider must be, publish and offer before customers can use it."
sidebar_position: 10
persona: operator
surface: admin-api
verified_on: pending
---

# Become a hosting provider

:::info Draft
This page follows the draft [hosting provider v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/hosting-provider/spec.md). No hosting provider software exists yet.
:::

## Goal

Your service is a verifiable service that clients can find, verify and use.

## Prerequisites

- A [trusted verifiable service](../verifiable-services/23-check-trusted.md) of your own.
- Software that hosts services, for example a [multi tenant agent](../verifiable-services/106-multi-tenant.md) with a control plane you build.

## Steps

### 1. Get the provider credential

You publish a `CertifiedHostingProviderCredential` as a Linked Verifiable Presentation. Its schema is for services, public, in the W3C format, with a revocable digest, and without open issuance. An issuer onboarded by the ecosystem or its grantor gives it to you. On a Verana network, the Verana Foundation runs that certification programme. Audits and checks are set by the governance framework of the ecosystem.

Your provider works on one chain only, the chain of its provider credential.

### 2. Declare your interface

Add a `VerifiableServiceHostingProvider` entry to your DID Document. Its `serviceEndpoint` has `uri`, the `https` base URL of your API, and `keys`, the public keys (JWK) that sign your descriptor and statements. These keys are not keys of your identifier: keep them out of the verification methods.

On a VS Agent you add it as a [declared service entry](../verifiable-services/32-endpoints.md).

### 3. Offer the required interface

You must offer the signed descriptor, sign-in, the customer account with its terms, the catalogue, the hosted services and the events. Billing, data downloads, an event stream and tools for AI agents are optional.

Sign your descriptor as a JWS in compact form, with `typ` `vsp-descriptor+jws`, and support `EdDSA` with Ed25519. Publish limits with `registrationTime` of at least 7 days and `closingNotice` of at least 30 days.

### 4. Name yourself in each hosted service

The DID Document of each active hosted service carries a `HostingProvider` entry that points to your entry. With a multi tenant agent, give it as `providerEntry` when you activate the tenant.

### 5. Follow the registry

Activate a service only when an entry names the identifier, the VS account and the customer of your statement. Suspend it with `ENTRY_MISMATCH` when the entry no longer names its VS account. After a rotation of the identifier, keep the service as it is until the transition window ends, then suspend it.

### 6. Plan suspension and closing

While a service is suspended, answer no request to it, but keep its DID Document, published credentials and status lists readable. Closing destroys the keys and is final. Close a service by yourself only after the date you announced.

## Verify

A client can read `GET {base}/v5/provider`, check the signature with a key of your entry, and see your provider credential.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| Clients do not list you | No accepted provider credential, or trust resolution fails | Check both |
| Signature check fails | `kid` is not the thumbprint of a listed key | List the key before you sign with it |

## Next

- [The provider interface](./20-provider-interface.md)
