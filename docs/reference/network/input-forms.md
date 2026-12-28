---
title: Input forms
description: How to write values in the CLI, proto JSON, amino JSON and REST, and the amino signing rules.
---

# Input forms

How to write each value when you call a v5 node, and how to sign with amino JSON.

## Value forms

"Proto JSON" covers transaction JSON for the CLI, proposal files, `GetTx` over REST and the `msg` attribute of events.

| Value | Amino JSON (sign doc) | Proto JSON | CLI flag | REST query response |
| --- | --- | --- | --- | --- |
| Decimal | 18-digit integer string: `500000000000000000` is 0.5 | Decimal string: `"0.5"`, printed `"0.500000000000000000"` | Decimal: `0.5` | Decimal string |
| `uint64` | Decimal string | Decimal string | Number | Decimal string |
| Accreditation times (`effective_from`, `effective_until`, `credential_valid_until`) and digest `expires` | RFC 3339 UTC | RFC 3339 | RFC 3339 | RFC 3339 |
| Digest bytes (`di` digests, `credential_digest`, `presentation_digest`) | Base64 | Base64 | Hex or base64 | Base64 |
| Duration | Nanosecond integer string | `"3600s"` | Go duration (`1h`) | `"3600s"` |
| Enum | Number | Name | Lower case with hyphens, without the type prefix (`issuer-grantor`, `create-ecosystem`) | Name |

One decimal has two spellings: an integer string in amino, a decimal string everywhere else. Proto JSON reads an integer string as an integer, so `"500000000000000000"` in a proposal file is 5×10^17, not 0.5.

The CLI prints the decimals of `td` queries (parameters, deposits) as 18-digit integers, and the decimals of the gas price query and of accreditations as decimals. REST returns every decimal as a decimal string. Do not copy `veranad q td ... -o json` output into a proposal file. Write the values as decimals.

## Whole seconds

These values take whole seconds. A fraction of a second is refused:

- accreditation times and digest `expires`;
- `vs_account_period`;
- `transition` of an identifier rotation or an ecosystem update;
- `presentation_validity_period` of a credential schema;
- the periods of a delegate authorization and of a sponsorship;
- `acceptance_grace` of a governance framework activation;
- `validity_duration` and `min_interval` of an exchange rate;
- the parameters `vid_rotation_max_transition`, `vs_account_fee_period`, `gf_acceptance_grace_min`, `twap_window` and `unbonding_period`.

The `expiration` of an exchange rate authorization is cut to the second.

## Accepted forms

| Value | Accepted form | Refused examples |
| --- | --- | --- |
| Language (`language`, `doc_language`) | A well-formed BCP 47 tag of at most 17 characters, with `-` between subtags | `en_US` (write `en-US`) |
| `vid`, `reserved_vid` | A DID of at most 512 characters: `did:`, a method name of lower-case letters and digits, `:`, then letters, digits, `.`, `-`, `_`, percent-encodings and `:`, not ending with `:`. No path, query or fragment. Percent-encodings use upper-case hex and never encode a letter, a digit, `.`, `-` or `_` | `DID:web:x`, `did:web:a%2fb`, `https://example.com` |
| `doc_url` | An RFC 3986 URI of at most 512 characters, with no fragment, with the scheme `https` (with a host) or `ipfs` in lower case | `http://` URLs, spaces, raw non-ASCII characters |
| `doc_digest_sri` | Exactly one hash expression: `sha384-` or `sha512-`, then the padded standard base64 of a digest of that length (64 or 88 characters) | `sha256`, two expressions, options (`?...`), URL-safe base64 |
| `onboarding_summary_digest` | `<algorithm>-<base64>`, where the algorithm is the `digest_algorithm` of the schema (`sha384` or `sha512`) | Another algorithm |
| Digest bytes | 48 bytes for `sha384`, 64 for `sha512` | |

## JSON schema of a credential schema

