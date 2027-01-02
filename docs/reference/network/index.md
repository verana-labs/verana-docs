---
title: Verana network
sidebar_position: 0
---

# Verana network reference

The Verana network is the Verifiable Public Registry: a Cosmos SDK chain that holds corporations, verifiable services, ecosystems, governance frameworks, credential schemas, accreditations, trust deposits, delegations, digests and exchange rates. A council of corporations governs it.

The v5 node has a pre-release, [`v5.0.0-dev.1`](https://github.com/verana-labs/verana-node/releases/tag/v5.0.0-dev.1), and no stable release yet. These pages follow the [Verifiable Public Registry v5 specification](https://verana-labs.github.io/verifiable-trust-vpr-spec/) and the v5 node source.

| Page | Content |
|---|---|
| [Message catalog](./message-catalog.md) | Every message, what it does, who signs it, its command |
| [Delegable messages](./delegable-messages.md) | Which messages a delegate or a VS account can send |
| [Events](./events.md) | Event types and attributes, per module |
| [Parameters](./parameters.md) | Every parameter, its default and who can change it |
| [Fees](./fees.md) | Network fees, creation fees, epochs and distribution |
| [Input forms](./input-forms.md) | How to write values, and how to sign |
| [Node REST API](./node-api.md) | The query routes of the node |
| [Command line](../cli/veranad/index.md) | `veranad` commands per module |

## Modules

| Module | Holds | Specification name |
|---|---|---|
| `co` | Corporations | Corporation |
| `vs` | Verifiable services: identifier, VS account and its terms | Verifiable Service |
| `ec` | Ecosystems | Ecosystem (`ES` in method ids) |
| `gf` | Governance frameworks and acceptances | Governance Framework |
| `cs` | Credential schemas | Credential Schema |
| `ac` | Accreditations, onboarding, exchange records | Accreditation |
| `td` | Trust deposits, trust units, slashes, network gas price | Trust Deposit |
| `ds` | Distribution of the pool | Distribution |
| `de` | Delegate authorizations, fee allowances, sponsorships | Delegation |
| `di` | Digests | Digests |
| `xr` | Exchange rates | Exchange Rate |
| `poa` | The validator set run by the council | Network Governance |
