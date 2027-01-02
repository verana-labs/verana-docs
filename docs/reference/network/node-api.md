---
title: Node API
description: The REST query routes of the v5 node, grouped by module, with their parameters.
---

# Node API

The v5 node answers queries about current entries over REST, gRPC and the command line. This page lists the REST routes. The default REST port is 1317.

REST is off in a new node. To turn it on, set `enable = true` in the `[api]` section of `app.toml` and restart the node. The local chain script of the node repository does this for you.

Set `NODE_REST` to the REST address of your node.

```bash
curl -s "$NODE_REST/co/v1/get?corporation_id=1"
curl -s "$NODE_REST/td/v1/gas-price"
```

## Lists are an indexer function

The node reads one entry, or the few entries under one key. It does not search. Listing all corporations, ecosystems, schemas or exchange rates, filtering by date or state, history and former identifiers come from an [indexer](../indexer/index.md). Credential exchange records are not stored on the registry: an indexer builds them from [events](./events.md).

## Common rules

- Parameters are query parameters, except where the route shows `{id}`.
- `response_max_size` limits a list. It goes from 1 to 1,024 and is 64 by default.
- A missing mandatory parameter gives an error with code 3. An entry that does not exist gives code 5.
- Sending a transaction uses the standard Cosmos routes, not the routes below.

In the tables, **Required** parameters must be sent. The other parameters are optional.

## ac

| Route | Returns | Required | Optional |
| --- | --- | --- | --- |
| `/ac/v1/get` | One accreditation | `id` | |
| `/ac/v1/list` | Accreditations of a verifiable service | `vs_id` | `schema_id`, `role`, `only_valid`, `response_max_size` |
| `/ac/v1/beneficiaries` | Beneficiaries of the fees of an exchange | `schema_id`, and exactly one of `issuer_accreditation_id` or `issuer_vs_id` | `verification`, `verifier_accreditation_id`, `verifier_vs_id` |
| `/ac/v1/params` | Module parameters | | |

## co

| Route | Returns | Required | Optional |
| --- | --- | --- | --- |
| `/co/v1/get` | A corporation with its governance framework versions | `corporation_id` | `active_gf_only`, `preferred_language` |
| `/co/v1/params` | Module parameters | | |

## cs

| Route | Returns | Required | Optional |
| --- | --- | --- | --- |
| `/cs/v1/get` | A credential schema | `id` | |
| `/cs/v1/get/{id}` | The same, with the id in the path | `id` | |
| `/cs/v1/js/{id}` | The JSON schema of a credential schema | `id` | |
| `/cs/v1/params` | Module parameters | | |

## de

| Route | Returns | Required | Optional |
| --- | --- | --- | --- |
| `/de/v1/authz/get` | One delegate authorization | `corporation_id`, `delegate` | |
| `/de/v1/authz/list` | Delegate authorizations of a corporation | `corporation_id` | `response_max_size` |
| `/de/v1/sponsorship/get` | One sponsorship | `sponsor_corporation_id`, `sponsored_corporation_id` | |
| `/de/v1/sponsorship/list` | Sponsorships of a sponsor | `sponsor_corporation_id` | `response_max_size` |
| `/de/v1/params` | Module parameters | | |

The authorization of a VS account is stored on its verifiable service entry. Read it with `/vs/v1/get`.

## di

| Route | Returns | Required | Optional |
| --- | --- | --- | --- |
| `/di/v1/get` | An anchored digest | `digest` (base64, encoded for the URL) | |
| `/di/v1/params` | Module parameters | | |

## ec

| Route | Returns | Required | Optional |
| --- | --- | --- | --- |
| `/ec/v1/get` | An ecosystem with its governance framework versions | `id` | `active_gf_only`, `preferred_language` |
| `/ec/v1/params` | Module parameters | | |

## gf

| Route | Returns | Required | Optional |
| --- | --- | --- | --- |
| `/gf/v1/get` | A governance framework version | `id` | `preferred_language` |
| `/gf/v1/acceptance` | The framework version that a corporation accepted for an ecosystem | `ecosystem_id`, `corporation_id` | |
| `/gf/v1/params` | Module parameters and the network governance values | | |

## td

| Route | Returns | Required | Optional |
| --- | --- | --- | --- |
| `/td/v1/get` | The trust deposit of a corporation | `corporation_id` | |
| `/td/v1/deposit/get` | The deposit of one participation | `vs_id`, `schema_id`, `role` | |
| `/td/v1/bar/get` | The participations of a corporation that are barred in an ecosystem | `ecosystem_id`, `corporation_id` | |
| `/td/v1/gas-price` | The network gas price and the gas caps | | |
| `/td/v1/params` | Module parameters and the pending decay rate | | |

## vs

| Route | Returns | Required | Optional |
| --- | --- | --- | --- |
| `/vs/v1/get` | A verifiable service entry | Exactly one of `id` or `vid` | |
| `/vs/v1/list` | Entries of a VS account | `vs_account` | `response_max_size` |
| `/vs/v1/params` | Module parameters | | |

## xr

| Route | Returns | Required | Optional |
| --- | --- | --- | --- |
| `/xr/v1/get` | An exchange rate | `id`, or all of `base_asset_type`, `base_asset`, `quote_asset_type`, `quote_asset` | `state`, `expires` |
| `/xr/v1/price` | The amount converted at the current rate | `base_asset_type`, `base_asset`, `quote_asset_type`, `quote_asset`, `amount` | |
| `/xr/v1/params` | Module parameters | | |

## poa

| Route | Returns | Required | Optional |
| --- | --- | --- | --- |
| `/poa/v1/council` | The council | | |
| `/poa/v1/holds` | The held records of removed validators | | |

## ds

The `ds` module has no query route.

## Command line and OpenAPI

Each query also has a command, for example `veranad q co get-corporation`. See the [CLI reference](../cli/veranad/index.md). The node ships its OpenAPI description in `docs/static/openapi.yml` of the node source.

These routes were checked on a local v5 chain. There is no public v5 endpoint. Use them when a v5 network opens, or on a chain that you run.
