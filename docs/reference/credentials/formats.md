---
title: Credential formats
description: "The four containers with examples, the schema declaration values and the schema identifiers."
sidebar_position: 2
---

# Credential formats

Each schema declares one container. See [the concept page](../../understand/identity/verifiable-trust-credentials.md) for how to choose. The examples are from the [Verifiable Trust specification](https://verana-labs.github.io/verifiable-trust-spec/#vt-cred-verifiable-trust-credential).

## Schema declaration

| Attribute | Values | Can change |
| --- | --- | --- |
| `subject_kind` | `SERVICE`, `PERSON` | no |
| `presentation_mode` (service schemas only) | `PUBLIC`, `ON_REQUEST`, `ON_APPROVAL` | no |
| `credential_format` | `W3C_JSONLD`, `ANONCREDS`, `SD_JWT`, `MDOC` | no |
| `credential_anchoring` | `NO_DIGEST`, `DIGEST`, `REVOCABLE_DIGEST` | no |
| `presentation_validity_period` | seconds, 0 or null for none | yes |

- `PUBLIC` credentials are published in the holder's DID Document and never presented another way. `ON_REQUEST` credentials are presented automatically to an authorized verifier. `ON_APPROVAL` credentials need the approval of the service controller for each request.
- `PUBLIC` requires `W3C_JSONLD`.
- `W3C_JSONLD` requires `DIGEST` or `REVOCABLE_DIGEST`. `ANONCREDS` requires `NO_DIGEST`. `SD_JWT` allows any anchoring value. `MDOC` requires `NO_DIGEST`, issuance fees of 0 and a `PERSON` schema in this version.

## Schema identifiers

A credential schema of a registry is identified as `vpr:verana:<vpr id>:cs:<id>`. The `<vpr id>` is fixed when a registry starts and does not change when the chain restarts under another chain id. An identifier resolves through the registry list of the wallet or service.

## Schema credential (VTJSC)

The ecosystem signs a JSON Schema credential for each schema.

```json
{
  "@context": [
    "https://www.w3.org/ns/credentials/v2"
  ],
  "id": "https://example/vtjsc.json",
  "type": ["VerifiableCredential", "JsonSchemaCredential", "VerifiableTrustJsonSchemaCredential"],
  "issuer": "did:example:ecosystem",

  "credentialSchema": {
    "id": "https://www.w3.org/ns/credentials/json-schema/v2.json",
    "type": "JsonSchema",
    "digestSRI": "sha384-S57yQDg1MTzF56Oi9DbSQ14u7jBy0RDdx0YbeV7shwhCS88G8SCXeFq82PafhCrW"
  },

  "credentialSubject": {
    "id": "vpr:verana:vna-mainnet:cs:12345678",
    "type": "JsonSchema",
    "jsonSchema": {
      "$ref": "vpr:verana:vna-mainnet:cs:12345678"
    },
    "digestSRI": "sha384-ABCSGyugst67rs67rdbugsy0RDdx0YbeV7shwhCS88G8SCXeFq82PafhCeZabcde"
  }
}
```

The signed credential also carries a Data Integrity proof.

## W3C Verifiable Credential

```json
{
  "@context": [
    "https://www.w3.org/ns/credentials/v2"
  ],
  "id": "urn:uuid:7f3c9a2e-9c8e-4f6e-9c0b-1e3f2d8a91ab",
  "validFrom": "2010-01-01T19:23:24Z",
  "validUntil": "2020-01-01T19:23:24Z",
  "type": [
    "VerifiableCredential",
    "VerifiableTrustCredential",
    "ExampleCredential"
  ],
  "issuer": "did:example:authorized-issuer",
  "credentialSubject": {
    "id": "did:example:holder",
    "exampleClaim": "schema-defined attributes follow"
  },
  "credentialSchema": {
    "id": "https://example/vtjsc.json",
    "type": "JsonSchemaCredential"
  }
}
```

The issued credential also carries a `DataIntegrityProof`. The digest of a W3C credential covers the whole credential with its proof: JCS, then the schema's digest algorithm (`sha384` or `sha512`), then base64 with padding.

## AnonCreds

The ecosystem publishes one AnonCreds schema per credential schema, and each issuer publishes a credential definition on it. The holder never shows the signed credential, only a proof derived from it.

```json
{
  "issuerId": "did:example:ecosystem",
  "name": "gov-id",
  "version": "1.0",
  "attrNames": [
    "birthDate",
    "documentNumber",
    "documentType",
    "firstName",
    "lastName",
    "nationality"
  ]
}
```

## SD-JWT VC

The `vct` Type Metadata points to the schema credential.

```json
{
  "vct": "https://ecosystem.example/vt/vct/42",
  "name": "ExampleCredential",
  "relatedJsonSchemaCredentialId": "https://ecosystem.example/vt/schemas-example-jsc.json",
  "display": [{ "locale": "en", "name": "ExampleCredential" }],
  "claims": [{ "path": ["firstName"] }, { "path": ["lastName"] }]
}
```

The digest of an SD-JWT credential covers the issuer-signed JWT in compact form, without disclosures.

## ISO mdoc

Claims sit in one namespace per schema. A second namespace, `io.verana.vt`, names the schema credential.

```
{
  "vpr:verana:vna-mainnet:cs:42": {
    "firstName": "Alice",
    "lastName": "Example",
    "countryOfResidence": "CH"
  },
  "io.verana.vt": {
    "relatedJsonSchemaCredentialId": "https://ecosystem.example/vt/schemas-example-jsc.json"
  }
}
```

mdoc credentials are issued over OpenID4VCI and presented over OpenID4VP or the Digital Credentials API only.
