---
title: "Verifiable services with VS Agent"
description: "What VS Agent v5 does, its single and multi tenant shapes, and the guides to follow."
sidebar_label: "Overview"
sidebar_position: 0
persona: vs-builder
surface: admin-api
verified_on: pending
---

# Verifiable services with VS Agent

:::info Draft
This guide follows the draft [VS Agent v5 specification](https://github.com/verana-labs/verana-spec/blob/main/v5/vs-agent/spec.md). No v5 release exists yet.
:::

VS Agent runs a [verifiable service](../../understand/identity/verifiable-services.md). For each service it holds the identifier and its keys, publishes the DID Document, runs the trusted channel, holds the credentials and signs the registry transactions of the service with a [VS account](./19-register-the-service.md).

## Two shapes

The same software runs in one of two shapes. The interfaces of a service are the same in both.

| Shape | What it runs | Who creates services | Example |
|---|---|---|---|
| Single tenant | One service | The agent, at its first start | A company runs its own supplier portal |
| Multi tenant | Many services, of one or several corporations | The software that manages the services | A hosting company runs wallets for its customers |

A tenant is one service held by an installation. A tenant belongs to one corporation.

## What your software talks to

| Interface | Used by | Reference |
|---|---|---|
| Public surface | Peers, wallets, resolvers | [Public endpoints](../../reference/vs-agent/public-endpoints.md) |
| Administration interface | People and systems of your corporation | [Administration API](../../reference/vs-agent-api/administration.tag.mdx) |
| Application interface | The application the service was built for | [Application API](../../reference/vs-agent-api/application.tag.mdx) |
| Tenant management interface | The software that manages many services | [Tenant management API](../../reference/vs-agent-api/tenant-management.tag.mdx) |

## The guides

| Step | Guides |
|---|---|
| Deploy | [Requirements](./10-requirements.md), [deploy](./11-deploy.md), [configure](./17-configuration.md), [production checklist](./18-production-checklist.md) |
| Become trusted | [Register the service](./19-register-the-service.md), [essential credentials](./20-essential-credentials.md), [check that you are trusted](./23-check-trusted.md) |
| Connect | [Trusted channels and peers](./31-channels-and-peers.md), [service endpoints](./32-endpoints.md) |
| Join ecosystems | [Find](./40-find-ecosystems.md), [open schema](./41-join-open-schema.md), [onboarding process, renewal and leaving](./42-join-onboarding-process.md) |
| Credentials | [Receive and publish](./50-receive-credential.md), [issue](./60-issue.md), [issue with OpenID4VC and AnonCreds](./61-issue-openid4vc-anoncreds.md), [revoke](./62-revoke.md), [validate applicants](./63-validate-applicants.md) |
| Verify | [Request presentations](./70-verify.md), [decide on trust](./72-trust-decision.md) |
| Money and records | [Fees, budgets and records](./80-fees-budgets-records.md) |
| Your application | [Events and webhook](./100-events.md), [sign-in and keys](./101-admin-access.md), [tasks and blocked flows](./102-tasks-and-blocked-flows.md) |
| Operate | [Observe and back up](./103-observe-and-back-up.md), [rotate the identifier](./105-rotate-identifier.md), [run many tenants](./106-multi-tenant.md) |
| AI agents | [Run an AI agent as a verifiable service](./90-ai-agent.md) |

Do you run a v4 agent? v5 is a fresh network and nothing migrates. See [Services and wallets coming from v4](../from-v4/services-and-wallets.md). Do you want someone else to run the software? See [Hosting providers](../hosting-providers/index.md).
