---
title: Create a corporation
description: "Create the group account that owns your ecosystem, with its members, decision policy, governance framework and identifier."
sidebar_position: 10
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-30
---

# Create a corporation

A corporation is the legal actor on the network. It is a group account: members vote, and the group's policy account owns everything.

## Goal

A corporation with two members, its own governance framework and a verifiable service entry for its identifier.

## Prerequisites

- [CLI set up](./05-get-started.md), with `alice` and `bob` keys, `alice` funded.
- Your corporation governance framework published at a URL, and a copy of the file.
- A DID you control, such as `did:web:trade.example.com`.

## Steps

### 1. Compute the document digest

```bash
SRI="sha384-$(openssl dgst -sha384 -binary cgf-v1.pdf | openssl base64 -A)"
```

The digest must be exactly one `sha384` or `sha512` value. The URL must be `https` or `ipfs`, without a fragment, and at most 512 characters.

### 2. Create the corporation

```bash
NGF=$(veranad query gf params "${Q[@]}" | jq -r .ngf_version)

veranad tx co create-corporation \
  --members "{\"address\":\"$(veranad keys show alice -a)\",\"weight\":\"1\"}" \
  --members "{\"address\":\"$(veranad keys show bob -a)\",\"weight\":\"1\"}" \
  --decision-policy '{"@type":"/cosmos.group.v1.ThresholdDecisionPolicy","threshold":"2","windows":{"voting_period":"259200s","min_execution_period":"0s"}}' \
  --language en \
  --doc-url https://trade.example.com/cgf-v1.pdf \
  --doc-digest-sri "$SRI" \
  --ngf-version "$NGF" \
  --vid did:web:trade.example.com \
  --from alice "${TX[@]}"
```

The decision policy says that two of two members must approve a proposal, within 3 days. A percentage policy is also accepted.

`--ngf-version` records your acceptance of the network governance framework in force. `--language` cannot be changed later. `--vid` registers a verifiable service entry for your corporation; leave it out to register none.

You may also set a VS account at this point, with the `--vs-account*` flags. It is easier to do it [later](./14-register-a-verifiable-service.md).

The signer pays the corporation, document and service creation fees set by the network, plus the network fee. The signer keeps no rights over the corporation.

### 3. Read the ids

```bash
veranad query tx <txhash> "${Q[@]}" \
  | jq '.events[] | select(.type == "create_corporation") | .attributes'
```

```text
corporation_id        4
policy_address        verana1<trade-council-policy>
accepted_ngf_version  1
vs_id                 4
vid                   did:web:trade.example.com
```

```bash
CORP=verana1<trade-council-policy>
CORP_ID=4
```

### 4. Fund the policy account

The corporation pays its own fees and escrows from its policy account. Fund it before anyone acts for it.

```bash
veranad tx bank send <funded-key> "$CORP" 2000000000uvna "${TX[@]}"
```

## Verify

```bash
veranad query co get-corporation "$CORP_ID" --active-gf-only "${Q[@]}"
```

```json
{
  "corporation": {
    "id": "4",
    "policy_address": "verana1<trade-council-policy>",
    "language": "en",
    "active_version": 1,
    "accepted_ngf_version": 1,
    "vs_id": "4",
    "versions": [ { "version": 1, "documents": [ { "url": "https://trade.example.com/cgf-v1.pdf" } ] } ]
  }
}
```

Listing corporations is an indexer function (`IDX-CO-QRY` in the [indexer specification](../../reference/specifications.md)).

To point the corporation at another of its own service entries later, run `veranad tx co update-corporation "$CORP" <vs-id> --from <delegate> --fee-granter "$CORP" "${TX[@]}"`.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `ngf_version 9, version in force 1: ngf_version is not the network governance framework version in force` (co 1117) | wrong `--ngf-version` | read it with `query gf params` |
| `... is not a DID: invalid vid` (vs 1102) | the identifier is not a DID, or is a DID URL | use a plain DID |
| `vid is held by an entry as its vid or reserved_vid` (vs 1103) | another entry already holds the DID | use a DID that no entry holds |

## In the frontend

:::info Draft
The v5 frontend exists only as a [draft specification](https://github.com/verana-labs/verana-spec/blob/main/v5/verana-frontend/spec.md). The "In the frontend" sections of these guides describe that draft.
:::

The draft describes a creation wizard in five steps: identity, acceptance of the network governance framework, members and decision policy, an optional service account, and review. It then guides you to fund the corporation and grant a delegate.

## Next

- [Delegates and proposals](./11-delegates-and-proposals.md).
- Spec: [Create Corporation](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-co-msg-1-create-corporation).
