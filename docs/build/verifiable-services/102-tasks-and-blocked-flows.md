---
title: "Tasks and blocked flows"
description: "Run the daily queue: tasks that wait for a person and flows that cannot proceed."
sidebar_position: 102
persona: operator
surface: admin-api
verified_on: pending
---

# Tasks and blocked flows

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

## Goal

Nothing waits without someone knowing.

## Prerequisites

- An [admin session](./101-admin-access.md).

## Steps

### 1. Count the work

```http
GET $AGENT/v5/tasks/count?vsId=$VS_ID
Authorization: Bearer $TOKEN
```

```http
GET $AGENT/v5/flows?vsId=$VS_ID&attention=true
Authorization: Bearer $TOKEN
```

`attention` selects flows in `WAITING_INPUT` or `BLOCKED`.

### 2. Act on a task

Read it, then send one of its `actions` with its `version`:

```http
GET $AGENT/v5/tasks/$TASK_ID
Authorization: Bearer $TOKEN
```

| Kind | Actions |
|---|---|
| `ONBOARDING_REQUEST` | `send` |
| `ONBOARDING_INFORMATION` | `send`, `withdraw` |
| `ONBOARDING_REVIEW` | `request-information`, `validate`, `refuse` |
| `ONBOARDING_SIGN_VALIDATION` | `report-transaction` |
| `ISSUANCE_INFORMATION` | `send`, `abandon` |
| `ISSUANCE_OFFER` | `accept`, `decline` |
| `ISSUANCE_REVIEW` | `request-information`, `offer`, `refuse` |
| `PRESENTATION_APPROVAL` | `approve`, `decline` |

For an approval, name the credentials per schema. An empty list presents nothing for that schema:

```http
POST $AGENT/v5/tasks/$TASK_ID/actions
Authorization: Bearer $TOKEN

{
  "action": "approve",
  "version": "1",
  "data": {
    "selection": [
      { "schemaId": "vpr:verana:vna-testnet:cs:17", "credentialIds": ["cr_01J7"] }
    ]
  }
}
```

### 3. Clear a blocked flow

`block.reason` says why. Fix the cause. The agent retries most reasons by itself, at least every 10 minutes. You can also force a retry:

```http
POST $AGENT/v5/flows/$FLOW_ID/retry
Authorization: Bearer $TOKEN
```

The reasons are listed in [flows](../../reference/vs-agent/flows.md#blocked-reasons). `TRANSACTION` is not retried alone: read `block.data.log`.

### 4. Drop a flow you no longer want

```http
POST $AGENT/v5/flows/$FLOW_ID/abandon
Authorization: Bearer $TOKEN
```

This works for an issuance or presentation that you started and that is not final.

## Verify

`total` of the task count returns to what you expect, and no flow stays `BLOCKED`.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `state-conflict` | The task is closed, or the flow is not blocked | Read again |
| `canAct` is `false` | Your caller cannot act on this task | Use an account that can |

## Next

- [Observe and back up](./103-observe-and-back-up.md)