- The root `$schema` is exactly `https://json-schema.org/draft/2020-12/schema`, and the schema is valid for that draft.
- No object below the root has a `$id` or `$schema` member with a string value.
- Every `$ref`, `$dynamicRef` and `$recursiveRef` starts with `#`. The registry fetches nothing.
- The registry sets `$id` to `vpr:verana:<vpr_id>:cs:<id>`, whatever you submit, and stores the schema canonicalized (RFC 8785).
- The size is at most `credential_schema_schema_max_size` bytes.

The full list of rules is in the [specification](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-cs-msg-1-create-credential-schema).

## Sign with amino JSON

Use the converters of `@verana-labs/verana-types`: `createVeranaRegistry` and `createVeranaAminoTypes`, from the package index or `@verana-labs/verana-types/signing`. They cover every message, the council messages carried in proposals, and the group messages that a corporation or the council sends. The group create messages have no converter, because `MsgCreateCorporation` creates the group.

If you write your own converters, follow these rules:

- Omit zero values, empty strings and empty lists. There are exceptions:
  - `params` and `description` are always present.
  - `members` of `MsgCreateCorporation` is `null` when empty.
  - Decimals and durations that cannot be null are signed as `"0"` when unset: `percent`, the fee discounts of `MsgValidateOnboarding`, the decimal and duration parameters, `acceptance_grace` and `validity_duration`.
- `uint64` is a decimal string. `uint32` and enums are numbers.
- A `rate_scale` in an exchange rate update or rescale is signed with `rate_scale_set: true`. A scale of 0 signs as `rate_scale_set` alone.
- Durations are nanosecond strings. Timestamps are RFC 3339 UTC without trailing zeros in the fraction.
- Bytes are base64. Coins are `{"amount", "denom"}`.
- Decimals are 18-digit integer strings.

A wrong sign document is refused with code 4 (signature verification failed).

In TypeScript, every 64-bit integer field is a `Long`. Build a `uint64` with `Long.fromString(value, true)`, not from a `number`.

## Amino type names

A message is registered as `verana/x/<module>/<name>`. The name is the message name, except for the messages below. Ledger signs amino JSON only for type names of at most 39 characters.

| Message | Amino type name |
| --- | --- |
| `MsgSetAccreditationEffectiveUntil` (`ac`) | `verana/x/ac/MsgSetEffectiveUntil` |
| `MsgSlashParticipationTrustDeposit` (`ac`) | `verana/x/ac/MsgSlashParticipation` |
| `MsgSetParticipationExclusion` (`ac`) | `verana/x/ac/MsgSetExclusion` |
| `MsgWithdrawOnboardingRequest` (`ac`) | `verana/x/ac/MsgWithdrawOnboarding` |
| `MsgRecordCredentialIssuance` (`ac`) | `verana/x/ac/MsgRecordIssuance` |
| `MsgRecordCredentialPresentation` (`ac`) | `verana/x/ac/MsgRecordPresentation` |
| `MsgGrantDelegateAuthorization` (`de`) | `verana/x/de/MsgGrantDelegateAuthz` |
| `MsgRevokeDelegateAuthorization` (`de`) | `verana/x/de/MsgRevokeDelegateAuthz` |
| `MsgAddGovernanceFrameworkDocument` (`gf`) | `verana/x/gf/MsgAddGFDocument` |
| `MsgIncreaseActiveGovernanceFrameworkVersion` (`gf`) | `verana/x/gf/MsgIncreaseActiveGFVersion` |
| `MsgAcceptGovernanceFrameworkVersion` (`gf`) | `verana/x/gf/MsgAcceptGFVersion` |
| `MsgAcceptCorporationGovernanceFramework` (`gf`) | `verana/x/gf/MsgAcceptCorporationGF` |
| `MsgRegisterVerifiableService` (`vs`) | `verana/x/vs/MsgRegisterVS` |
| `MsgRotateVerifiableIdentifier` (`vs`) | `verana/x/vs/MsgRotateVID` |
| `MsgGrantExchangeRateAuthorization` (`xr`) | `verana/x/xr/MsgGrantXrAuthz` |
| `MsgRevokeExchangeRateAuthorization` (`xr`) | `verana/x/xr/MsgRevokeXrAuthz` |
