---
title: "Public endpoints"
description: "What a peer, resolver or wallet reads from a tenant without authentication."
sidebar_position: 2
persona: operator
surface: admin-api
verified_on: pending
---

# Public endpoints

:::info Draft
This page follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

Every tenant is served on a host of its own. The agent finds the tenant from the request host and answers `404` for a host it does not serve, and for undefined paths and features that are off.

## Paths

| Path | Content |
|---|---|
| `/.well-known/did.json` | DID Document (`Cache-Control: no-cache`) |
| `/.well-known/did.jsonl` | DID log, with `did:webvh` |
| Endpoints of `LinkedVerifiablePresentation` entries | Presented credentials and VTJSCs |
| The `id` URL of each VTJSC | VTJSC of an ecosystem schema |
| `/vt/vct/{credentialSchemaId}` | SD-JWT VC Type Metadata |
| `<CredentialStatusList base>/{listId}` | Status list token (`application/statuslist+jwt`) |
| `/resources/{resourceId}` | AnonCreds objects with `did:webvh` |
| Short URL of an invitation | The invitation, while it can be accepted |
| `/.well-known/openid-credential-issuer`, `/oid4vci/`, `/oid4vp/` | OpenID4VC, when on |
| URL of an `EcosystemOnboardingService` entry | Onboarding offer (`Cache-Control: max-age=60`) |
| `DIDCommMessaging` endpoint | `https` `POST` or `wss` messages |
| `{base}/v5/descriptor` | Descriptor of the address (`max-age=60`, any origin) |
| `/application/v5/tenants/{tenantId}/…` | Application interface, only while `public` is `true` in `application-access`. Needs an application key |

The installation object lists the open paths (`openPaths`) that must stay reachable if other software shuts a tenant.

## DID Document service entries

| `type` | Present |
|---|---|
| `DIDCommMessaging` | Always, `accept` `["didcomm/v2"]` |
| `LinkedVerifiablePresentation` | Per published credential and VTJSC |
| `VsAgentAdminAPI` | Active tenants, unless the administration interface is closed |
| `EcosystemOnboardingService` | Per onboarding offer, fragment `#obs-<validatorAccreditationId>` |
| `CredentialStatusList` | While issued credentials reference status lists |
| `OID4VCI`, `OpenId4VpVerifier` | While OpenID4VC is on |
| `HostingProvider` | Active tenant activated with a provider entry |
| `VerifiableServiceHostingProvider` | When declared by the owner |
| `AnonCredsRegistry` or `#files` | Per DID method |
| Declared by the owner | Any other type you add |

Fragments of essential credentials: `#vpr-schemas-service-vtc-vp`, `#vpr-schemas-org-vtc-vp`, `#vpr-schemas-persona-vtc-vp`.

A tenant that is rotated serves former identifiers until the end of their transition window.

A `prepared` tenant serves only its DID Document and DID log. While a service entry of its corporation reserves its identifier, that document carries the credentials of the service as Linked VPs. See [move to another installation](../../build/verifiable-services/105-rotate-identifier.md#move).
