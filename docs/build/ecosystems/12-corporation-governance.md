---
title: Governance frameworks and acceptances
description: "Publish new versions of your corporation's framework, activate them with a grace period, and record who has accepted what."
sidebar_position: 12
persona: ecosystem-builder
surface: cli
verified_on: local v5 chain 2026-12-28
---

# Governance frameworks and acceptances

A governance framework is versioned. You add documents to the next version, then activate it. Others accept the active version. It works like new terms of service: published first, then in force, with time to accept.

Three frameworks matter to you:

| Framework | Who accepts it |
|---|---|
| your corporation's (CGF) | each of your delegates |
| an ecosystem's (EGF) | every corporation that joins it, except its controller |
| the network's (NGF) | every corporation |

## Goal

Version 2 of the corporation framework is active and your delegate has accepted it.

## Prerequisites

- A [delegate](./11-delegates-and-proposals.md) with the governance framework message types.
- The new document published, and its digest.

## Steps

### 1. Add the documents of the next version

```bash
SRI2="sha384-$(openssl dgst -sha384 -binary cgf-v2.pdf | openssl base64 -A)"

veranad tx gf add-governance-framework-document en https://trade.example.com/cgf-v2.pdf "$SRI2" 2 \
  --corporation "$CORP" --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

The version must be higher than the active version and at most one above the highest version that exists. A second document in the same language replaces the first. Add one document per language you publish. Activation requires a document in the language of the corporation, or of the ecosystem for an ecosystem framework.

For an ecosystem framework, add `--ecosystem-id <id>`.

### 2. Activate it

```bash
veranad tx gf increase-active-gf-version 720h \
  --corporation "$CORP" --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

The argument is the acceptance grace. It is at least `gf_acceptance_grace_min` of the network (30 days here; read `query gf params`). The event shows `active_since` and `acceptance_deadline`.

### 3. Delegates accept

Each delegate accepts the new version before the deadline:

```bash
veranad tx gf accept-corporation-gf "$CORP_ID" 2 --from trade-ops --fee-granter "$CORP" "${TX[@]}"
```

### 4. Accept the frameworks of others

A corporation accepts an ecosystem's framework before it joins it. A delegate with `accept-governance-framework-version` does it:

```bash
veranad tx gf accept-gf-version "$OTHER_CORP" <version> --ecosystem-id <ecosystem-id> \
  --from <delegate> --fee-granter "$OTHER_CORP" "${TX[@]}"
```

Use `--network` instead of `--ecosystem-id` when the network publishes a new framework version. The version must be the one in force.

The controller of an ecosystem accepts nothing for its own ecosystem.

## Verify

See who accepted what:

```bash
# an ecosystem framework, per corporation
veranad query gf get-ecosystem-acceptance <ecosystem-id> <corporation-id> "${Q[@]}"
# a delegate and the corporation framework
veranad query de get-delegate-authorization "$CORP_ID" <delegate-address> "${Q[@]}" | jq .delegate_authorization.accepted_cgf_version
# a corporation and the network framework
veranad query co get-corporation <corporation-id> "${Q[@]}" | jq .corporation.accepted_ngf_version
```

```json
{ "acceptance": { "ecosystem_id": "1", "corporation_id": "6", "version": 2, "accepted": "2026-12-28T06:05:59Z" } }
```

Lists and histories of acceptances are indexer functions (`IDX-GF-QRY` in the [indexer specification](../../reference/specifications.md)).

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `version must be 2: invalid governance framework version` (gf 1104) | you skipped a version | add the next one |
| `must be greater than active_version 1` (gf 1104) | the version is already active | add the next one |
| `invalid digest_sri` (gf 1107) | not a `sha384` or `sha512` value | recompute the digest |
| `24h0m0s < 720h0m0s: acceptance_grace is shorter than gf_acceptance_grace_min` (gf 1113) | grace too short | use at least the minimum |
| `no GFV for next version 3: no governance framework version available to activate` (gf 1108) | nothing to activate | add a document first |
| `version must be 2, the active version of ecosystem 1` (gf 1104) | accepting a version that is not in force | read the active version |
| `the controller of an ecosystem accepts nothing` (gf 1114) | you control this ecosystem | nothing to do |

## In the frontend

The draft describes a governance tab with a document viewer that checks each document against its digest, publishing and activation with an acceptance grace, and the acceptance status of the network framework, of your delegates and of ecosystem frameworks.

## Next

- [Set up the supplier and the chamber](./12-the-other-parties.md), to play the other parts yourself.
- [Sponsor a corporation](./13-sponsor-a-corporation.md).
- Spec: [Governance Framework module](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-gf-msg-1-add-governance-framework-document).
