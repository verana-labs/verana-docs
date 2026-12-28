---
title: Coming from v4
description: What changes in v5 for ecosystem operators, service operators, wallets, chain clients and node operators.
sidebar_position: 1
---

# Coming from v4

This section is for teams that use v4 and prepare for v5. It lists what changes for each role.

v5 is a new network with a new genesis. Nothing migrates from v4: no identifiers, accounts, entries, balances or history. v4 transactions, routes and events do not exist on a v5 network. You create everything again when a v5 network opens. There is no public v5 network yet.

## Words that changed

| v4 | v5 |
| --- | --- |
| Participant (entry) or permission | Accreditation |
| Operator, operator authorization | Delegate, delegate authorization |
| VS operator | VS account, with its terms on the verifiable service entry |
| `did` of a corporation or ecosystem | Verifiable service entry, whose identifier (today a DID) others reference |
| Trust deposit in VNA with shares and yield | Trust deposit in trust units |
| Participant session | Recorded credential issuance or presentation |

In v5, "participant" means any entity that an ecosystem recognises.

## Ecosystem operator

| Topic | In v5 |
| --- | --- |
| Identity | A corporation and an ecosystem point to a [verifiable service](../../understand/identity/verifiable-services.md) entry, not to a DID field |
| Governance frameworks | Corporations [accept](../../understand/ecosystems/ecosystems-and-governance-frameworks.md) the framework versions that bind them |
| Credential schemas | A schema declares to whom credentials are issued, how they are presented, their format and how they are anchored |
| Onboarding | [Validate](../../understand/ecosystems/onboarding-processes.md) replaces "set validated", and Withdraw replaces "cancel" |
| Sanctions | A [slash](../../understand/ecosystems/sanctions.md) fixes a debt in fiat that bars the party while unpaid. Exclusion is a separate sanction |
| Trust deposit | [Trust units](../../understand/ecosystems/trust-deposit-and-reputation.md), created by spending. Their value declines every epoch. They cannot be withdrawn and earn no yield |
| Payments | A corporation can have a [sponsor](../../understand/ecosystems/sponsored-corporations.md) that pays for it |
| Creating entries | Creating an entry can cost a creation fee set in fiat |
| Lists | The node answers single entries and a few narrow lists. An indexer serves the rest |

Start at [build for ecosystems](../ecosystems/index.md).

## Service operator

| Topic | In v5 |
| --- | --- |
| Registration | A service has a verifiable service entry, registered on the registry |
| Signing account | A VS account signs the messages of the service, within the terms stored on its entry |
| Records | An issuance or a presentation is recorded as an event. The registry stores no session |
| Agent | See [services and wallets](./services-and-wallets.md) |

## Wallet vendor

| Topic | In v5 |
| --- | --- |
| Formats | Each schema declares one credential format, and a wallet refuses another one |
| Presentations | A presentation is recorded on the registry before it happens, when the rules require it |
| Connections | DIDComm Messaging v2 is mandatory |

Details: [services and wallets](./services-and-wallets.md).

## Chain client developer

| Topic | In v5 |
| --- | --- |
| Messages and routes | The `pp` module becomes `ac`. New modules: `vs`, `ds` and `poa`. The Cosmos `gov`, `distribution` and `mint` modules are gone |
| Signing | Every VPR message signs with `signer`, and new amino converters are needed |
| Events | New event types and attribute conventions |
| Fees | One network gas price, set in fiat |
| Lists | Most are removed from the node and served by indexers |

Details: [chain clients](./chain-clients.md).

## Node operator

| Topic | In v5 |
| --- | --- |
| Genesis | A new genesis with a council of at least three corporations, a network governance framework, an exchange rate and the global variables. `veranad genesis add-council` seats the council |
| Governance | The [council](../../understand/network/network-governance.md) decides. Holding or bonding tokens gives no vote |
| Validators | The council seats and removes validators |
| Payment | Validators receive a budget per epoch from the distribution pool, reduced for poor uptime |
| Gas price | The local minimum gas price is ignored. The network price applies |
| Exchange rate | A feeder keeps the rate of the native coin current. Fees and mints depend on it |

See [run the infrastructure](../run-infrastructure/index.md).
