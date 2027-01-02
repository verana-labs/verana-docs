---
title: Specifications
description: The normative documents behind the v5 docs, their status, and the external standards they use.
---

# Specifications

These pages explain and guide. The specifications decide. When a page here and a specification disagree, the specification wins.

The v5 documents are drafts of the next version. No public v5 network exists yet.

## Verana v5

| Specification | Scope | Status | Where |
| --- | --- | --- | --- |
| Verifiable Trust v5 | Verifiable services and user agents, credentials, essential credential schemas, trust resolution | published draft | [verifiable-trust-spec](https://verana-labs.github.io/verifiable-trust-spec/) |
| DIDComm v2 binding | How the Verifiable Trust protocol runs over DIDComm | published draft | [didcomm-v2](https://verana-labs.github.io/verifiable-trust-spec/bindings/v5/didcomm-v2/) |
| Verifiable Public Registry v5 | The registry data model, methods and queries | published draft | [verifiable-trust-vpr-spec](https://verana-labs.github.io/verifiable-trust-vpr-spec/) |
| Indexer v5 | Indexing, trust evaluation, queries, streams, TRQP | published draft | [verana-spec, v5/verana-indexer](https://github.com/verana-labs/verana-spec/blob/main/v5/verana-indexer/spec.md) |
| Frontend v5 | The web application | published draft | [verana-spec, v5/verana-frontend](https://github.com/verana-labs/verana-spec/blob/main/v5/verana-frontend/spec.md) |
| Verifiable Service Hosting Provider v5 | Hosting services for customers | published draft | [verana-spec, v5/hosting-provider](https://github.com/verana-labs/verana-spec/blob/main/v5/hosting-provider/spec.md) |
| VS Agent v5 | Software that runs a verifiable service | published draft | [verana-spec, v5/vs-agent](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md) |
| Verana Graph v5 | Search and traversal over indexed data | open pull request | [verana-spec #154](https://github.com/verana-labs/verana-spec/pull/154) |
| Verana MCP server v5 | The v5 registry as tools for AI agents | open pull request | [verana-spec #166](https://github.com/verana-labs/verana-spec/pull/166) |

An open pull request is a draft that can still change.

## External standards

| Standard | Used for |
| --- | --- |
| [DID Core](https://www.w3.org/TR/did-core/) | Identifiers and DID Documents |
| [did:web](https://w3c-ccg.github.io/did-method-web/), [did:webvh](https://identity.foundation/didwebvh/v1.0/) | The two allowed DID methods for services |
| [Linked VP](https://identity.foundation/linked-vp/) | Publishing credentials in a DID Document |
| [DIDComm Messaging v2](https://identity.foundation/didcomm-messaging/spec/) | Trusted channels |
| [VC Data Model 2.0](https://www.w3.org/TR/vc-data-model-2.0/) | W3C credentials |
| [VC Data Integrity](https://www.w3.org/TR/vc-data-integrity/), [EdDSA cryptosuites](https://www.w3.org/TR/vc-di-eddsa/), [quantum-resistant cryptosuites](https://www.w3.org/TR/vc-di-quantum-resistant/) | Proofs on W3C credentials |
| [FIPS 204](https://csrc.nist.gov/pubs/fips/204/final) | ML-DSA signatures |
| [RFC 8785](https://www.rfc-editor.org/rfc/rfc8785) | JSON canonicalization for digests |
| [JSON Schema 2020-12](https://json-schema.org/draft/2020-12/schema) | Credential schemas |
| [AnonCreds](https://anoncreds.github.io/anoncreds-spec/) | AnonCreds credentials |
| [SD-JWT VC](https://datatracker.ietf.org/doc/html/draft-ietf-oauth-sd-jwt-vc-19), [Token Status List](https://datatracker.ietf.org/doc/html/draft-ietf-oauth-status-list-21) | SD-JWT credentials and status lists |
| [ISO/IEC 18013-5](https://www.iso.org/standard/69084.html) | mdoc credentials |
| [OpenID4VCI](https://openid.net/specs/openid-4-verifiable-credential-issuance-1_0.html), [OpenID4VP](https://openid.net/specs/openid-4-verifiable-presentations-1_0.html) | OpenID issuance and presentation |
| [Trust Spanning Protocol](https://trustoverip.github.io/tswg-tsp-specification/) | Definition of a verifiable identifier |
| [TRQP](https://trustoverip.github.io/tswg-trust-registry-protocol/approved/) | Trust registry queries |

## How the docs cite them

Requirement identifiers appear as the specifications write them, for example `VS-REQ-3`, `TR-4` or `MOD-VS-MSG-3`.

## Versions

| Docs version | Specifications | Network |
| --- | --- | --- |
| v4 | Verifiable Trust v4, VPR v4, component specs under `v4/` | v4 networks |
| v5 (unreleased) | The drafts above | none yet |
