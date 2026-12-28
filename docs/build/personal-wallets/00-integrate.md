---
title: Integrate Verana in a personal wallet
description: "What a v5 Verifiable User Agent must do: who it connects to, what it presents and what it checks."
sidebar_position: 0
persona: wallet-vendor
surface: indexer
verified_on: pending
---

# Integrate Verana in a personal wallet

This guide lists what a wallet needs to qualify as a Verifiable User Agent (VUA), and earn a reward on the exchanges its users take part in.

:::info Draft
This page follows the [Verifiable Trust v5 specification](https://verana-labs.github.io/verifiable-trust-spec/). No public v5 network exists yet.
:::

## Goal

Your wallet connects only to verified peers, checks every offer and request, and shows the user what it verified before they act.

## Prerequisites

- A wallet that implements DIDComm Messaging v2 and AnonCreds.
- Access to at least one v5 [indexer](../run-infrastructure/20-indexer.md) and node.

## Steps

### 1. Keep two lists

Keep the networks you use, each with its indexer and node endpoints and whether it is a production network. Keep the ecosystems you trust for essential credential schemas, each by network and `Ecosystem` id, with the time you listed it. Use the id, not the DID: the id never changes. See [WL-VPR and WL-ECS](https://verana-labs.github.io/verifiable-trust-spec/#wl-ecs-ecosystem-whitelists-and-vpr-scheme-resolution).

### 2. Get a User Agent credential for each installation

Each installation of your wallet holds an ECS User Agent credential (AnonCreds) with its software `version` and, optionally, its `build`. Your company issues it from its own Verifiable Service. The issuer DID names your product line. See [The vendor reward](#the-vendor-reward).

### 3. Verify before you connect

Connect to a service only after its DID resolves as a Verifiable Service and its DID Document declares a DIDComm v2 endpoint. For another wallet, request its User Agent credential and verify it in both directions. If verification fails, close the channel. See [the calls](./10-calls.md).

### 4. Answer requests for your User Agent credential

A service asks your wallet for its User Agent credential before it serves you. Present it without asking the user: the schema is answered automatically, with no fee and no recorded exchange.

### 5. Check every offer and every request

Before you accept a credential, check the issuer, the digest and the recorded exchange. Before you present one, check the verifier. See [the calls](./10-calls.md).

### 6. Ask the user before you disclose

A credential about a person leaves the wallet only with the user's consent, and only for the schemas they choose. A request you decline discloses nothing, not even whether the wallet holds the credential.

### 7. Show the Proof-of-Trust

Show the verdict and who is behind it on every new connection, offer and request. See [Render the Proof-of-Trust](./20-proof-of-trust.md).

## The vendor reward

When your wallet takes part in a credential exchange, the payer adds a reward on top of the trust fees and pays it to your company. The service records your `ISSUER` entry on the exchange as `vua_issuer_accreditation_id`. The reward is paid by [Settle Exchange Fees](https://verana-labs.github.io/verifiable-trust-vpr-spec/#mod-ac-msg-17-settle-exchange-fees).

To be eligible:

1. Your company has a Verifiable Service of its own, with a Service credential and an Organization or Persona credential.
2. It holds an `ISSUER` accreditation on the User Agent schema of an ecosystem that wallets and services trust.
3. When it starts the onboarding for that entry, it can set `vua_reward_rate`. Without one, the network rate applies. The network rate, 5% by default, is also the maximum. The rate is fixed for the life of the entry.
4. It issues the User Agent credential to every installation.

The reward is a percentage of the trust fees, so an exchange with zero fees pays none. It is paid in VNA, partly as trust units minted to your participation. A barred entry receives nothing and the exchange still goes through. Credentials exchanged over OpenID4VCI or OpenID4VP carry no reward in this version.

Your wallet must check, through its indexer, that the exchange transaction carries your entry before it completes the exchange.

## Verify

Against your own v5 network:

- A service asks for the User Agent credential and your wallet answers without a prompt.
- A connection to a DID that does not resolve as a Verifiable Service is refused.
- An exchange with fees records your `ISSUER` entry as `vua_issuer_accreditation_id`.

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| A service refuses your wallet | Your User Agent credential does not verify | Check that your issuer entry is active and your service resolves as trusted |
| All your User Agent credentials stop verifying | Your vendor service rotated its DID and the transition window ended | Re-issue them during the window, with a new AnonCreds credential definition |
| No reward | No fees on the exchange, or your entry is barred | Check the fee and your trust deposit |

## Next

- [The calls your wallet makes](./10-calls.md).
- Specification: [VUA-REQ](https://verana-labs.github.io/verifiable-trust-spec/#vua-req-requirements-for-a-user-agent-to-qualify-as-a-verifiable-user-agent-vua).
