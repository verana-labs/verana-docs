---
title: Root participants and grantors
description: "Create the root of each schema's tree with its fees, accredit grantors, set effective windows, read participant states."
sidebar_position: 31
persona: ecosystem-builder
surface: frontend
verified_on: 2026-10-14 (testnet v0.10.6, frontend 0.18)
---

# Root participants and grantors

A schema's participant tree starts with a root: the ecosystem's own accreditation, which carries the fees the ecosystem charges and validates the first level below it. Without a root nobody can join the schema, open mode included.

## Create the root

Schema page, **Participants**: the participant tree, empty until the root exists. **New Participant** creates the root:

- the ecosystem DID;
- the effective window: a start (empty means now, a past date is refused) and an optional end;
- the three fees the ecosystem charges at the root: validation (what a grantor or direct applicant pays to be validated by the ecosystem), issuance and verification (what issuers and verifiers below pay per operation). Fees are in VNA, up to 6 decimals; zero or empty means free.

Sign.

<Screenshot name="participants/create-root-form" alt="The New Participant form for the root of a schema" />

The root heads the tree, with the **Issuers** and **Verifiers** branches below it, each showing its onboarding mode and a **join** action for applicants.

<Screenshot name="participants/tree-root" alt="The participant tree with the ecosystem root" />

:::note Unresolvable services
The tree hides participants whose DID does not resolve, which is the case for a new entry until its agent publishes the DID document. Tick **Unresolvable services** to show them.
:::

## Accredit grantors

When a schema uses grantor onboarding process, grantors apply like any participant: a corporation starts an onboarding process for the grantor role with the root as validator, and your operator validates it from **Pending Tasks** ([validate applicants](./40-validate-applicants.md)). A grantor then validates issuers or verifiers in its branch. You set the grantor's fees when you validate it.

Only the corporation that controls the ecosystem can create a root.

## Effective windows

Every accreditation has a window. You can move the end date of an active accreditation, earlier or later, never to the past. Who can do it depends on how the accreditation was created.

| Accreditation | Who moves the end date |
|---|---|
| Root | the ecosystem's corporation |
| Validated through an onboarding process | the validator's corporation, no later than the end of the validation period |
| Self-created in an open mode | the corporation that owns it |

An ended accreditation keeps its history and stops counting.

## One accreditation at a time

The chain refuses two accreditations of the same corporation, DID, role and validator whose windows overlap. Revoked and slashed entries do not count. For roots the DID does not matter: a corporation has one root per schema at a time.

- A new application is refused while another one is pending.
- A new application is refused while a validated entry has no end date. Set its end date first.
- A validator cannot validate a new application while an older entry is still active.
- To replace a root, for example to change its fees, set an end date on the current one and start the new one at or after that date. Existing entries stay under the old root. Their issuances and verifications keep paying the old root's fees, even after it ends, and entries directly under it can no longer be renewed. To move to the new fees, each one joins again under the new root.
- To extend an entry that went through an onboarding process, [renew it](./35-join-an-ecosystem.md#after-you-submit) instead of applying again.

## Participant states

The tree, the participant card and the indexer show one state per accreditation.

| State | Meaning | Counts |
|---|---|---|
| `ACTIVE` | The window has started and not ended. | Yes |
| `FUTURE` | The window has not started yet. | No |
| `INACTIVE` | No start date: the application is pending, or was cancelled before the first validation. | No |
| `EXPIRED` | The end date has passed. | No |
| `REVOKED` | Revoked. | No |
| `SLASHED` | Its deposit was slashed and not repaid. | No |
| `REPAID` | The slash was repaid. The entry never becomes active again. | No |

When several apply, the first in this order wins: repaid or slashed, revoked, expired, future. The onboarding process has its own state: pending, validated or terminated.

## Verify

The schema's participants view shows the tree: root, grantor directories, issuer and verifier directories, holders. The indexer:

```bash
curl -s 'https://idx.testnet.verana.network/v4/participant/list?schema_id=<id>&role=ECOSYSTEM' | jq '.participants[] | {id, did, participant_state, effective_from, effective_until, validation_fees, issuance_fees, verification_fees}'
```

The indexer has two kinds of query. A `get` query takes one id and returns one object, or `404`. A `list` query takes filters and returns an array, empty when nothing matches. It returns 64 entries unless you set `limit` (1 to 1024).

```bash
curl -s https://idx.testnet.verana.network/v4/participant/get/<participant id> | jq '.participant'
curl -s 'https://idx.testnet.verana.network/v4/participant/list?schema_id=<id>&participant_state=ACTIVE&limit=200' | jq '.participants | length'
```

## Next

- [Validate applicants](./40-validate-applicants.md).
- Specification: VPR v4, `MOD-PP-MSG-7`, `MOD-PP-MSG-8`.
