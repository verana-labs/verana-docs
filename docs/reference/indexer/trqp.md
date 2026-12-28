---
title: TRQP v2
description: "The Trust Registry Query Protocol v2 endpoints of the v5 indexer: authorization, recognition and profile."
---

# TRQP v2

:::info Unreleased
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5) with its open update, [verana-spec #165](https://github.com/verana-labs/verana-spec/pull/165). No v5 indexer release and no public v5 network exist yet.
:::

The indexer answers the [Trust Registry Query Protocol v2](https://trustoverip.github.io/tswg-trust-registry-protocol/approved/) with the Verana profile `verana-trqp/spec-v5`. Two questions: is this service authorized by this ecosystem for this action on this schema, and does this corporation recognize this ecosystem as authoritative.

Field names are the ones of TRQP. Each response adds a `verana` object with the registry state behind the answer. Other TRQP clients can ignore it.

## Rules shared by both endpoints

| Item | Value |
|---|---|
| `action` | `issue`, `verify`, `grant_issue`, `grant_verify` or `govern` |
| `resource` | `vpr:verana:<vpr id>:cs:<n>`, the schema reference of the indexed network |
| Identifiers | DIDs, exact and case-sensitive. Only the current identifier of an entry matches, not a former one |
| `context.time` | Optional RFC 3339 time with `Z`. The answer is computed at the last block at or before it. Do not send it together with `At-Block-Height` |

A well-formed request always returns HTTP 200 and a boolean. A request outside the profile (unknown action or schema, identifier that matches nothing) returns `false` with a `message`. A `false` that comes from the registry state has no `message`: read the `verana` object. HTTP 400 is for a malformed body, a bad time, or both `context.time` and the header.

## TRQP Authorize

Does the ecosystem `authority_id` authorize the service `entity_id` for `action` on `resource`?

`POST /v5/trqp/v2/authorization`

| Parameter | Type | Meaning |
|---|---|---|
| `authority_id` | string, required | DID of the ecosystem that controls the schema |
| `entity_id` | string, required | DID of the service tested |
| `action` | string, required | One of the actions above |
| `resource` | string, required | Schema reference |
| `context.time` | date-time | Time of the question |
| `At-Block-Height` | header | Block to evaluate, when `context.time` is absent |

What the answer requires depends on the action and on the schema's onboarding mode:

| Action | Onboarding mode | `authorized` requires |
|---|---|---|
| `issue` | Open | The participation and corporation are not barred, no ecosystem bar, governance framework accepted |
| `issue` | Onboarding process | An active `ISSUER` accreditation, no excluded validator above, no ecosystem bar, governance framework accepted |
| `verify` | Open | Not barred, no ecosystem bar |
| `verify` | Credential | A trusted credential of the required verifier schema, not barred, no ecosystem bar |
| `verify` | Onboarding process | An active `VERIFIER` accreditation, no excluded validator above, no ecosystem bar, governance framework accepted |
| `grant_issue`, `grant_verify` | Grantor onboarding process | An active grantor accreditation, no excluded validator above, no ecosystem bar, governance framework accepted |
| `govern` | Any | The service's corporation controls the ecosystem |

The controller of an ecosystem is not subject to its own ecosystem bar or framework acceptance. Under open and credential verifier modes, framework acceptance is not part of `authorized`; `verana.gf_accepted` reports it, and you apply it when your verification needs a recorded presentation.

Result: `authority_id`, `entity_id`, `action`, `resource` echoed, `authorized`, `time_requested`, `time_evaluated`, `message` and `verana` (`evaluated_block`, `schema_id`, `ecosystem_id`, `vs_id`, `corporation_id`, `controller`, `onboarding_mode`, `accreditation_id`, `accreditation_state`, `effective_from`, `effective_until`, `excluded_above`, `participation_barred`, `corporation_barred`, `barred_in_ecosystem`, `gf_accepted`, `credential_schema_id`, `tu`, `fiat_value`).

```bash
curl -X POST "$INDEXER/v5/trqp/v2/authorization" \
  -H 'Content-Type: application/json' \
  -d '{ "authority_id": "did:web:ecs.example.com",
        "entity_id": "did:web:helvetia-trust.example.com",
        "action": "issue", "resource": "vpr:verana:<vpr id>:cs:<n>" }'
```

## TRQP Recognize

Does the corporation `authority_id` recognize the ecosystem `entity_id` as authoritative for `resource`?

`POST /v5/trqp/v2/recognition`

| Parameter | Type | Meaning |
|---|---|---|
| `authority_id` | string, required | DID of any verifiable service of the corporation |
| `entity_id` | string, required | DID of the ecosystem that controls the schema |
| `action` | string, required | One of the actions above. The answer does not depend on it |
| `resource` | string, required | Schema reference |
| `context.time` | date-time | Time of the question |
| `At-Block-Height` | header | Block to evaluate, when `context.time` is absent |

`recognized` is `true` when the authority's corporation controls the ecosystem. A corporation recognizes only the ecosystems it controls. Archived ecosystems or schemas do not change the answer.

Result: the echoed request, `recognized`, `time_requested`, `time_evaluated`, `message` and `verana` (`evaluated_block`, `schema_id`, `ecosystem_id`, `ecosystem_vs_id`, `corporation_id`, `authority_vs_id`, `ecosystem_active_egf_version`, `controlling_since`, `identifier_since`, `ecosystem_archived`, `schema_archived`).

## Get TRQP Profile

`GET /v5/trqp/v2/profile`

No parameters. Returns the `verana-trqp/spec-v5` profile descriptor: actions, rules, patterns and error messages. A service DID Document that identifies a corporation or an ecosystem can point to the indexer with a `TRQPEndpoint` service on `/v5/trqp/v2/`.
