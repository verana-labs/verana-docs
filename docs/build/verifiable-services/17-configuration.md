---
title: "Configure the agent"
description: "Set the environment variables of an installation and the settings of a service."
sidebar_position: 17
persona: operator
surface: admin-api
verified_on: pending
---

# Configure the agent

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/pull/161). No v5 release exists yet.
:::

## Goal

The agent starts with a valid configuration, and you know which values belong to the installation and which to a service.

## Prerequisites

- A [deployment plan](./11-deploy.md).

## Steps

### 1. Set the variables of the installation

The agent reads them at start. The full list is in [environment variables](../../reference/vs-agent/environment-variables.md).

A single tenant installation needs at least:

```bash
VPR_CHAIN_ID=$CHAIN_ID
VPR_RPC_URL=$NODE
VPR_INDEXER_URLS=...            # one or several indexer base URLs
VPR_ECS_WHITELIST=...           # trusted ecosystems for the essential credentials
TENANCY=single                  # the default
PUBLIC_URL=https://agent.example.com
CORPORATION_ID=42
KEY_ENCRYPTION_KEY=...          # or KEY_VAULT_URL
```

A multi tenant installation replaces `PUBLIC_URL` and `CORPORATION_ID` with:

```bash
TENANCY=multi
TENANT_DOMAIN=agents.example.com
TENANT_LIMIT=100
TENANCY_LISTEN=...              # internal listener
```

The draft does not fix how to write the list values of `VPR_INDEXER_URLS` and `VPR_ECS_WHITELIST`. Follow the documentation of the release you run.

### 2. Start the agent and read its log

At the first start, a single tenant installation creates the tenant `default` on `PUBLIC_URL`. It logs the identifier and the VS account. You need both to [register the service](./19-register-the-service.md).

### 3. Set the settings of the service

Everything that belongs to one service is set through the administration interface, not through variables:

| Setting | Path under `/v5/services/{vsId}/settings/` | Guide |
|---|---|---|
| Sign-in | `sign-in` | [Sign-in and keys](./101-admin-access.md) |
| Service credential claims | `service-credential` | [Essential credentials](./20-essential-credentials.md) |
| Policy | `policy` | [Issue](./60-issue.md) |
| Onboarding offers | `offers/{validatorAccreditationId}` | [Validate applicants](./63-validate-applicants.md) |
| Declared service entries | `entries` | [Service endpoints](./32-endpoints.md) |
| Notifications | `notifications` | [Events and webhook](./100-events.md) |
| Application keys | `application-keys` | [Sign-in and keys](./101-admin-access.md) |
| OpenID4VC | `openid4vc` | [OpenID4VC](./61-issue-openid4vc-anoncreds.md) |

A `PUT` replaces the whole object. A member that you omit takes its default. Only a member of the group, or a delegate that may register verifiable services, can write settings.

## Verify

After the service is registered, read the public descriptor of the address:

```bash
curl -s https://agent.example.com/v5/descriptor
```

It shows the chain id, the service, and the ways to sign in.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| The agent exits at start | A required variable is missing or invalid | The log line names it |
| A log line reports a void ecosystem entry | The id names no ecosystem, or its `listed` time is missing or older than the ecosystem | List the ecosystem again with a new time |
| The indexer is treated as not answering | Its trusted list differs from yours | Use an indexer with the same list |

## Next

- [Production checklist](./18-production-checklist.md)
