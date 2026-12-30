---
title: "Validate applicants"
description: "Publish an onboarding offer, review requests and validate them."
sidebar_position: 63
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Validate applicants

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

As a validator, your service receives applications for accreditations below yours. See [validate applicants](../ecosystems/40-validate-applicants.md) for the registry rules.

## Goal

Applicants can read your offer, and your team validates them in the agent.

## Prerequisites

- An active accreditation that can validate.
- A VS account with `ValidateOnboarding`, or a person who signs.
- An [admin session](./101-admin-access.md). Publishing an offer needs a member of the group, or a delegate that may register verifiable services. A delegate needs `ValidateOnboarding` in its authorization to act on the review task.

## Steps

### 1. Publish your offer

The offer tells applicants what you ask for and what you charge. It is public.

```http
PUT $AGENT/v5/services/$VS_ID/settings/offers/$VALIDATOR_ACCREDITATION_ID
Authorization: Bearer $TOKEN

{
  "schemaId": "vpr:verana:vna-testnet:cs:17",
  "branding": { "name": "Acme Suppliers" },
  "roles": [
    {
      "role": "ISSUER",
      "fees": { "validation": "20", "issuance": "1", "verification": "0" },
      "validityPeriod": "31536000s",
      "requested": [
        { "label": "Company registration", "description": "A copy of the registration certificate.", "required": true }
      ],
      "steps": [{ "label": "Send the request", "onValidatorSite": false }],
      "instructions": "Send the request from your service."
    }
  ]
}
```

Fees are whole numbers on the registry. The draft does not say whether these members are strings or numbers. Its example uses strings, as above.

### 2. Review

An applicant starts on the registry, then sends the request to your service. A task `ONBOARDING_REVIEW` opens with the applicant, the claims and the documents.

```http
GET $AGENT/v5/tasks?vsId=$VS_ID&kind=ONBOARDING_REVIEW
Authorization: Bearer $TOKEN
```

Answer with `request-information`, `validate` or `refuse`. After `request-information`, the task opens again when the applicant answers. A request can carry a `url` for a step outside the channel. When the applicant completed that step, report it, and the task opens again:

```http
POST $AGENT/v5/flows/$FLOW_ID/information-step
Authorization: Bearer $TOKEN
```

```http
POST $AGENT/v5/tasks/$TASK_ID/actions
Authorization: Bearer $TOKEN

{
  "action": "validate",
  "version": "1",
  "data": {
    "validationFees": "20",
    "issuanceFees": "1",
    "verificationFees": "0",
    "issuanceFeeDiscount": "0",
    "verificationFeeDiscount": "0",
    "effectiveUntil": "2027-12-31T00:00:00Z"
  }
}
```

All five fee members are required.

### 3. Sign, when a person must

Without `ValidateOnboarding` on the VS account, a task `ONBOARDING_SIGN_VALIDATION` opens. A person validates on the registry, then reports the transaction:

```http
POST $AGENT/v5/tasks/$TASK_ID/actions
Authorization: Bearer $TOKEN

{
  "action": "report-transaction",
  "version": "1",
  "data": { "txHash": "..." }
}
```

The agent checks the transaction on an indexer before it acts.

### 4. After the validation

The agent sends the outcome to the applicant. For a `HOLDER` entry, an issuance flow follows.

## Verify

The flow ends `COMPLETED`, and the accreditation of the applicant is validated.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| Flow `BLOCKED` with `BARRED` and scope `PEER` | The applicant is barred | Refuse, or wait until the bar is lifted |
| Flow stays `WAITING_CHAIN` | The reported transaction is not confirmed | Check the hash and its proposal result |

## Next

- [Verify presentations](./70-verify.md)
