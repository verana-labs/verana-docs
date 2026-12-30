---
title: "Flows and tasks"
description: "Flow types, statuses, steps, task kinds and blocked reasons of VS Agent v5."
sidebar_position: 3
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Flows and tasks

:::info Draft
This page follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

A flow is one exchange of the Verifiable Trust Protocol as one party sees it. A task is what a flow waits for from a person.

## Types and roles

| `type` | `role` |
|---|---|
| `ONBOARDING` | `APPLICANT`, `VALIDATOR` |
| `ISSUANCE` | `HOLDER`, `ISSUER` |
| `PRESENTATION` | `HOLDER`, `VERIFIER` |

## Statuses

`RUNNING`, `WAITING_PEER`, `WAITING_CHAIN`, `WAITING_INPUT`, `BLOCKED`. Final: `COMPLETED`, `REFUSED`, `DECLINED`, `WITHDRAWN`, `FAILED`.

## Steps

| Type and role | Steps in order |
|---|---|
| Onboarding, applicant | `op.started`, `op.request`, `op.validating`, `op.information`, `op.result`, `op.offer` |
| Onboarding, validator | `op.received`, `op.review`, `op.information`, `op.validation`, `op.result` |
| Issuance, holder | `iss.request`, `iss.information`, `iss.offer`, `iss.recorded`, `iss.received`, `iss.published` |
| Issuance, issuer | `iss.received`, `iss.review`, `iss.offered`, `iss.recording`, `iss.delivered` |
| Presentation, holder | `pres.received`, `pres.approval`, `pres.answered`, `pres.recorded`, `pres.presented` |
| Presentation, verifier | `pres.requested`, `pres.answer`, `pres.recording`, `pres.received` |

Each step is `DONE`, `CURRENT`, `UPCOMING`, `SKIPPED` or `FAILED`.

The review and information steps of a validator or issuer can repeat. The review task opens again at each answer of the peer. When the request carried a `url` and the peer completed that step outside the channel, report it with `POST {base}/v5/flows/{flowId}/information-step`.

## Task kinds

| Kind | Role | Actions |
|---|---|---|
| `ONBOARDING_REQUEST` | Applicant | `send` |
| `ONBOARDING_INFORMATION` | Applicant | `send`, `withdraw` |
| `ONBOARDING_REVIEW` | Validator | `request-information`, `validate`, `refuse` |
| `ONBOARDING_SIGN_VALIDATION` | Validator | `report-transaction` |
| `ISSUANCE_INFORMATION` | Holder | `send`, `abandon` |
| `ISSUANCE_OFFER` | Holder | `accept`, `decline` |
| `ISSUANCE_REVIEW` | Issuer | `request-information`, `offer`, `refuse` |
| `PRESENTATION_APPROVAL` | Holder | `approve`, `decline` |

Onboarding request and information tasks are bound to `StartOnboarding` (`RenewOnboarding` for a renewal). Review and signing tasks are bound to `ValidateOnboarding`. A delegate needs the message type; a person signed in with an identity provider cannot act on bound tasks.

## Blocked reasons

| Reason | Meaning | Retried by itself |
|---|---|---|
| `NGF_ACCEPTANCE` | The network governance framework must be accepted | Yes |
| `EGF_ACCEPTANCE` | The ecosystem governance framework is not accepted | Yes |
| `BARRED` | Corporation, participation or peer is barred | Yes |
| `NO_ACCREDITATION` | A needed accreditation is missing | Yes |
| `VS_ACCOUNT` | No VS account, or not authorized for the message | Yes |
| `BUDGET` | The budget of the service entry is too low | Yes |
| `FEES` | Network fee cannot be paid | Yes |
| `FUNDS` | Funding account cannot cover fees and deposit | Yes |
| `EXCHANGE_RATE` | No valid exchange rate | Yes |
| `IDENTIFIER` | Identifier rotation in progress | Yes |
| `VTJSC` | The schema credential does not verify | Yes |
| `UNAVAILABLE` | Indexer, chain, peer or host unreachable | Yes |
| `TRANSACTION` | A transaction failed for another reason | No |

Retries happen on each change read, at the date the block names and at least every 10 minutes.

## Registry messages the agent signs

`RecordCredentialIssuance`, `RecordCredentialPresentation`, `ValidateOnboarding`, `TriggerResolver`, `RevokeDigest`, with the VS account. It also signs one bank transfer to empty a VS account that it ends.
