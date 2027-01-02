---
title: "Join through an onboarding process, renew and leave"
description: "Apply for an accreditation, follow the flow in the agent, renew it and leave."
sidebar_position: 42
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Join through an onboarding process, renew and leave

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

An onboarding process is an application with a validator. You start it on the registry. The agent carries the conversation with the validator and tells you when a person must act.

## Goal

A validated accreditation for your service.

## Prerequisites

- The [schema, role and validator](./40-find-ecosystems.md).
- Funds for the validation fees and the deposit.
- An [admin session](./101-admin-access.md).

## Steps

### 1. Start on the registry

Run Start Onboarding with the role, the validator accreditation and your service entry id. Your validation fees and deposit are held in escrow. See [join an ecosystem](../ecosystems/35-join-an-ecosystem.md).

The agent sees the pending entry, opens a channel to the validator and opens an onboarding flow.

### 2. Send your request

When the agent needs a person, it opens a task:

```http
GET $AGENT/v5/tasks?vsId=$VS_ID&kind=ONBOARDING_REQUEST
Authorization: Bearer $TOKEN
```

The task lists the actions it accepts and its `version`. Send the claims and documents:

```http
POST $AGENT/v5/tasks/$TASK_ID/actions
Authorization: Bearer $TOKEN

{
  "action": "send",
  "version": "1",
  "data": {
    "claims": { "supplierCode": "S-4471" },
    "documentIds": ["doc_01J8"]
  }
}
```

Upload a document first with `POST $AGENT/v5/flows/{flowId}/documents`, as `multipart/form-data` with one part `file`. A delegate needs `StartOnboarding` in its authorization to act on this task.

### 3. Answer requests for information

The validator may ask for more. A task `ONBOARDING_INFORMATION` opens. Answer with `send`, or stop with `withdraw`. After `withdraw`, you still withdraw the request on the registry, which refunds the escrow of a pending entry.

### 4. Wait for the result

The validator validates on the registry and sends the outcome. For a `HOLDER` entry, the issuance of the credential follows as a new flow.

```http
GET $AGENT/v5/flows?vsId=$VS_ID&type=ONBOARDING&role=APPLICANT&includeFinal=true
Authorization: Bearer $TOKEN
```

Without `includeFinal=true`, a flow that has ended is not in the list.

### 5. Renew

Run Renew Onboarding before your accreditation ends. It applies to a validated entry obtained through onboarding, with the same validator. The fees of the entry stay the same. The agent opens the same flow, and its task is bound to `RenewOnboarding`.

### 6. Leave

- A request that is still pending: withdraw it on the registry. The escrow is refunded.
- A validated accreditation: revoke it as its owner. The agent reads the change.

## Verify

The flow ends `COMPLETED` and the accreditation is validated in the indexer.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| Flow `REFUSED` | The validator refused | Read the timeline of the flow |
| Task has `canAct: false` with `MESSAGE_TYPE` | Your delegate authorization lacks the message type | Ask a member, or update the authorization |
| `version-conflict` | The task changed | Read the task again |

## Next

- [Receive and publish credentials](./50-receive-credential.md)
