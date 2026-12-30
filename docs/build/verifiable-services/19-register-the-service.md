---
title: "Register the service and its VS account"
description: "Create the registry entry of your service and name the account the agent signs with."
sidebar_position: 19
persona: vs-builder
surface: frontend
verified_on: pending
---

# Register the service and its VS account

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

The registry knows your service through a verifiable service entry. The entry holds the identifier, its owner corporation, the VS account and what that account may do. Only your corporation creates it. The agent does not.

## Goal

A service entry that names the identifier and the VS account of your agent, so the agent can act for your corporation.

## Prerequisites

- The identifier and the VS account of the tenant. A single tenant logs them at its first start. In multi tenant, the software that manages tenants gives you `did` and `vsAccount` of the [prepared tenant](./106-multi-tenant.md).
- An account that can sign for your corporation.

## Steps

### 1. Choose what the VS account may do

The agent signs five registry messages and no others. Give the account the ones your service needs.

| Message type | Needed when the service |
|---|---|
| `RecordCredentialIssuance` | issues credentials, including its own Service credential |
| `RecordCredentialPresentation` | verifies presentations that must be recorded |
| `ValidateOnboarding` | validates applicants without a person signing |
| `RevokeDigest` | revokes credentials whose schema anchors a revocable digest |
| `TriggerResolver` | always: the agent sends one after each change of the DID Document |

Without `ValidateOnboarding`, a person signs each validation. See [validate applicants](./63-validate-applicants.md).

### 2. Choose the limits

Set a spend limit, and a fee contribution if your corporation pays the network fees of the account. See [fees and budgets](./80-fees-budgets-records.md).

### 3. Register

Follow [register a verifiable service](../ecosystems/14-register-a-verifiable-service.md) with the identifier as `vid`, the VS account and the choices above. Registration costs a creation fee.

The VS account must not be the policy account of your corporation, a delegate account of it, or a VS account of another corporation.

### 4. Wait for the agent

A single tenant activates by itself when the registry shows an entry with its identifier and VS account, owned by the configured corporation. In multi tenant, the software that manages tenants [activates](./106-multi-tenant.md) it with the `vsId`.

## Verify

Once you can [sign in](./101-admin-access.md), read the VS account of the service:

```http
GET $AGENT/v5/services/$VS_ID/settings/vs-account
Authorization: Bearer $TOKEN
```

`$AGENT` is the address of the service and `$VS_ID` the id of its entry. `vsAccount` is the account the entry names.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| The agent does not activate | The entry names another identifier, account or owner | Compare the three, then update the entry |
| A flow is blocked with `VS_ACCOUNT` | The account lacks the message type | Update the service entry |
| Registration fails | The identifier is already registered, or your corporation is barred | Use a free identifier, or repay the debt |

## Next

- [Essential credentials](./20-essential-credentials.md)
