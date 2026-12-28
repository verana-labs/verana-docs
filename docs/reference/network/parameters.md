---
title: Network parameters
description: Every parameter of the v5 registry, its unit, default, who changes it and when the change applies.
---

# Network parameters

Every parameter of the v5 modules, with its default and its rule for changes.

## Read the values

```bash
veranad q td params --node "$NODE"
veranad q gf params --node "$NODE"
```

Replace `td` with `ac`, `co`, `cs`, `de`, `di`, `ec`, `vs` or `xr`. The `ds` module has no query, so read its parameters from an indexer. The genesis state holds only the initial values. The `poa` module has no parameters. See [node API](./node-api.md) for the REST routes.

## Who changes a parameter

The council changes parameters with the `MsgUpdateParams` message of the module that owns them, in a council proposal. The message lists the keys that it changes, and the node writes only those keys. A change applies when the proposal executes, unless the table says otherwise.

Some parameters are immutable. No message changes them.

## How to read the tables

- **Spec value** is the value in the global variables of the specification. "Set at genesis" means that the specification gives no value, or only an example. The governance framework defines it.
- **Node default** is the value in the default genesis of the node. A network can start with other values.
- Fiat amounts are in minor units of the main fiat currency, for example cents for `USD`.

## Creation fees

A creation fee is paid once and not refunded. See [fees](./fees.md#creation-fees).

| Parameter | Module | Meaning | Unit | Spec value | Node default |
| --- | --- | --- | --- | --- | --- |
| `corporation_creation_fee` | co | Fee to create a corporation | Fiat minor units | Set at genesis | 0 |
| `ecosystem_creation_fee` | ec | Fee to create an ecosystem | Fiat minor units | Set at genesis | 0 |
| `credential_schema_creation_fee` | cs | Fee to create a credential schema | Fiat minor units | Set at genesis | 0 |
| `gf_document_creation_fee` | gf | Fee for each governance framework document that is created | Fiat minor units | Set at genesis | 0 |
| `digest_creation_fee` | di | Fee to anchor a digest directly. A digest stored by an issuance does not pay it | Fiat minor units | Set at genesis | 0 |
| `vs_creation_fee` | vs | Fee to register a verifiable service entry, or to reserve an identifier | Fiat minor units | Set at genesis | 0 |

The council can change all of them.

## Credential schemas (`cs`)

| Parameter | Meaning | Unit | Spec value | Node default |
| --- | --- | --- | --- | --- |
| `credential_schema_schema_max_size` | Largest JSON schema | Bytes | 8192 | 8192 |
| `credential_schema_issuer_grantor_accreditation_validity_period_max_days` | Longest validity of an issuer grantor accreditation | Days | 3650 | 3650 |
| `credential_schema_verifier_grantor_accreditation_validity_period_max_days` | Longest validity of a verifier grantor accreditation | Days | 3650 | 3650 |
| `credential_schema_issuer_accreditation_validity_period_max_days` | Longest validity of an issuer accreditation | Days | 3650 | 3650 |
| `credential_schema_verifier_accreditation_validity_period_max_days` | Longest validity of a verifier accreditation | Days | 3650 | 3650 |
| `credential_schema_holder_accreditation_validity_period_max_days` | Longest validity of a holder accreditation | Days | 3650 | 3650 |
| `credential_schema_presentation_validity_period_max_days` | Longest presentation validity period that a schema can set | Days | 3650 | 3650 |

The council can change all of them. A change of the presentation maximum applies to the schemas created or updated afterwards.

## Accreditations (`ac`)

| Parameter | Meaning | Unit | Spec value | Node default |
| --- | --- | --- | --- | --- |
| `accreditation_max_entries_per_participation` | Largest number of current entries (pending, future or active) of one participation | Entries, 2 to 64 | 8 | 8 |

The council can change it. A lower value applies to the entries created afterwards and removes none.

## Trust deposit, epochs and network fees (`td`)

| Parameter | Meaning | Unit | Spec value | Node default | Change |
| --- | --- | --- | --- | --- | --- |
| `trust_deposit_rate` | Rate that sets the trust deposit part of a trust fee | 0 to 1 | 0.05 | 0.05 | Council |
| `vua_reward_rate` | Default and highest rate of the reward for the user agent of the peer | 0 to 1 | 0.05 | 0.05 | Council |
| `tu_decay_rate` | Decline of the trust unit value in each epoch | 0 to 0.01 | 0.001 | 0.001 | Council, from the next epoch boundary |
| `network_gas_price` | Price of one unit of gas | Fiat minor units, above 0 | Set at genesis | 0.00000025 | Council, from the next epoch boundary |
| `max_gas_per_msg_type` | Largest gas that a fee-granted transaction can declare, per message type | Gas | Set at genesis from measured gas use | One entry per VPR message type, and for five group messages: submit, vote, execute, withdraw and update members | Council |
| `main_fiat_currency` | Currency of fees, budgets and slash debts | ISO 4217 code | Set at genesis | `USD` | Immutable |
| `tu_peg_value_genesis` | Value of one trust unit at genesis, so that one unit equals one unit of the currency | Fiat minor units | 100 for a currency with two decimals | 100 | Immutable |
| `epoch_length` | Period of the trust unit update and of the payouts | Duration | 1 day | 1 day | Immutable |
| `vna_total_supply` | Total supply at genesis | uvna | 10^15 (1,000,000,000 VNA) | 10^15 | Immutable |

A new `tu_decay_rate` is first stored as pending. `/td/v1/params` returns it as `pending_tu_decay_rate`. The next epoch boundary writes it, and it first changes the decline of the boundary after that. A change that names the rate in force clears the pending value. Past values are never recomputed.

For `max_gas_per_msg_type`, see [fees](./fees.md#gas-cap-for-fee-granted-transactions).

## Distribution (`ds`)

The values in force in the boundary block apply to the payout of that epoch.

| Parameter | Meaning | Unit | Spec value | Node default |
| --- | --- | --- | --- | --- |
| `validator_node_budget` | Target payment for each active validator node in an epoch | Fiat minor units | Set at genesis | 0 |
| `validator_target_uptime` | Signed block ratio for a full payment | 0 to 1 | Set at genesis | 0.99 |
| `validator_min_uptime` | Signed block ratio below which the payment is zero | 0 to 1, not above the target | Set at genesis | 0.90 |
| `council_budget` | Council treasury budget for an epoch | Fiat minor units | Set at genesis | 0 |
| `foundation_budget` | Foundation treasury budget for an epoch | Fiat minor units | Set at genesis | 0 |
| `foundation_account` | Account that receives the foundation budget. Not the pool, and not a module account that cannot spend | Account | Set at genesis | A placeholder module address |
| `vna_holder_max_yield_rate` | Yearly cap of the yield to bonded tokens | Fraction of the bonded amount | Set at genesis | 0 |
| `unbonding_period` | Exit delay for bonded tokens | Duration | 28 days | 28 days |
| `bonding_enabled` | Pays yield to bonded tokens. No effect in the current node build | Boolean | false | false |

The council can change all of them. The council must not set `bonding_enabled` to true before the bonding mechanism is specified and a legal review is complete.

## Exchange rates (`xr`)

| Parameter | Meaning | Unit | Spec value | Node default |
| --- | --- | --- | --- | --- |
| `twap_window` | Averaging window of the price feed that exchange rate updates use | Duration, whole seconds | Set at genesis | 1 hour |

The council can change it.

## Delegation (`de`)

| Parameter | Meaning | Unit | Spec value | Node default |
| --- | --- | --- | --- | --- |
| `vs_account_fee_period` | Cycle of the fee allowance of a VS account | Duration, whole seconds | 1 day | 1 day |

The council can change it. A change applies to the allowances granted or adjusted afterwards.

## Verifiable services (`vs`)

| Parameter | Meaning | Unit | Spec value | Node default |
| --- | --- | --- | --- | --- |
| `vid_rotation_max_transition` | Longest and default transition window of an identifier rotation, and of the move of an ecosystem to another service entry | Duration, whole seconds | 180 days | 180 days |
| `vs_max_published_credentials` | Largest number of further credentials that trust resolution reads in a DID Document | Number | 16 | Not in the node |
| `vs_max_document_size` | Largest response body that trust resolution accepts | Bytes | 1,048,576 | Not in the node |

The council can change them. A resolver applies the last two, and the registry enforces nothing with them. The v5 node does not have these two parameters yet.

## Governance framework (`gf`)

| Parameter | Meaning | Unit | Spec value | Node default |
| --- | --- | --- | --- | --- |
| `gf_acceptance_grace_min` | Shortest grace period that an activation of a governance framework version gives to the parties it binds | Duration, whole seconds | 30 days, to be confirmed by the governance framework | 30 days |

The council can change it. The creation fee of documents is in [creation fees](#creation-fees).

## Network governance values

These values are set at genesis. No parameter message changes them. `veranad q gf params` returns them.

| Value | Meaning | Change |
| --- | --- | --- |
| `vpr_id` | Identifier of this registry, used in schema identifiers. The first chain id without its trailing `-<number>` | Immutable |
| `council_account` | Group policy account of the council | Immutable |
| `network_governance_framework_versions` | Ids of the versions of the network governance framework | Governance framework messages |
| `ngf_acceptance_deadline` | End of the grace period of the last activated version. Empty at genesis | Set by the activation of a version |

The answer also contains `ngf_version`, the number of the network governance framework version in force.
