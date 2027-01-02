---
title: Streams
description: "The two v5 indexer WebSocket feeds: indexer events and resolver changes, with bootstrap and resume."
---

# Streams

:::info Pre-release
This page follows the [indexer v5 specification](https://github.com/verana-labs/verana-spec/tree/main/v5). No stable v5 indexer release and no public v5 network exist yet.
:::

The indexer has two WebSocket feeds. **Indexer events** tell you what changed in the registry. The **resolver change stream** tells you when a trust result of a DID changes.

Both behave the same way:

1. You connect. The server sends `ready` before it reads any message.
2. You send `subscribe`. The server answers `subscribed` with the first block it will deliver, or `error`.
3. The server sends one message per processed block, even when nothing matches. This is the heartbeat.

No message, or a jump of more than one block, means you lost the connection or a message. The exception is a jump that starts a new chain segment. Treat twice the block interval from `ready` as the timeout. A client that does not drain its buffer can be closed with code `1011`. After an `error`, fix the `subscribe` and send it again; the active subscription stays. A new `subscribe` replaces the old one. `{ "action": "unsubscribe" }` stops delivery and is not acknowledged. Ignore message types you do not know.

## Indexer events

`WS /v5/indexer/subscribe`

`ready` carries `chain_id`, `block` (next block to process), `block_time` and `block_interval_ms`.

```json
{ "action": "subscribe", "vs_ids": ["5"], "accounts": [], "network": true }
```

| Field | Type | Meaning |
|---|---|---|
| `vs_ids` | string[] | Events of these verifiable service entries, their linked entities and the accreditations they validate (one hop) |
| `vids` | string[] | Same, by identifier |
| `corporation_id` | string | Events linked to the corporation itself, even with no entry, events of any entry it owns, its group and the acts it signs |
| `corporation_ids` | string[] | At most 64 |
| `exchange_ids` | string[] | Batches that record these exchanges. A holder without a service entry follows its exchanges this way |
| `accounts` | string[] | Events that concern these accounts, at most 64 |
| `vs_accounts` | string[] | Events of entries with these VS accounts, at most 10,000 |
| `network` | boolean | Network-wide events: exchange rates, epoch closings, payouts, parameters, network framework, council, validator set |

All fields are optional. No filter means every event. An empty list matches nothing. The entry filters and corporation filters intersect; `exchange_ids`, `accounts` and `network` add events.

`subscribed` carries `block` and `block_time`, the time of `block` - 1. Each block message carries `block`, `block_time` and `events`, a list of [history items](./index.md#history-items) with `type` `indexer-event` and `vs_ids`, `vids`, `corporation_ids`, `accounts`, `exchange_id` and `network`.

### Catch up and resume

The stream sends no history. To start from a known point:

1. Connect, read `ready`, send `subscribe`, wait for `subscribed`. Buffer block messages without applying them.
2. Call [List Indexer Events](./indexer-methods.md) with the same filters and `after_id` set to the last event you applied (or `after_block_height`). Page with `next_after_id` until a page holds fewer than `limit` events.
3. Apply the buffered messages, then the live ones. Skip ids you already applied.

After a disconnection, repeat these steps from the last id you applied.

## Resolver change stream

`WS /v5/verifiable-trust/subscribe`

`ready` carries `block`, `blockTime` and `blockIntervalMs`.

```json
{ "action": "subscribe",
  "dids": ["did:web:zenith.example.com"],
  "channels": { "trust": true, "accreditations": true } }
```

| Field | Type | Meaning |
|---|---|---|
| `dids` | string[] | DIDs to follow, at most 10,000, plus the entries they validate (one hop) |
| `corporationId` | string | Identifiers of the entries this corporation owns |
| `vsAccounts` | string[] | Entries with these VS accounts, at most 10,000 |
| `schemaIds` | string[] | DIDs that present credentials of these schemas, at most 100 |
| `includeIssuers` | boolean | Also follow the issuers the DIDs depend on. Ecosystem DIDs are not followed; add them to `dids` |
| `channels` | object, required | Channel name to `true` or an options object |

`dids` and `vsAccounts` form a union. With `corporationId`, you get the intersection. With none of the three, every indexed DID. `schemaIds` adds its DIDs; with `schemaIds` and none of the three, you follow only those.

| Channel | Changes when | Payload |
|---|---|---|
| `trust` | `trusted`, `expiresAtTime`, `failure`, `corporationId`, `match` or `transitionUntil` changes | New values inline |
| `identifiers` | The DID gains or loses a match, for example on rotation | Signal |
| `credentials` | A credential result is added, removed or changes | Signal |
| `corporation` | The owner corporation changes its identifier, sponsor, framework, slash or exclusion state | Signal. `includeDepositChanges` adds mints |
| `accreditations` | An entry or participation of the DID changes | Signal. `includeDepositChanges` adds mints |
| `ecosystems` | An ecosystem the DID identifies changes | Signal |
| `presentations` | A published presentation or schema credential changes | Signal |
| `services` | DID Document services or keys change | Signal |
| `statistics` | Counters or trust units of the entry change | New values inline |
| `service` | The entry's VS account or its limits change | New values inline |

Each block message has `type` `block`, `block`, `blockTime`, `ecsWhitelistFromHeight` and `changes`, one envelope per DID and entry. An envelope names `did` and `vsId`, sets the channels that changed and lists `triggers` (`EVENT`, `FETCH` or `GENESIS`). For a signal channel, read the new state with [Resolve](./verifiable-trust.md#resolve), the same `did` and `vsId`, and `At-Block-Height` set to the envelope's block.

A date that passes sends nothing. Compare `expiresAtTime`, `transitionUntil`, `effectiveFrom`, `effectiveUntil` and the `expires` and `revoked` of the `verificationMethods` of the presentations with your own clock. A credential is disregarded once every Linked VP that carries it has an ended key. A change of another DID sends no envelope for the DIDs that depend on it, except where a channel above says so. Follow those DIDs too, or use `includeIssuers`.

### Bootstrap

To build a local mirror from nothing:

1. Connect and read `ready`.
2. Send `subscribe`. Buffer every block message. Wait for `subscribed` and note `B` = `subscribed.block`.
3. List the DIDs at `B - 1` with [List Indexed DIDs](./verifiable-trust.md#list-indexed-dids), with the same filters and `At-Block-Height: B-1`. Follow `nextCursor`. For `schemaIds`, use [List Presented Credentials](./verifiable-trust.md#list-presented-credentials) with `credentialTrusted=false`; with `schemaIds` and no `dids`, `corporationId` or `vsAccounts`, use only that method.
4. [Resolve](./verifiable-trust.md#resolve) each item with its `did` and `vsId` at `B - 1`. Store the results.
5. Apply the buffered messages from `B` on, then the live ones.

The snapshot is at `B - 1` and the stream starts at `B`, so nothing is lost or counted twice.

### Resume

After a disconnection:

1. Note the last block message you applied.
2. Reconnect, send the same `subscribe`, buffer, wait for `subscribed` and note `B`.
3. If `B` is above the last block + 1, call [List Changes](./verifiable-trust.md#list-changes) with `fromBlock` = last block + 1 and the same selection. Apply only blocks below `B`, and follow `nextFromBlock`.
4. Apply the buffered messages, then the live ones.

If `currentBlock` of List Changes is still below `B - 1`, the indexer that answered is behind. Wait `blockIntervalMs` and ask again.
